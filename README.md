<h1 style="border:none;text-align: center;margin-bottom:0">
  <img src="https://plottery.org/assets/plottery-logo.svg" title="Plottery" alt="Plottery" style="height:80px">
</h1>
<p style="text-align:center;font-size:29px;margin:0">Graphical Editing for Matplotlib</p>
<p style="text-align:center;">
<a href="#install">Install</a> · <a href="#walkthrough">Walkthrough</a> · <a href="https://plottery.org/jupyterlite/">Use Online in Browser</a> · <a href="https://plottery.org/assets/Plottery-%20A%20Code-Integrated%20GUI%20for%20Matplotlib%20Preprint%20with%20Appendix.pdf">Paper</a> · <a href="https://plottery.org/assets/Plottery%20Video%20Figure.mp4">5min Video Figure</a> · <a href="https://plottery.org/assets/Plottery-%20A%20Code-Integrated%20GUI%20for%20Matplotlib%20Appendix.pdf">Appendix</a> · <a href="https://doi.org/10.17605/OSF.IO/DBU3C">Study Replication Package</a>
</p>



<video controls style="width:90%"><source src="https://plottery.org/assets/Plottery%20Video%20Figure.mp4" type="video/mp4"></video>
<a href="https://plottery.org/assets/Plottery%20Video%20Figure.mp4"><img style="display:none" loading="lazy" src="https://plottery.org/assets/video-figure.jpg" alt="Play the five-minute Plottery video figure"></a>



**Plottery is an in-notebook graphical interface for Matplotlib.** Instead of a static image, with Plottery `plt.show()` produces a rich graphical interface that lets you add plot elements, drag and resize shapes, tweak plot arguments with live preview, and prompt an LLM to make changes. All changes are written to the code live—the code is the ground truth—and code editing is supported at any time.

Plottery is described in our paper...

- Brian Hempel, Ruanqianqian (Lisa) Huang, Devamardeep Hayatpur, Sorin Lerner, and Haijun Xia. [Plottery: A Code-Integrated GUI for Matplotlib](https://plottery.org/assets/Plottery-%20A%20Code-Integrated%20GUI%20for%20Matplotlib%20Preprint%20with%20Appendix.pdf). VL/HCC 2026.

...and won Best Paper. Despite being research software, it should be plausibly usable. See install instructions below.

## Try Online

Try Plottery online at https://plottery.org/jupyterlite/. The app runs JupyterLite and Python entirely in your browser, and you can upload your own data if you like ("upload" in name only—the data stays on your computer).

## Install

On the terminal:

```
pip install plottery-ui
```

Or, from inside Jupyter (to ensure you install to the right Python environment), run a cell with the following...

```
%pip install plottery-ui
```

...then reload your browser. You may or may not need to restart the kernel too.

Any cell that calls `plt.show()` shows the Plottery interface. The "Plottery" toggle in the notebook toolbar turns Plottery's interface off.

Plottery's interface lets you enter API keys for AI usage. To avoid having to type your LLM provider's API key on the front-end, you can optionally set one or more of these in the environment you start Jupyter from:

`ANTHROPIC_API_KEY`
`AWS_BEARER_TOKEN_BEDROCK`
`CEREBRAS_API_KEY`
`GEMINI_API_KEY` (or `GOOGLE_API_KEY`)
`OPENAI_API_KEY`
`OPENROUTER_API_KEY`

Anthropic Haiku 5.5 with effort set to "none" or "low" is likely a good balance of speed and correctness. I prefer inkling-2-small, minimal reasoning, through [Cerebras](https://inference-docs.cerebras.ai/models/overview) because it is near instant, but Cerebras currently has rather tight rate limits that I occasionally hit.

## Walkthrough

### New Plot

Click the "New Plot" button in the interface to add the necessary imports and a cell with a blank plot. (Imports already present in your notebook will not be added.)

<video class="walkthrough" controls muted playsinline preload="metadata" style="aspect-ratio:8/5" aria-label="New Plot">
  <source src="https://plottery.org/assets/walkthrough_videos/av1/01-new-plot.mp4" type='video/mp4; codecs="av01.0.08M.08"'>
  <source src="https://plottery.org/assets/walkthrough_videos/h264/01-new-plot.mp4" type='video/mp4; codecs="avc1.640032"'>
  <a href="https://plottery.org/assets/walkthrough_videos/h264/01-new-plot.mp4">Watch New Plot</a>
</video>
<a href="https://plottery.org/#new-plot"><img style="display:none" loading="lazy" src="https://plottery.org/assets/walkthrough_videos/apng/01-new-plot.png" alt="New Plot"></a>

### Adding Chart Elements

Click the buttons on the plot to add new chart elements like titles, plotting functions, and annotations.

<video class="walkthrough" controls muted playsinline preload="metadata" style="aspect-ratio:8/5" aria-label="Adding Chart Elements">
  <source src="https://plottery.org/assets/walkthrough_videos/av1/02-adding-chart-elements.mp4" type='video/mp4; codecs="av01.0.08M.08"'>
  <source src="https://plottery.org/assets/walkthrough_videos/h264/02-adding-chart-elements.mp4" type='video/mp4; codecs="avc1.640032"'>
  <a href="https://plottery.org/assets/walkthrough_videos/h264/02-adding-chart-elements.mp4">Watch Adding Chart Elements</a>
</video>
<a href="https://plottery.org/#adding-chart-elements"><img style="display:none" loading="lazy" src="https://plottery.org/assets/walkthrough_videos/apng/02-adding-chart-elements.png" alt="Adding Chart Elements"></a>

### Binding Data

Plottery suggests possible values for function call arguments, so you can quickly bind your data to the plotting functions. You can also write ordinary code for any argument, to, for example, compute a mean.

<video class="walkthrough" controls muted playsinline preload="metadata" style="aspect-ratio:8/5" aria-label="Binding Data">
  <source src="https://plottery.org/assets/walkthrough_videos/av1/03-binding-data.mp4" type='video/mp4; codecs="av01.0.08M.08"'>
  <source src="https://plottery.org/assets/walkthrough_videos/h264/03-binding-data.mp4" type='video/mp4; codecs="avc1.640032"'>
  <a href="https://plottery.org/assets/walkthrough_videos/h264/03-binding-data.mp4">Watch Binding Data</a>
</video>
<a href="https://plottery.org/#binding-data"><img style="display:none" loading="lazy" src="https://plottery.org/assets/walkthrough_videos/apng/03-binding-data.png" alt="Binding Data"></a>

### Setting Properties

You can quickly set visual properties through the Properties panel. Your code is immediately updated and the result immediately shown.

<video class="walkthrough" controls muted playsinline preload="metadata" style="aspect-ratio:8/5" aria-label="Setting Properties">
  <source src="https://plottery.org/assets/walkthrough_videos/av1/04-setting-properties.mp4" type='video/mp4; codecs="av01.0.08M.08"'>
  <source src="https://plottery.org/assets/walkthrough_videos/h264/04-setting-properties.mp4" type='video/mp4; codecs="avc1.640032"'>
  <a href="https://plottery.org/assets/walkthrough_videos/h264/04-setting-properties.mp4">Watch Setting Properties</a>
</video>
<a href="https://plottery.org/#setting-properties"><img style="display:none" loading="lazy" src="https://plottery.org/assets/walkthrough_videos/apng/04-setting-properties.png" alt="Setting Properties"></a>

### On-Plot Direct Manipulation

Shapes with `x`, `y`, `width`, `height` or similar argument names can be dragged directly on the plot. You can also drag legends to position them (not shown).

<video class="walkthrough" controls muted playsinline preload="metadata" style="aspect-ratio:8/5" aria-label="On-Plot Direct Manipulation">
  <source src="https://plottery.org/assets/walkthrough_videos/av1/05-direct-manipulation.mp4" type='video/mp4; codecs="av01.0.08M.08"'>
  <source src="https://plottery.org/assets/walkthrough_videos/h264/05-direct-manipulation.mp4" type='video/mp4; codecs="avc1.640032"'>
  <a href="https://plottery.org/assets/walkthrough_videos/h264/05-direct-manipulation.mp4">Watch On-Plot Direct Manipulation</a>
</video>
<a href="https://plottery.org/#on-plot-direct-manipulation"><img style="display:none" loading="lazy" src="https://plottery.org/assets/walkthrough_videos/apng/05-direct-manipulation.png" alt="On-Plot Direct Manipulation"></a>

### Reordering or Hiding Layers

Calls may be reordered or hidden (commented out) in the Layers panel.

<video class="walkthrough" controls muted playsinline preload="metadata" style="aspect-ratio:8/5" aria-label="Reordering or Hiding Layers">
  <source src="https://plottery.org/assets/walkthrough_videos/av1/06-reordering-or-hiding-layers.mp4" type='video/mp4; codecs="av01.0.08M.08"'>
  <source src="https://plottery.org/assets/walkthrough_videos/h264/06-reordering-or-hiding-layers.mp4" type='video/mp4; codecs="avc1.640032"'>
  <a href="https://plottery.org/assets/walkthrough_videos/h264/06-reordering-or-hiding-layers.mp4">Watch Reordering or Hiding Layers</a>
</video>
<a href="https://plottery.org/#reordering-or-hiding-layers"><img style="display:none" loading="lazy" src="https://plottery.org/assets/walkthrough_videos/apng/06-reordering-or-hiding-layers.png" alt="Reordering or Hiding Layers"></a>

### Linking Properties with a Variable

Select multiple shapes with shift-click to change their properties together. To enforce the sharing permanently, click the link button to insert a single shared variable that is used for both shapes' properties.

<video class="walkthrough" controls muted playsinline preload="metadata" style="aspect-ratio:8/5" aria-label="Linking Properties with a Variable">
  <source src="https://plottery.org/assets/walkthrough_videos/av1/07-linking-properties.mp4" type='video/mp4; codecs="av01.0.08M.08"'>
  <source src="https://plottery.org/assets/walkthrough_videos/h264/07-linking-properties.mp4" type='video/mp4; codecs="avc1.640032"'>
  <a href="https://plottery.org/assets/walkthrough_videos/h264/07-linking-properties.mp4">Watch Linking Properties with a Variable</a>
</video>
<a href="https://plottery.org/#linking-properties-with-a-variable"><img style="display:none" loading="lazy" src="https://plottery.org/assets/walkthrough_videos/apng/07-linking-properties.png" alt="Linking Properties with a Variable"></a>

### List Comprehensions

If you want to change item colors or sizes based on your data, Matplotlib will not choose colors/sizes from your data, rather it requires you to give it a list of the colors/sizes to plot. Click the table icon to open a list comprehension editor to help you author this transformation. Here, we set a special color for the months of `"May"` and `"June"`. If you need to, for example, compute circle sizes for a bubble chart, you can write math like `x*100` for the "Default" (not shown).

<video class="walkthrough" controls muted playsinline preload="metadata" style="aspect-ratio:8/5" aria-label="List Comprehensions">
  <source src="https://plottery.org/assets/walkthrough_videos/av1/08-list-comprehensions.mp4" type='video/mp4; codecs="av01.0.08M.08"'>
  <source src="https://plottery.org/assets/walkthrough_videos/h264/08-list-comprehensions.mp4" type='video/mp4; codecs="avc1.640032"'>
  <a href="https://plottery.org/assets/walkthrough_videos/h264/08-list-comprehensions.mp4">Watch List Comprehensions</a>
</video>
<a href="https://plottery.org/#list-comprehensions"><img style="display:none" loading="lazy" src="https://plottery.org/assets/walkthrough_videos/apng/08-list-comprehensions.png" alt="List Comprehensions"></a>

### AI

Provide an API key and you can use AI. AI results are previewed when you stop typing, and applied when you hit return. Hit escape to abort.

<video class="walkthrough" controls muted playsinline preload="metadata" style="aspect-ratio:8/5" aria-label="AI">
  <source src="https://plottery.org/assets/walkthrough_videos/av1/09-ai.mp4" type='video/mp4; codecs="av01.0.08M.08"'>
  <source src="https://plottery.org/assets/walkthrough_videos/h264/09-ai.mp4" type='video/mp4; codecs="avc1.640032"'>
  <a href="https://plottery.org/assets/walkthrough_videos/h264/09-ai.mp4">Watch AI</a>
</video>
<a href="https://plottery.org/#ai"><img style="display:none" loading="lazy" src="https://plottery.org/assets/walkthrough_videos/apng/09-ai.png" alt="AI"></a>

### Multiple Plots

You can use function calls or for-loops to make multiple plots, and Plottery will continue to work. Pick which plot to show in a dropdown.

<video class="walkthrough" controls muted playsinline preload="metadata" style="aspect-ratio:8/5" aria-label="Multiple Plots">
  <source src="https://plottery.org/assets/walkthrough_videos/av1/10-multiple-plots.mp4" type='video/mp4; codecs="av01.0.08M.08"'>
  <source src="https://plottery.org/assets/walkthrough_videos/h264/10-multiple-plots.mp4" type='video/mp4; codecs="avc1.640032"'>
  <a href="https://plottery.org/assets/walkthrough_videos/h264/10-multiple-plots.mp4">Watch Multiple Plots</a>
</video>
<a href="https://plottery.org/#multiple-plots"><img style="display:none" loading="lazy" src="https://plottery.org/assets/walkthrough_videos/apng/10-multiple-plots.png" alt="Multiple Plots"></a>

### Save as PNG

Save to PNG from the Edit menu. (You can also add `plt.savefig('file.png')` though it may slow down Plottery.)

<video class="walkthrough" controls muted playsinline preload="metadata" style="aspect-ratio:8/5" aria-label="Save as PNG">
  <source src="https://plottery.org/assets/walkthrough_videos/av1/11-save-as-png.mp4" type='video/mp4; codecs="av01.0.08M.08"'>
  <source src="https://plottery.org/assets/walkthrough_videos/h264/11-save-as-png.mp4" type='video/mp4; codecs="avc1.640032"'>
  <a href="https://plottery.org/assets/walkthrough_videos/h264/11-save-as-png.mp4">Watch Save as PNG</a>
</video>
<a href="https://plottery.org/#save-as-png"><img style="display:none" loading="lazy" src="https://plottery.org/assets/walkthrough_videos/apng/11-save-as-png.png" alt="Save as PNG"></a>

<!-- GitHub omits video blocks, so this keeps the player code out of the rendered README. -->
<video style="display:none">
<script>
(() => {
  if (!window.IntersectionObserver) return;
  const touchPlayer = window.matchMedia('(hover: none) and (pointer: coarse)').matches;
  const replayDelay = 1000;
  const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');
  document.querySelectorAll('video.walkthrough').forEach(video => {
    let inView = false;
    let active = false;
    let replayTimer;
    // Mobile playback stays unobstructed until a tap pauses it for the native controls.
    function showControls(event) {
      if (video.controls) return;
      event.preventDefault();
      clearTimeout(replayTimer);
      video.pause();
      video.controls = true;
    }
    if (touchPlayer) {
      video.tabIndex = 0;
      video.style.cursor = 'pointer';
      video.controls = reducedMotion.matches;
      // Safari can deliver the Play button's click after the controls disappear.
      // Only a tap that started on the unobstructed video should pause it.
      let tapToPause = false;
      video.addEventListener('pointerdown', event => {
        tapToPause = event.isPrimary && !video.controls;
      });
      video.addEventListener('pointercancel', () => { tapToPause = false; });
      video.addEventListener('click', event => {
        if (tapToPause) showControls(event);
        tapToPause = false;
      });
      video.addEventListener('keydown', event => {
        if (event.key === ' ' || event.key === 'Enter') showControls(event);
      });
      video.addEventListener('play', () => {
        tapToPause = false;
        video.controls = false;
      });
    }
    function play() {
      if (touchPlayer) video.controls = false;
      video.play().catch(error => {
        if (error.name !== 'AbortError') video.controls = true;
      });
    }
    function update() {
      if (reducedMotion.matches && touchPlayer) video.controls = true;
      const shouldPlay = inView && !document.hidden && !reducedMotion.matches;
      if (shouldPlay === active) return;
      active = shouldPlay;
      if (active) {
        play();
      } else {
        clearTimeout(replayTimer);
        video.pause();
      }
    }
    video.addEventListener('ended', () => {
      if (active) replayTimer = setTimeout(play, replayDelay);
    });
    video.addEventListener('play', () => clearTimeout(replayTimer));
    new IntersectionObserver(([entry]) => {
      inView = entry.intersectionRatio >= 0.5;
      update();
    }, { threshold: 0.5 }).observe(video);
    document.addEventListener('visibilitychange', update);
    reducedMotion.addEventListener('change', update);
  });
})();
</script>
</video>

## Development

See [`DEVELOPING.md`](https://github.com/brianhempel/plottery/blob/main/DEVELOPING.md).

## Acknowledgments

🇺🇸 Proudly made in the USA at the University of California San Diego. Work on Plottery was supported by U.S. National Science Foundation (NSF) Grants No. 2432644 "Direct Manipulation for Everyday Programming" and No. 2107397 "Human-Centric Program Synthesis". If you are a U.S. taxpayer, we extend our thanks, and we hope you feel that Plottery and research projects like it are a worthy use of your tax dollars. (As of 2026, the NSF accounts for 0.12% of the U.S. federal budget. In comparison, government debt interest payments account for 14.2%.)
