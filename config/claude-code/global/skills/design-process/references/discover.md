# Discover — Variance Techniques

Goal: find ideas beyond the average slop. Go broad before you go deep.

The model cannot act randomly. It can only predict the most likely token. Ask it for
"something unique" or "make every decision at random" and it returns the same color
scheme, the same structure, and the same metaphors every time. Bring the variance in
from outside the model.

---

## 1. Seed String of Thought

Source: String Seed of Thought, published by Sakana AI.

Use this when the user has no direction in mind, or when earlier output looks generic.

**Procedure**

1. Run a shell command that makes a long random alphanumeric string.
2. Derive the creative direction from that string.
3. Keep the string out of the design.

A model that writes its own "random" string writes a similar string every time. The
string must come from the shell.

```bash
LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 96; echo
```

**Prompt template (verbatim from the article)**

> I want you to build me a landing page for my productivity app.
>
> Follow this procedure:
>
> Generate a long, random alphanumeric string using a shell script.
>
> Define the creative direction (color scheme, layout, typography, etc.) based on the
> string. Look beyond the surface for subpatterns, special numbers, anything that
> inspires you.
>
> Use your judgment to bring this direction to life and make it look great.
>
> Don't reveal the string in the design. It's only for your inspiration.

Replace "a landing page for my productivity app" with the real target. Keep the four
procedure lines as they are.

No two runs give the same result. Run it several times and let the user pick.

---

## 2. Wild Briefs

Use this when the user has taste to bring. A specific, wild brief gives the model a
clear vision to decide against, instead of decisions invented on the fly.

Name the inspiration first: a video game, an interior design trend, an art
installation. Then say how that inspiration must influence the output.

**The three examples from the article, verbatim**

> "Build me a landing page for my productivity app, with a bold pixel art theme and
> stunning graphics. Each section should feel like a still from a video game, yet
> somehow it should all function as a landing page."

> "Build me a landing page for my productivity app, set in an isometric living 3D city,
> where different features are somehow represented by neighborhoods or buildings."

> "Build me a landing page for my productivity app, with a radically asymmetric layout,
> dissonant colors and typography, and uncomfortable negative space. Break all the rules
> but still make it look good."

**The reusable pattern**

```
Build me <target>, with <specific inspiration>.
<How the inspiration must shape each section.>
<A tension to hold: it must still work as <the real product>.>
```

Each example holds the same three parts: a loud source, a rule for how it reaches the
layout, and a constraint that keeps it usable.

---

## 3. Brainstorm, Then Sharpen

Use this when the user wants an original brief but has no idea yet. Three prompts, with
the user between each one.

**Step 1 — go broad**

> I want to come up with a bold, unique design language for my product. Can you list as
> many ideas as you can, with short, high-level descriptions? Go broad, not deep.

Expect short, named directions. For example: "Brutalist Utility—Huge type, hard borders,
raw grids, almost no decoration." "Industrial Control Panel—Switches, labels, warning
stripes, screws, machine typography." "Gel Interface—Translucent blobs deform and merge
around content."

**Step 2 — the user picks one, then states tastes**

Stop. The user picks one idea. Then collect the user's reactions to it: what to keep,
what feels tacky, what to avoid. Feed those reactions back.

Shape of the article's example:

> Industrial Control Panel:
>
> I'm imagining something tactile. Clicky, satisfying buttons, nice sounds.
>
> Initially I pictured something cartoony or skeuomorphic, but this feels tacky to me.
> Avoid that.
>
> Instead, want consistent components and little touches that land this look without
> going overboard.
>
> Gray gradients would look boring. Need more texture. Maybe we can incorporate some
> color, while retaining the control panel feel?
>
> Can you sharpen this one based on my tastes?

**Step 3 — compress to one build prompt**

> Can you write a concise prompt that an AI agent could use to build an initial POC page
> with this?

Hand that prompt to the implementer. Route the build itself to the `frontend-design`
skill.

**Why the user must be in the loop:** paste AI ideas straight back into AI and you get
something that anyone else gets too. The steer is what makes the result yours.

---

## 4. Test Ideas That Sound Terrible

Do not filter a brief because it sounds like it cannot work. If you think "there is no
way this will work", that is the signal to try it. The agent often surprises you.

If a prompt fails:

1. Throw away the result.
2. Write the prompt into `prompt-log.md` with the date and the model.
3. Test it again when a newer model comes out, and set a retest date.

This keeps you current with what the latest models can do.
