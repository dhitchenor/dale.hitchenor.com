#metadata((
  title: "Different workflows aren't incorrect workflows",
  date: "2026-12-28",
  category: "Programming",
  tags: ("git", "branchwide", "open source", "psychology"),
  slug: "different-workflows-and-branchwide",
  summary: "Why another person's way of working isn't wrong, and how keeping each version on its own branch led to a tool called Branchwide.",
))

Tell someone how you organise your work, and there's a good chance they'll
tell you how you should be doing it instead (I can run them off, while
ticking them off on my fingers, fairly easily). They usually mean well.
Their way works for them, most people they know do it the same way,
and yours looks strange.

But "most people do it like this" only tells you what's common. It doesn't
mean that everything else is a mistake.

== Same answer, different route

A good example comes from mathematicians. You'd think that if any group had
settled on one correct method, it would be them.

Ann Dowker gave 44 professional mathematicians the same 20 multiplication and
division problems, and asked them to estimate the answers and explain how they
did it #cite(<dowker1992>). They were accurate. They were also all over the
place: a single problem drew as many as 23 different strategies, and all but
two of the 44 used at least one that nobody else had used on that problem. When
18 of them were tested again months later, they had changed their approach on
between 9 and 17 of the 20 problems.

So these were experts, getting good answers, and they didn't agree with each
other on the method; with all due respect, in seems that some didn't even
agree with themselves.

Herbert Simon made a similar point in 1975 using the Tower of Hanoi, the puzzle
where you move a stack of discs from one peg to another. He described several
quite different strategies that all solve it #cite(<simon1975>). What changes is
what each one asks of you. Some lean on memory, others on looking at what's in
front of you. The best one depends partly on who is doing the solving.

== Why other ways look wrong

If several methods work, why are we so quick to correct each other?

Part of it is that we overestimate how normal we are. Ross, Greene and House
called this the _false consensus effect_ #cite(<ross1977>). Across four studies,
people tended to see their own choices as relatively common, and to read more
into the personality of anyone who chose differently. It's a short step from
"nobody does it like that" to "there's something wrong with doing it like that".

Familiarity plays a part too. Bilalić, McLeod and Gobet tracked the eyes of
expert chess players who had already found one solution to a problem
#cite(<bilalic2008>). The players said they were searching for a better one, but
their eyes kept going back to the parts of the board that belonged to the
solution they already had. Knowing a good way to do something can make it harder
to see another; potentially stymieing creativity in the process (I have more
thoughts on this, but I will leave that for another post).

None of these studies were about software, and they don't show that every method
is as good as every other. Some approaches really are worse. The point is more
genuine than that: 'unfamiliar' and 'wrong' are different things, and it's worth
checking which one you're looking at. That goes for me as much as anyone.

== Git has this argument too

In 2010, Vincent Driessen wrote up a way of using branches that became known as
git-flow. It got so popular that people began treating it as the standard. Ten
years later he added a note to the top of his own article, saying that it was
never meant to be a cure-all, that teams who release continuously would be better
served by something simpler, and that it may still suit software with explicit
versions. His advice was to look at your own situation and decide for yourself
#cite(<driessen2010>).

The usual advice today is to keep one main branch and merge everything into it
quickly. For a lot of projects, that's a sensible default.

It isn't how all of mine work.

== One version, one branch

Some of the repositories I look after keep each version on its own branch. There
might be a `12.0`, a `9.4.4` and a few more besides, and each one is a complete,
working copy of the project at that version. If somebody needs an older version,
it's right there. The branches aren't waiting to be merged, because they were
never meant to be; it retains historial purposes, and can be beneficial for
testing and debugging.

It's easy to follow, and it suits the job. It does have one annoying side,
though: some changes belong on every branch; and with more branches, the job
becomes expotentially more time-consuming, with more margin for error.

Say a package is dropped from a base image, and one line has to come out of a
Dockerfile. It's a five-second edit. With eight versions, it's also eight
checkouts, eight edits, eight commits and eight pushes, with eight chances to
miss one or make a typo. The line probably isn't on the same line number in each
branch either, and one or two branches may not have it at all.

I could have changed how those repositories are organised to suit the tools. I
decided I'd rather have a tool that suits the repositories.

== Branchwide

#link("https://github.com/dhitchenor/branchwide")[Branchwide] makes the same
change across as many branches as you like, in one go. It's a small program
written in GO (or golang) that opens a page in your browser and runs entirely
on your own computer.

You give it a repository, tick the branches, and choose what to change:

- Pick lines from a file, then replace part of them or remove them. It finds the same line on each branch, even if the line number is different.
- Or search every file for some text, and either replace it or remove the lines that contain it.

Before anything happens, you see exactly what will change on each branch, and
which branches will be left alone and why. When you're happy with it, it commits
and pushes to all of them. It's an incredibly nifty little program, and I have
been using it for a while now, without releasing it. Today, that changes.

A few other things mattered to me:

- *It won't overwrite other people's work.* If somebody has pushed to a branch since you loaded it, that branch is refused.
- *Tidying up is optional.* After pushing, you can squash the change into the previous commit. If you'd rather keep it as its own commit, leave it there.
- *It isn't tied to one host.* It works with GitHub, GitLab, Gitea and Forgejo. After a squash, it can also clear out the old workflow runs, where the host allows it.
- *It only uses the logins you give it.* It doesn't touch the git settings or keys already on your computer.

As I mentioned earlier, It's written in Go, runs on Linux, Windows and macOS,
and is open source under the MIT license.

== If this isn't how you work

Then you may never need it, and that's fine. If you have one main branch and it
suits you, keep it.

But if you also keep a branch for every version, and you've been told more than
once that you're doing it wrong, both you and I, disagree; you just didn't have
the right tool.. and now you do.

Check it out at #link("https://github.com/dhitchenor/branchwide")[Branchwide], and run your projects your own way. Contributions
are welcome, so please reach out, and lets discuss what else you would like to
see. Thank you for reading; I hope this finds you, well.

#bibliography((
  dowker1992: "A. Dowker, “Computational estimation strategies of professional mathematicians,” _Journal for Research in Mathematics Education_, vol. 23, no. 1, pp. 45–55, Jan. 1992, doi: 10.2307/749163.",
  simon1975: "H. A. Simon, “The functional equivalence of problem solving skills,” _Cognitive Psychology_, vol. 7, no. 2, pp. 268–288, Apr. 1975, doi: 10.1016/0010-0285(75)90012-2.",
  ross1977: "L. Ross, D. Greene, and P. House, “The ‘false consensus effect’: An egocentric bias in social perception and attribution processes,” _Journal of Experimental Social Psychology_, vol. 13, no. 3, pp. 279–301, May 1977, doi: 10.1016/0022-1031(77)90049-X.",
  bilalic2008: "M. Bilalić, P. McLeod, and F. Gobet, “Why good thoughts block better ones: The mechanism of the pernicious Einstellung (set) effect,” _Cognition_, vol. 108, no. 3, pp. 652–661, Sep. 2008, doi: 10.1016/j.cognition.2008.05.005.",
  driessen2010: "V. Driessen, “A successful Git branching model,” nvie.com, Jan. 5, 2010 (note added Mar. 5, 2020). [Online]. Available: https://nvie.com/posts/a-successful-git-branching-model/. [Accessed: Dec. 28, 2026].",
))
