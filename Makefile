# Test-suite entrypoint. Every tutorial is an exercise whose tests fail by
# default; `make test` runs them all.
RUBY ?= ruby

TUTORIALS := $(patsubst tutorials/%/,%,$(wildcard tutorials/*/))
TEST_TARGETS := $(addprefix test-,$(TUTORIALS))

.PHONY: test help $(TEST_TARGETS)

.DEFAULT_GOAL := test

# Run every tutorial. The recursive make passes -k so one unsolved exercise
# does not hide the rest; the overall exit status is still non-zero if any
# tutorial fails.
ifeq ($(strip $(TEST_TARGETS)),)
test:
	@echo "No tutorials found."
else
test:
	@$(MAKE) --no-print-directory -k $(TEST_TARGETS)
endif

# Run one tutorial: `make test-hello-world`.
$(TEST_TARGETS): test-%:
	@$(RUBY) $(wildcard tutorials/$*/test_*.rb)

help:
	@echo "Targets:"
	@echo "  make test          run every tutorial"
	@echo "  make test-<name>   run one tutorial (e.g. make test-hello-world)"
