
# Debugging & Testing Week 17

**Student Name:** Asnea Kasan  
**Repository:** [week-1-18-activities](https://github.com/asneakasan/week-1-18-activities)

## Task 1: Git Bisect Hunt

### Objective
Use Git Bisect to identify the commit that introduced a bug in the project.

### Commands Used

Create a new branch:

```powershell
git checkout -b task1-bisect-hunt
```

Start Git Bisect:

```powershell
git bisect start
git bisect bad HEAD
git bisect good 925a5f9
```

Git identified the first bad commit:

```text
a0de1cc971a0a70e63a48834528dd963a593e6ab
```

Commit message:

```text
Update page subtitle formatting
```

### Finish Git Bisect

```powershell
git bisect reset
git checkout main
```

## Notes

- Git Bisect helps identify which commit introduced a bug.
- A good commit is one where the bug is not present.
- A bad commit is one where the bug is present.
- Git Bisect narrows down the possible commit using binary search.

## Conclusion

This activity introduced me to Git Bisect and how it can help locate a problematic commit. I also practiced creating a branch and returning to the main branch.
