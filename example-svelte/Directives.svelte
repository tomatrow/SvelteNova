<!-- Directives.svelte - Test file for new tree-sitter-svelte grammar -->
<script lang="ts">
	import { fly, fade } from "svelte/transition"
	import { flip } from "svelte/animate";

	let count = 0
	let active = false
	let isActive = false
	let textColor = 'blue'
	let name = ''
	let inputElement: HTMLInputElement

	function handleClick(event: MouseEvent) {
		count++
	}

	function handleSubmit(event: SubmitEvent) {
		console.log('submitted')
	}
	
	function someAction(element: Element) {
		return {}
	}
</script>

<!-- Event directives with modifiers -->
<button on:click={handleClick}>Simple click</button>
<button on:click|preventDefault={handleClick}>With preventDefault</button>
<button on:click|stopPropagation={handleClick}>With stopPropagation</button>
<button on:click|preventDefault|stopPropagation={handleClick}>Multiple modifiers</button>
<button on:click|once={handleClick}>Once modifier</button>
<button on:click|capture={handleClick}>Capture modifier</button>
<button on:click|passive={handleClick}>Passive modifier</button>
<button on:click|nonpassive={handleClick}>Nonpassive modifier</button>
<button on:click|self={handleClick}>Self modifier</button>
<button on:click|trusted={handleClick}>Trusted modifier</button>

<!-- Class directive -->
<div class:active={isActive}>Class directive</div>
<div class:active>Shorthand class directive</div>
<div class:is-active={isActive}>Hyphenated class name</div>

<!-- Style directive -->
<span style:color={textColor}>Style directive</span>
<span style:color="red">Static style value</span>
<span style:--custom-property={textColor}>CSS custom property</span>

<!-- Bind directive -->
<input bind:value={name} />
<input bind:this={inputElement} />

<!-- Other directives -->
<div use:someAction>Use directive</div>
<div transition:fade>Transition directive</div>
<div in:fly={{ y: 200 }}>In transition</div>
<div out:fade>Out transition</div>

<!-- animate: requires keyed each block -->
{#each [1] as item (item)}
	<div animate:flip>Animate directive</div>
{/each}

<!-- Form with multiple directives -->
<form on:submit|preventDefault={handleSubmit}>
	<input bind:value={name} />
	<button type="submit">Submit</button>
</form>

<!-- Regular attributes (should still work) -->
<a href="/about" class="link">Regular href</a>
<img src="/image.png" alt="Regular src" />
<div id="main" data-testid="container">Regular attributes</div>

<!-- Style inline -->
<div style="color: red; --var: 0;">Inline style</div>

<!-- Attachments -->
<div 
	style:color="red"
	style:background="blue"
	style="color: red"
	{@attach (element) => {
		console.log({ element })
		
		function someAction(element: Element) {
			return {}
		}
	}}
>Attachments</div>

<style>
	.active {
		--var: 0;
		color: green;
	}
</style>
