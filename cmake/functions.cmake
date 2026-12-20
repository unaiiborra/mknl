include_guard(GLOBAL)

function(smk_add_link_defs target)
    foreach(def IN LISTS ARGN)
        target_link_options(${target} PRIVATE
            -Wl,--defsym=${def}
        )
    endforeach()
endfunction()
