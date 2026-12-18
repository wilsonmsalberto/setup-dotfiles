# Define — Images and Video

Coding agents love to write code, but they rarely incorporate images. They reach for the
easy code-based alternatives: gradients, shapes, and basic patterns. Those are strong
giveaways of an AI-generated design.

Images and video effects add personality fast. They also show more than surface-level
effort, which is what makes a design stop looking AI-generated.

---

## 1. Replace Code-Drawn Visuals With Generated Images

Examine the design for gradients, CSS shapes, and basic patterns that carry visual weight.
Replace them with generated images.

**Prompt template (verbatim from the article)**

> The design is pretty plain. Add more personality using image generation. Consider
> shaders or 3D effects in combination with images to create more interesting visuals.
>
> For image generation, use this OpenAI API key (only use it locally, do not store it in
> the code or product): sk-a1b2c3d4…
>
> Verify that your work looks right frame-by-frame in the browser.

The last line matters. Make sure that the result is correct in the browser, frame by frame.

**Which image path to use**

| Your setup | Path |
|---|---|
| Codex, Antigravity, or Grok Build | Tell the agent to use its built-in image generation. It knows how, but it rarely does it until instructed. |
| Claude Code with a ChatGPT subscription | "Use the Codex CLI to generate images. Help me install it if it isn't already present. Make sure it's billing my subscription, not an API key." |
| Claude only, or any other tool | Give the agent an OpenAI or Gemini API key. |

---

## 2. Video Loops

Generate a looping clip on a solid color background, then remove that background. You
get an animation you can layer anywhere in the UI without it looking like a video.

**Procedure**

1. Generate a looping clip on a solid color background.
2. Remove the background:
   - simple cases: chroma key, like a green screen;
   - complex cases: a video matting model.
3. Layer the clip in the UI.

**For refraction and glass effects:** render the clip over the page background colors
first, so the refraction bakes in. Then remove the background.

**Prompt template (verbatim from the article)**

> Can you replace the image on this page with a looping video clip that does something
> more interesting? Have the crystal splinter apart and slowly spin around. It should
> have awesome glassy effects that refract the page background and cast shadows and
> light around it.
>
> To get convincing glass refraction effects, render the video of the glass over the page
> background colors first (so it bakes in the refraction effects), then remove the
> background with a video matting model.
>
> Use this fal.ai API key: sk-a1b2c3d4…
>
> Find appropriate recent models for video generation and background removal.

Keep the last line. The best video models change often, so let the agent pick a current
one.

---

## 3. Scroll Transitions

Many video models interpolate between keyframe images. Take two product stills and
create a transition clip between them. Play the clip on an action, or scrub it frame by
frame as the user scrolls.

**Procedure**

1. Generate the seed frame with image generation.
2. Generate a video clip that starts from that frame and animates to the next state.
3. Seed the next clip with the final frame of the last video, so the motion continues.
4. Scrub through the transitions one by one as the user scrolls.

**Prompt template (verbatim from the article — the suitcase prompt)**

> Build a demo page for a suitcase that uses a video model to create interactive
> transitions between a couple of screens. Each screen should show the suitcase in a
> different state, with vertical motion that feels appropriate for scrolling:
>
> Initially, have the suitcase floating high up in the air
>
> Then have it land on the floor and pop open
>
> Finally, have its contents neatly land into it from the top
>
> Generate the initial frame using your image generation skill. Then, generate a video
> clip that starts from that frame and animates to the next state. Use the final frame of
> that video to seed the next transition so that it continues seamlessly. Scrub through
> the transitions one by one as the user scrolls.
>
> Use this fal.ai API key: sk-a1b2c3d4…
>
> Use a video model with strong physics and consistency, like Seedance 2.5.

Swap the suitcase and the three states for the real subject. Keep the generation
procedure, the key line, and the model-quality line.

For the scroll and motion implementation itself, route to the `interaction-design` skill.

---

## 4. API Key Handling

Use an aggregator like fal.ai for video. One key covers many models, and the agent can
evaluate options and pick the best one without a new integration for each.

**Rules**

1. Create a **separate API key with a tight spend limit**, for the agent alone. Costs
   stay controlled if the key leaks or the agent misuses it, and you can revoke that key
   without disrupting other work.
   - Images: OpenAI or Gemini.
   - Video: fal.ai.
2. Store the key in a **gitignored `.env.agents` file**. Do not paste keys into chats.
3. Note the file in the project `CLAUDE.md` (or `AGENTS.md`): these keys are for use
   during development, and they must not ship with the product.
4. **Never commit a key. Never ship a key.** Never write a key into the code or the
   product.

**Setup prompt (verbatim from the article)**

> Create a gitignored file called .env.agents, store this API key in it, and note to
> yourself in AGENTS.md/CLAUDE.md that these keys are for you to use during development
> (but must not ship with the product).
