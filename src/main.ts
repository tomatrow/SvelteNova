import type { LSConfig } from 'svelte-language-server/dist/src/ls-config'

// async function delay(ms = 0) {
// return new Promise<void>((resolve) => setTimeout(resolve, ms))
// }

// function toastError(error: unknown) {
// const notification = new NotificationRequest()
//
// notification.title = 'Error'
// notification.body =
//   error instanceof Error
//     ? error.message
//     : typeof error === 'string'
//       ? error
//       : 'Unknown error'
//
// nova.notifications.add(notification)
// }

// function useConfigValue(key: string, onChange: (value: string | null) => void) {
// let value = nova.config.get(key, 'string')
//
// nova.config.onDidChange<string>(key, (newValue) => {
// if (value === newValue) return
// value = newValue
// onChange(newValue)
// })
//
// return value
// }

/**
 * @param executablePath
 * @param options
 * @param  [stdin] - Optional text to write to stdin
 * @returns process result
 */
// async function runAsync(
// executablePath: string,
// options: ConstructorParameters<typeof Process>[1],
// ) {
// return new Promise<{ code: number; stdout: string; stderr: string }>(
//   (resolve) => {
//     const process = new Process(executablePath, options)
//
//     let stdout = ''
//     let stderr = ''
//
//     process.onStdout((line) => (stdout += line))
//     process.onStderr((line) => (stderr += line))
//     process.onDidExit((code) => resolve({ code, stdout, stderr }))
//
//     process.start()
//   },
// )
// }

function getServerPath() {
  return nova.path.join(nova.extension.globalStoragePath, 'server')
}

// async function checkForUpdates() {
// const outdated = await Promise.race([
//   runAsync('/usr/bin/env', {
//     args: ['npm', 'outdated'],
//     cwd: getServerPath(),
//   }),
//   delay(10 * 1000),
// ])
// console.log(JSON.stringify({ outdated }))
// if (!outdated?.code) return
//
// await Promise.race([
//   runAsync('/usr/bin/env', {
//     args: ['npm', 'i', 'svelte-language-server@latest'],
//     cwd: getServerPath(),
//   }),
//   delay(10 * 1000),
// ])
//
// return true
// }

// let rawPreferences: string | null = null
let client: LanguageClient | undefined

function createClient() {
  client?.stop()

  const initializationOptions: { configuration?: LSConfig } = {
    // configuration: defaultLSConfig,
  }
  //
  // try {
  // initializationOptions.preferences = JSON.parse(rawPreferences || '{}')
  // } catch (error) {
  // toastError(`Failed to parse preferences: \n${error}`)
  // }

  const path = nova.path.join(getServerPath(), 'server.sh')

  console.log(`path ${path}`)

  client = new LanguageClient(
    'svelte-langserver',
    'Svelte Language Server',
    { type: 'stdio', path },
    { syntaxes: ['svelte'], initializationOptions },
  )

  // Add more detailed logging
  client.onDidStop((error) => {
    console.log(`Client stopped:`, JSON.stringify({ error }))
  })

  // Log language server messages
  client.onNotification('window/logMessage', (params) => {
    console.log('LS Log:', params)
  })

  console.log('created client')

  client.start()

  console.log('started client')
}

export async function activate() {
  console.log('activate')

  // rawPreferences = useConfigValue(
  // 'com.ajcaldwell.nano-svelte.preferences',
  // (newRawPreferences) => {
  //   rawPreferences = newRawPreferences
  //   console.log('recreating client due to preferences change')
  //   createClient()
  // },
  // )

  console.log('creating initial client')
  createClient()

  // checkForUpdates()
  //   .catch(toastError)
  //   .then((didUpdate) => {
  //     if (!didUpdate) return
  //     console.log('recreating client after dependency update')
  //     createClient()
  //   })
}

export async function deactivate() {
  console.log('deactivate')

  client?.stop()
}
