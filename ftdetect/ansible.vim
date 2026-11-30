" YAML anywhere below a directory holding ansible.cfg is Ansible, except files
" Ansible only copies or templates, CI workflows and compose files.
" vim-polyglot only recognises fixed names like site.yml or tasks/main.yml.
autocmd BufNewFile,BufRead *.yml,*.yaml
    \ if expand('<afile>:p') !~# '/\(files\|templates\|\.github\)/\|compose[^/]*\.ya\?ml$'
    \ && !empty(findfile('ansible.cfg', escape(expand('<afile>:p:h'), ' ,') . ';'))
    \ | set filetype=yaml.ansible |
    \ endif
