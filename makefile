
.PHONY: all FORCE

all: README.md

README.md: FORCE
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "Project: Guessing Game" >> README.md
	@echo "" >> README.md
	@echo "Date and time make was executed:" >> README.md
	@date >> README.md
	@echo "" >> README.md
	@echo "Number of lines in guessinggame.sh:" >> README.md
	@wc -l < guessinggame.sh >> README.md
	@echo "" >> README.md
	@echo "This project is a Bash guessing game." >> README.md

FORCE:
