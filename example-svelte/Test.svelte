<script lang="ts">
	let { myName }: { myName: string  } = $props()
</script>

{myName}

{#if true}
	<p>This is some text</p>
{/if}

<style>
	.hello {
		--var: 2;
	}
</style>