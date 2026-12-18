# Define — The Critic Loop

Goal: give the design an identity of its own. An initial AI design still leans on stale
patterns: nav bar on top, text on the left, a CTA below it, a graphic on the right.

An agent cannot improve its own design on request. It is not objective. It reviews its
own code, its own past decisions, and its own rationale. It cannot zoom out and think
different. So hand the judgment to a separate critic.

---

## The Loop

1. Implement or adjust the design.
2. Capture a screenshot of the current design.
   - Use the playwright MCP, `claude-in-chrome`, or a screenshot skill of the project.
3. Invoke the `design-critic` agent with ONLY the screenshot path.
   - Do not write a critic prompt. The `design-critic` agent file already holds it. A
     prompt you write in the moment changes between rounds, and the scores stop
     comparing.
   - Do not send the code.
   - Do not send implementation details.
   - Do not send earlier critiques or a summary of what changed.
   - Start each critic call in a fresh context. Use the same critic prompt every time.
4. Apply the feedback.
5. Repeat from step 1.

---

## The Threshold

**The work is complete when the critic independently scores the design 9/10 or higher.**

This threshold lives in this file. It never goes into the critic prompt, and it never
goes into the agent file. A critic that knows the pass mark stops scoring the design and
starts scoring your progress.

Never argue a score back to the critic. Never send a fix list and ask it to reconsider.
Change the design and screenshot it again.

---

## Criteria Ladder

The critic's criteria must be as clear and objective as possible. Vague criteria give
results that swing wildly from run to run.

| Level | Instruction to the critic | Why |
|---|---|---|
| Bad | "Judge if our design looks beautiful, not AI-generated." | Too subjective. Results vary wildly from run to run. |
| OK | "Review the aesthetic we're going for, visualize how a top design studio would execute it, then judge our design's quality against that bar." | Still mushy, but it gives a consistent framework and a quality bar. |
| Great | "Here are 5 designs: 4 professional examples and 1 screenshot of our product. Rank them by polish and taste level." | Concrete and objective. It gives a visual baseline for judgment. |

The `design-critic` agent holds the OK level as its default. Move up to the Great level
when you have professional examples to hand.

---

## Reference Images

Pass professional examples to raise the bar. Use comparable screenshots, designs the
user likes, or AI-generated concept art.

- Tell the critic to treat the examples as a **baseline or a moodboard, not a target**.
  You do not want the design to copy another design outright.
- Ask for a **ranked comparison**: put the examples and the current design in one list,
  ranked by polish and taste.

---

## Convergence Guard

Set the stopping criteria carefully. A critic with no guard never finds the design good
enough, and the implementer burns tokens to please it.

1. Run one or two iterations.
2. Make sure that the scores and the feedback converge.
3. Add more iterations only after convergence is clear.

If two rounds produce unrelated complaints and a flat score, the loop is not converging.
Stop and go back to Discover for a new direction.

---

## Model Economics

Choose the right model for each job.

- **Critic: a big model.** More parameters give better design sense and a wider spread
  of ideas. The critic only makes executive decisions, so it stays cheap to run. In the
  article's runs, the critic was under 10% of output tokens. A direct redesign by the
  same big model cost twice as much and took much longer.
- **Implementer: a cheap, fast model.** It does the grunt work. Do not go too small. The
  implementer still has to execute a design direction well.

---

## What This Loop Changes

Before the loop, each design holds the same layout as the others. After the loop, each
design has its own identity and still keeps its original high-level aesthetic.

---

## Full Prompt Template (verbatim from the article)

Use this when you drive the loop from a single prompt to a coding agent.

> I want you to improve this design. To figure out what to focus on, use a Fable 5
> subagent as a design critic.
>
> Follow this procedure at each iteration:
>
> Capture a screenshot of the current design
>
> Invoke the critic in a fresh context, with just the screenshot, not the code,
> implementation details, or earlier iterations/critiques
>
> Ask it to evaluate the aesthetic that the design is going for, imagine how a top
> design studio would execute this aesthetic, then outline the biggest gaps
>
> Lastly, it should provide a score out of 10 indicating how close the current design is
> to that studio-level quality bar
>
> Provide this guidance to the critic in its prompt:
>
> It should think high-level about the overall structure and composition as well as look
> at the fine details
>
> It should watch out for patterns that feel overdone, excessive, or otherwise obviously
> AI-generated, and penalize them
>
> It should provide tight, specific feedback, not vague prose
>
> It should be bold and opinionated, not rely on what's safe or easy
>
> Your work is only complete when the critic independently deems it 9/10 or higher. Do
> not put that criterion in the critic prompt; keep it objective in its scoring. Use the
> same critic prompt each time.
