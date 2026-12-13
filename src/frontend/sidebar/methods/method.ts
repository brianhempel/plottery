import { IInstanceType, MethodInfo, MethodWithCode, State, Type } from "../../types";
import { arg_defaults_from_callee_type, create_el, set_persistent_item } from "../../utils/misc";
import { hard_rerun } from "../../code_sync/code_sync";
import "./method.css";
import { add_line_of_code } from "../../utils/misc";
import { id_of_new_call } from "../call/call";
import { non_colliding_name } from "../../utils/misc";


export function add_method_call(
  method: MethodWithCode,
  state: State
) {
  const call_lineno = add_line_of_code(method.code, state);
  const call_lineno_in_notebook = state.cell_lineno + call_lineno;
  set_persistent_item(state, 'new_calls', `["${id_of_new_call(method.receiver_dot_name, call_lineno_in_notebook)}"]`);
  hard_rerun(state);
}

export function method_info_to_method_with_args(method_info: MethodInfo, avoid_names: string[]): MethodWithCode {

  let arg_defaults = arg_defaults_from_callee_type(method_info.type);

  // # Positional argument
  // ARG_POS = 0
  // # Positional, optional argument (functions only, not calls)
  // ARG_OPT = 1
  // # *arg argument
  // ARG_STAR = 2
  // # Keyword argument x=y in call, or keyword-only function arg
  // ARG_NAMED = 3
  // # **arg argument
  // ARG_STAR2 = 4
  // # In an argument list, keyword-only and also optional
  // ARG_NAMED_OPT = 5

  let [required_positional_args, required_keyword_args] =
    arg_defaults.filter(arg => arg.required).partition(arg => arg.kind == "ARG_POS");

  let required_positional_arg_codes = required_positional_args.map(arg => arg.code);

  let required_keyword_arg_codes = required_keyword_args.map(arg => `${arg.name}=${arg.code}`);

  let receiver_dot_name = `${method_info.receiver_name}.${method_info.name}`;

  // Only name the result when later calls will need it as a receiver (`ax2 = ax.twinx()`).
  // Otherwise idiomatic Matplotlib discards it: `ax.bar(...)`, not `bar_container = ax.bar(...)`.
  let ret_name = returns_axes_or_figure(method_info.type.ret_type) ? name_for_ret_type(method_info.type.ret_type) : null;
  let perhaps_assignment = ret_name ? `${non_colliding_name(ret_name, avoid_names)} = ` : '';
  let code = `${perhaps_assignment}${receiver_dot_name}(${required_positional_arg_codes.concat(required_keyword_arg_codes).join(', ')})`;

  return {
    method_info,
    receiver_dot_name,
    code
  };
}

// My beautiful segmentor regex, comes in handy!
// "mkNameG_tcIdKey" => [ 'mk', 'Name', 'G', 'tc', 'Id', 'Key' ]
function identifier_to_words(s: string): string[] {
  const words = s.match(/\'|(?:^[^A-Za-z0-9\s\'])?(?:[^a-z\_\s\'\.]+$|[^a-z\_\s\'\.]+[0-9\.]|[^a-z\_\s\'\.]+(?![a-z])|[A-Z][^A-Z0-9\_\s\'\.]+\.?|[^A-Z0-9\_\s\'\.]+\.?)/g)
  return words || [s];
}

// Whether the type is, or holds (in a tuple, list, union, ...), an Axes- or Figure-like object:
// Axes, PolarAxes, Axes3D, SecondaryAxis, Figure, SubFigure.
function returns_axes_or_figure(type: Type | undefined): boolean {
  switch (type?.[".class"]) {
    case "Instance":
      return /(Axes|Axes3D|SecondaryAxis|Figure)$/.test(type.type_ref) || (type.args ?? []).some(returns_axes_or_figure); // serialize_type omits empty args
    case "TupleType":
    case "UnionType":
      return type.items.some(returns_axes_or_figure);
    case "TypeAliasType":
      return returns_axes_or_figure(type.resolved);
    default:
      return false;
  }
}

// Convert the return type into a name
// Returns null for NoneType
function name_for_ret_type(ret_type: Type): string | null {
  if (ret_type && ret_type['.class'] == 'NoneType') {
    return null
  }

  const abbrevs: { [k: string]: string } = {
    'axes': 'ax',
    'figure': 'fig',
  }

  let s = (ret_type as IInstanceType)?.type_ref || 'var';
  let is_list = false;
  if (s === 'builtins.list' && (ret_type as IInstanceType).args.length > 0) {
    s = ((ret_type as IInstanceType).args[0] as IInstanceType)?.type_ref || 'var';
    is_list = true;
  } else if (s === 'builtins.dict' && (ret_type as IInstanceType).args.length == 2) {
    const key_name = name_for_ret_type((ret_type as IInstanceType).args[0]);
    const val_name = name_for_ret_type((ret_type as IInstanceType).args[1]);
    return `${key_name}_to_${val_name}`;
  } else if (s === 'builtins.ellipsis') {
    s = 'var'
  }
  const base_name = s.split('.').at(-1) || 'var';
  const words = identifier_to_words(base_name).map(w => w.toLowerCase()).map(w => abbrevs[w] || w);
  let name = words.join('_') + (is_list ? 's' : '');
  name = name.replace(/_container|_collection/, 's');
  return name;
}

