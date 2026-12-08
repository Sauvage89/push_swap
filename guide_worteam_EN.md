# Working as a team on the same Git: branches and merges

We'll be working on the same repo as a team, so let's take a look at how
`branch`es and `merge`s work.

## The problem: everyone on `main`

During the piscine, we all worked on one single branch: `main`.
The catch is that this time there will be two of us working on the same branch.

**Example:**

1. worker1 and worker2 clone the project at the same time.
2. worker1 works and pushes their work.
3. worker2 tries to push too, but gets an error saying their
   `git history is not up to date`.

What's happening is that worker2 is no longer in sync with GitHub: they're
trying to push from a commit that already has a "next one". That's what
makes the push fail.

## The solution: one branch per person

So we're going to use `branch`es.

**Example:**

1. worker1 and worker2 clone the project at the same time.
2. worker1 creates their own branch `fix/logtime`.
3. worker1 pushes their work on `fix/logtime`.
4. worker2 creates their own branch `fix/pc_r3-r11-p5`.
5. worker2 pushes their work on `fix/pc_r3-r11-p5`.
6. worker2 calls worker1 to merge their work into `main`. The merge goes through.
7. worker1 calls worker2 to merge their work into `main`. The merge goes through.

## The merge: where it can get tricky

The `merge` is the moment where we deal with potential file conflicts.
This step can get complicated if both people's work is close together
(same file, same lines...). That's why it's always better to do the
`merge` together.
