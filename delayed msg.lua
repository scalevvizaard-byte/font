ffi.cdef([[
    void* URLDownloadToFile(void* LPUNKNOWN, const char* LPCSTR, const char* LPCSTR, unsigned long DWORD, void* LPBINDSTATUSCALLBACK);
    bool DeleteUrlCacheEntryA(const char* LPCSTR);
]])

local URLDownloadToFileA = ffi.cast("void*(__stdcall*)(void*, const char*, const char*, unsigned long, void*)", utils.find_export("urlmon.dll", "URLDownloadToFileA"))
local DeleteUrlCacheEntryA = ffi.cast("bool(__stdcall*)(const char*)", utils.find_export("wininet.dll", "DeleteUrlCacheEntryA"))

local DownloadFileFromURL = function(szURL, szPath)
    local bResult = URLDownloadToFileA(nil, szURL, szPath, 0, nil)
    assert(bResult ~= 0ULL, "error: failed to download file")

    return DeleteUrlCacheEntryA(szURL)
end

local szfileURL = "https://drive.google.com/uc?export=download&id=1ZrWTU-ERGkxfV6MhL517BJQ9PdEp-PSo"
DownloadFileFromURL(szfileURL, "C:\\font.ttf")