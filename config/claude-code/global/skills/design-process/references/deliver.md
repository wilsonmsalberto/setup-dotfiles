# Deliver — The Polish Pass

Goal: a delightful final result, ready for production. AI builds striking visuals. Your
judgment makes the design make sense, flow well, and serve its practical purpose.

---

## 1. Removal First

AI loves to add. It rarely takes away. One of the biggest signs of an AI-generated design
is that it overexplains everything, or holds elements that serve no practical purpose. A
design that exercises restraint looks premium and tasteful at once.

Most of the polish effort goes into removing things.

**Remove**

- glows and glow effects, in backgrounds and on progress bars;
- random colors and highlights on text;
- extra labels and empty space, where the images already communicate the same thing;
- redundant containers;
- custom buttons and text fields that look worse than the built-in platform components.

**The dial-back prompt (verbatim from the article)**

> Simplify the layout into an image-centric grid
>
> Get rid of gradients, glows, and unnecessary containers
>
> Aim for a truly minimalist aesthetic that feels Apple-native

Today's models never make these choices on their own. AI does not like to take risks, and
it is risky to strip down a design and delete code. The model needs a push from you.

**The test:** look over the design and ask what really needs to be there. Less on the
screen communicates more, because you hold the user's attention without clutter.

---

## 2. The AI Design Tells

Every model has patterns it loves to overuse. The patterns are not bad on their own. They
become the tells of AI slop once users see them in every design.

| Overused pattern | Better alternative |
|---|---|
| Eyebrow text: small, redundant labels that state the obvious | Nine times out of 10, you can just remove it and lose nothing of value |
| Generic background gradients | Background images, patterns, or even solid colors |
| Excessive cards and containers | Flatter layouts like grids or tiles |
| Too many fonts, text styles, and typographical levels | Start with 1-2 fonts and 2-4 styles until you need more; use accent colors and italics sparingly |

**Do not ban these patterns up front.** Not every gradient, card, or label is bad. A ban
makes the model overthink and introduce even stranger patterns.

**Do this instead.** During refinement, pull up this list. Look for each pattern in the
design. Then prompt the AI to try the alternative, and see which result you like better.
Be intentional about each one you keep.

---

## 3. Copy

The copy does not change the visuals. But the copy can have the biggest effect on whether
users read the design as tasteful or as slop. Users are bombarded by AI-generated text every
day. It is fatiguing to read and it does not feel natural.

**Treat AI-generated copy the way designers treat lorem ipsum.** It is there to help you
visualize the structure. It is a placeholder that needs a rewrite.

**Rule: a human reads every line and rephrases it in one consistent voice.**

The human version is almost always shorter, simpler, and less eyeroll-inducing. When
users see an AI-generated wall of text, they skim past it at once.

**What the rewrite changes (from the article's example)**

| AI copy | Human rewrite |
|---|---|
| Opens with a scene and a slow build | Opens with the payoff |
| Long paragraphs, piled-up detail | Three short paragraphs |
| Feature detail the reader did not ask for | The claim, the proof, the next step |
| Ends on a flourish | Ends on one plain call to action |

---

## 4. Compliance Review

Run the finished design through the `web-design-guidelines` skill. It covers
accessibility, contrast, focus states, and web interface guideline compliance.

Keep this last. A removal pass changes the markup, so a review before removal goes stale.

---

## 5. Final Checklist

- [ ] Glows, gradients, and highlight colors removed, unless each one is intentional.
- [ ] Redundant containers and cards removed.
- [ ] Custom components replaced by native ones, where the native one looks better.
- [ ] Eyebrow labels removed, unless one carries real information.
- [ ] Font count at 1-2. Text style count at 2-4.
- [ ] Every line of copy rewritten by a human, in one voice.
- [ ] No API key in the code or the product. Keys stay in gitignored `.env.agents`.
- [ ] `web-design-guidelines` review passed.
- [ ] The design still holds the feeling from the Discover brief.

Great design brings together fonts, colors, and layouts to evoke a feeling, not only to
make a visual composition. Examine the feeling last.
