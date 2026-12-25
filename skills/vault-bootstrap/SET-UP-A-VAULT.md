# Set up a vault

## What a vault is

A vault is a folder. Mine holds everything: markdown files, HTML files, my project files, PDF exports, audio recordings and transcripts. Markdown is easy for the AI to read. HTML is easy for me to read.

Obsidian is a free program for viewing markdown files. The folder works without it. Syncing between computers is the part Obsidian charges for, $5 a month. Syncthing does it for free.

It's the first time in my life I've had the file system I imagine in my head, in real life.

## How to set one up

1. **Get your chats.** Download your data from ChatGPT and everybody else. Or go through one by one and have each AI write a markdown summary of the conversation.
2. **Talk out your folders.** Talk to your AI, ask it a bunch of questions, and figure out a folder structure based on your life.
3. **Make the rules.** Ask it about sorting. Ask it about naming. You make all the choices. One of mine: the AI is not allowed to make its own top level folders.
4. **Put the chats in.** Use Obsidian and an import plugin to bring everything in and sort it. I used Nexus AI Chat Importer. Expect a few rounds of telling the AI where things go.
5. **Tell /vault-bootstrap.** Have your AI customize the skill to you and the vault you set up, so it knows where things go based on the topic you're on.
6. **Work from it.** After that you don't import anything. The AI writes the file paths into your project files and writes itself handoffs.

## One prompt to start

Paste this into your AI and it walks you through all six.

```
We're setting up my vault. A vault is one folder on my computer that
holds everything: notes, project files, PDFs, recordings,
transcripts.

You take the reins and walk me through it. Ask me one question at a
time and wait for my answer. If you can't do something yourself,
walk me through it one step at a time.

1. Ask who I am, what I do, and what I want the vault for.
2. Ask if I have my chats yet. If I don't, tell me how to export
   them from each AI I use, or how to have each one write a markdown
   summary of a conversation. If an export takes a while, keep going
   and come back to it.
3. Ask me questions about my life and my work until we have a folder
   structure. Ask where on my computer the vault goes and what to
   call it. Show it to me. I approve it before you make anything.
4. Ask me about sorting and naming: where each kind of thing goes,
   how files get named, what happens when something doesn't fit. I
   make every choice. Write my choices down as rules in one
   instructions file at the top of the vault (in Claude, that is
   CLAUDE.md).
5. Help me install Obsidian, which is free, and a chat import
   plugin. Nexus AI Chat Importer is one. Bring my chats in and sort
   them by my rules. Ask me about anything that doesn't fit.
6. If I have the /vault-bootstrap skill, update it to match this
   vault and these rules.

Rules for you: never make a top level folder without asking me.
Never delete anything. Before you move files, tell me the plan in
plain words and wait for me to say go.
```

## If you use more than one computer

```
Help me set up Syncthing so my vault folder stays the same on all my
computers. It's free. Walk me through it one step at a time. Turn on
file versioning before the first sync, so a file deleted on one
computer can be brought back. Tell me when to close Obsidian.
```

## Pruning

The vault can overflow. I don't automate that. I want to be in the loop, so we talk it out when it comes up. Have fun pruning. You're on your own with that.
