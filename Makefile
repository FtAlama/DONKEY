NAME	:= donkey
BUILD	:= build

all: ${NAME}

$(NAME):
	@echo "Default mode: debug"
	@cmake -B $(BUILD) -DCMAKE_BUILD_TYPE=debug
	@cmake --build $(BUILD) -j
	@cp $(BUILD)/$(NAME) .

debug: $(NAME)

release:
	@cmake -B $(BUILD) -DCMAKE_BUILD_TYPE=Release
	@cmake --build $(BUILD) -j
	@cp $(BUILD)/$(NAME) .

clean:
	@cmake --build $(BUILD) --target clean 2>/dev/null || true

fclean:
	@rm -rf $(BUILD) $(NAME)

re: fclean
	@$(MAKE)

.PHONY: all $(NAME) clean fclean release debug
