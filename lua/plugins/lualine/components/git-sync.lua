local icons = IconSliver.git.sync
local cache = { ahead = 0, behind = 0 }

local function fetch_counts()
  local cwd = vim.fn.getcwd()

  -- First try with a tracked upstream
  vim.system(
    { 'git', 'rev-list', '--count', '--left-right', '@{upstream}...HEAD' },
    { cwd = cwd, text = true },
    function(result)
      if result.code == 0 and result.stdout then
        local behind, ahead = result.stdout:match '(%d+)%s+(%d+)'
        cache.ahead = tonumber(ahead) or 0
        cache.behind = tonumber(behind) or 0
        vim.schedule(function() require('lualine').refresh() end)
        return
      end

      -- No upstream set — count commits not present on any remote
      vim.system(
        { 'git', 'rev-list', '--count', 'HEAD', '--not', '--remotes' },
        { cwd = cwd, text = true },
        function(fallback)
          if fallback.code == 0 and fallback.stdout then
            cache.ahead = tonumber(fallback.stdout:match '%d+') or 0
          else
            cache.ahead = 0
          end
          cache.behind = 0
          vim.schedule(function() require('lualine').refresh() end)
        end
      )
    end
  )
end

local function get_icon()
  fetch_counts()

  local ahead = cache.ahead
  local behind = cache.behind

  if ahead == 0 and behind == 0 then
    return icons.synced
  elseif ahead > 0 and behind > 0 then
    return icons.both
  elseif ahead > 0 then
    return icons.ahead
  else
    return icons.behind
  end
end

return get_icon
