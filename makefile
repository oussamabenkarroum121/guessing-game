# Generate README.md with project information and the Bash script line count.

README.md: guessinggame.sh makefile
	@printf '# Guessing Game\n\n' > README.md
	@printf 'A Bash program that asks the user to guess the number of regular files in the current directory.\n\n' >> README.md
	@printf '**Generated on:** %s\n\n' "$$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@printf '**Lines of code in guessinggame.sh:** %s\n' "$$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md

.PHONY: clean
clean:
	rm -f README.md
