C_RED	= \033[1;31m
C_BLUE	= \033[1;34m
C_BROWN	= \033[0;33m
C_RESET	= \033[0m
DIR		= net_practice
URL		= https://cdn.intra.42.fr/document/document/46641/net_practice.1.9.tgz
ARCHIVE	= net_practice.1.9.tgz
RUN		= run.sh

all:		$(DIR)
			@echo "$(C_BROWN)Running program...$(C_RESET)"
			@cd $(DIR) && exec ./$(RUN)

$(DIR):
			@if [ ! -f $(ARCHIVE) ]; then\
				echo "$(C_BROWN)Downloading...$(C_RESET)";\
				wget $(URL);\
			fi
			@echo "$(C_BROWN)Extracting...$(C_RESET)"
			@tar -xf $(ARCHIVE)
			@touch $(DIR)

clean:
			@if [ -f $(ARCHIVE) ]; then\
				echo "$(C_BROWN)Removing file $(C_RED)$(ARCHIVE)$(C_RESET)";\
			fi
			@rm -f $(ARCHIVE)

fclean:		clean
			@if [ -d $(DIR) ]; then\
				echo "$(C_BROWN)Removing dir  $(C_BLUE)$(DIR)$(C_RESET)";\
			fi
			@rm -rf $(DIR)

re:			fclean all

.PHONY: clean fclean re all
