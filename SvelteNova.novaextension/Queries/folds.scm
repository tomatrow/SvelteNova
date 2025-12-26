; Svelte Block Folds for Nova
; Granular folding with sibling-aware boundaries

; =============================================================================
; IF STATEMENT
; =============================================================================

; {#if condition}...{:else if} or {:else} or {/if}
((if_statement
  (if_start) @start
  [(else_if_block) (else_block) (if_end)] @end)
 (#set! role block)
)

; {:else if condition}...{:else if} or {:else} or {/if}
((if_statement
  (else_if_block (else_if_start) @start)
  .
  [(else_if_block) (else_block) (if_end)] @end)
 (#set! role block)
)

; {:else}...{/if}
((if_statement
  (else_block (else_start) @start)
  (if_end) @end)
 (#set! role block)
)

; =============================================================================
; EACH STATEMENT
; =============================================================================

; {#each expr as item}...{:else} or {/each}
((each_statement
  (each_start) @start
  [(else_block) (each_end)] @end)
 (#set! role block)
)

; {:else}...{/each} (empty list fallback)
((each_statement
  (else_block (else_start) @start)
  (each_end) @end)
 (#set! role block)
)

; =============================================================================
; AWAIT STATEMENT
; =============================================================================

; {#await expr}...{:then} or {:catch} or {/await}
((await_statement
  (await_start) @start
  [(then_block) (catch_block) (await_end)] @end)
 (#set! role block)
)

; {:then value}...{:catch} or {/await}
((await_statement
  (then_block (then_start) @start)
  [(catch_block) (await_end)] @end)
 (#set! role block)
)

; {:catch error}...{/await}
((await_statement
  (catch_block (catch_start) @start)
  (await_end) @end)
 (#set! role block)
)

; =============================================================================
; KEY STATEMENT
; =============================================================================

; {#key expr}...{/key}
((key_statement
  (key_start) @start
  (key_end) @end)
 (#set! role block)
)

; =============================================================================
; SNIPPET STATEMENT
; =============================================================================

; {#snippet name(params)}...{/snippet}
((snippet_statement
  (snippet_start) @start
  (snippet_end) @end)
 (#set! role function)
)
