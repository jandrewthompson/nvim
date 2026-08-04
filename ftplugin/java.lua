local jdtls = require('jdtls')

local root_markers = {
    '.git',
    'mvnw',
    'gradlew',
    'pom.xml',
    'build.gradle',
    'build.gradle.kts',
    'settings.gradle',
    'settings.gradle.kts',
}

local root_dir = require('jdtls.setup').find_root(root_markers)
if root_dir == nil then
    return
end

local mason_jdtls = vim.fn.stdpath('data') .. '/mason/bin/jdtls'
local jdtls_cmd = vim.fn.executable(mason_jdtls) == 1 and mason_jdtls or vim.fn.exepath('jdtls')

if jdtls_cmd == nil or jdtls_cmd == '' then
    vim.notify('jdtls executable not found. Install it with :MasonInstall jdtls', vim.log.levels.WARN)
    return
end

local project_name = vim.fn.fnamemodify(root_dir, ':p:t')
local workspace_dir = vim.fn.stdpath('data') .. '/jdtls-workspace/' .. project_name
local sdkman_current_java = vim.fn.expand('~/.sdkman/candidates/java/current')

local function sdkman_runtime(name, version)
    local candidates = vim.fn.expand('~/.sdkman/candidates/java')
    local matches = vim.fn.glob(candidates .. '/' .. version .. '.*', false, true)

    if #matches == 0 then
        return nil
    end

    table.sort(matches)

    return {
        name = name,
        path = matches[#matches],
    }
end

local runtimes = {}
for _, runtime in ipairs({
    sdkman_runtime('JavaSE-11', '11'),
    sdkman_runtime('JavaSE-17', '17'),
    sdkman_runtime('JavaSE-21', '21'),
}) do
    if runtime ~= nil then
        table.insert(runtimes, runtime)
    end
end

local capabilities = vim.lsp.protocol.make_client_capabilities()
local ok, cmp_nvim_lsp = pcall(require, 'cmp_nvim_lsp')
if ok then
    capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
end

jdtls.start_or_attach({
    cmd = {
        'env',
        'JAVA_HOME=' .. sdkman_current_java,
        'PATH=' .. sdkman_current_java .. '/bin:' .. vim.env.PATH,
        jdtls_cmd,
        '-data',
        workspace_dir,
    },
    root_dir = root_dir,
    capabilities = capabilities,
    settings = {
        java = {
            configuration = {
                updateBuildConfiguration = 'interactive',
                runtimes = runtimes,
            },
        },
    },
})
