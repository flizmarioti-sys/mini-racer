function love.conf(t)
    t.window.title = "mini_racer"
    t.window.resizable = true
    t.window.highdpi = true
    t.window.fullscreen = false
    t.window.vsync = 1
    
    t.graphics.renderers = {"opengl"}

    -- Android packaging (used when exporting this project as an APK)
    t.packageName = "com.example.mini_racer"
    -- auto | portrait | landscape | sensorLandscape
    t.screenOrientation = "landscape"
end