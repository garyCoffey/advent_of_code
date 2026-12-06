.PHONY: run spec cop new-day

YEAR ?=
DAY ?=
INPUT ?=

ifeq ($(strip $(DAY)),)
ifneq ($(strip $(INPUT)),)
$(error INPUT requires DAY=<day>)
endif
RUN_COMMAND = rbenv exec ruby ./bin/run_days.rb $(if $(strip $(YEAR)),$(YEAR))
else
RUN_YEAR = $(if $(strip $(YEAR)),$(YEAR),2026)
RUN_COMMAND = rbenv exec ruby ./main.rb --year $(RUN_YEAR) --day $(DAY) $(if $(strip $(INPUT)),--input "$(INPUT)")
endif

NEW_DAY_YEAR = $(if $(strip $(YEAR)),$(YEAR),2026)
NEW_DAY_DAY = $(if $(strip $(DAY)),$(DAY),1)

run:
	$(RUN_COMMAND)

new-day:
	rbenv exec ruby ./bin/new_day.rb $(NEW_DAY_YEAR) $(NEW_DAY_DAY)

spec:
	rbenv exec bundle exec rspec ./advent --format documentation

cop:
	rbenv exec bundle exec rubocop