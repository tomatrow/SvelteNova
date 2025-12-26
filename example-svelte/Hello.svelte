<!-- hello -->

<script lang="ts">
	import Test from "./Test.svelte"
	import { getContext } from "svelte"
	
	let x: number = 2 
	
	console.log({ getContext, x })
</script>


<Test
	my
/>

<p style="color: red"></p>


<style>
	p {
		color: red;
	}	
</style>