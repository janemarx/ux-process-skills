# Use your skill library with another agent

These skills were made with Claude. A skill is a folder with a text file in it called SKILL.md, and other agents can read that format too. My Hermes agents read my own skills from my vault. I haven't tried these public copies, or this readme, in another agent yet.

Fill in your folder, then paste this into your agent:

```
I want to use my skill library with you. It's in
[your skill library folder]. It was made with Claude.

1. Check your own current docs. Tell me if you can load SKILL.md
   skills, which folder you read them from, and what you call the
   instructions file.
2. Read my skills. List anything that only works in Claude, needs a
   tool you don't have, or needs another skill to come with it.
3. Tell me which skills will work as they are, which need a change,
   and which won't work. Wait for my go.
4. Copy the ones I pick into your skills folder. Don't touch the
   originals.
5. In the copies, change only what has to change, like the name of
   the instructions file, and show me each change.
6. Try one skill with me, and tell me what worked and what didn't.
```

The copies don't update on their own. When you change a skill in the library, do this again for that skill.
