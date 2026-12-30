// Plugin entry point - import, invoke, and aggregate all plugins

import yttPluginFactory from './ytt.mjs';
import searxngPluginFactory from './searxng.mjs';

/**
 * Validates that a plugin returns a proper Hooks object
 */
function validateHooks(pluginName, hooks) {
  if (!hooks || typeof hooks !== 'object') {
    throw new Error(`Plugin "${pluginName}" did not return a valid Hooks object`);
  }
  if (hooks.tool !== undefined && typeof hooks.tool !== 'object') {
    throw new Error(`Plugin "${pluginName}" has invalid tool configuration`);
  }
  return true;
}

/**
 * Registers a tool with duplicate detection
 */
function registerTool(toolName, toolDef, registeredToolNames, pluginName) {
  if (registeredToolNames.has(toolName)) {
    throw new Error(`Duplicate tool name "${toolName}" - already registered by plugin "${pluginName}"`);
  }
  registeredToolNames.add(toolName);
  return toolDef;
}

/**
 * Plugin factory function for OpenCode
 * @param {object} input - Plugin input context
 * @param {object} input.client - OpenCode client instance
 * @param {object} input.project - Project information
 * @param {string} input.directory - Working directory
 * @param {string} input.worktree - Project worktree root
 * @param {URL} input.serverUrl - Server URL
 * @param {object} input.$ - Shell instance
 */
export default async function loadPlugins(input) {
  const allHooks = {};
  const registeredToolNames = new Set();

  // Load ytt plugin
  const yttHooks = await yttPluginFactory(input);
  validateHooks('ytt', yttHooks);
  if (yttHooks.tool) {
    const yttTools = {};
    for (const [toolName, toolDef] of Object.entries(yttHooks.tool)) {
      yttTools[toolName] = registerTool(toolName, toolDef, registeredToolNames, 'ytt');
    }
    Object.assign(allHooks, { tool: { ...allHooks.tool, ...yttTools } });
  }

  // Load searxng plugin
  const searxngHooks = await searxngPluginFactory(input);
  validateHooks('searxng', searxngHooks);
  if (searxngHooks.tool) {
    const searxngTools = {};
    for (const [toolName, toolDef] of Object.entries(searxngHooks.tool)) {
      searxngTools[toolName] = registerTool(toolName, toolDef, registeredToolNames, 'searxng');
    }
    Object.assign(allHooks, { tool: { ...allHooks.tool, ...searxngTools } });
  }

  return allHooks;
}
