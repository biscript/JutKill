local composer = require( "composer" )

local scene = composer.newScene()

-- -----------------------------------------------------------------------------------
-- Code outside of the scene event functions below will only be executed ONCE unless
-- the scene is removed entirely (not recycled) via "composer.removeScene()"
-- -----------------------------------------------------------------------------------




-- -----------------------------------------------------------------------------------
-- Scene event functions
-- -----------------------------------------------------------------------------------

-- create()
function scene:create( event )

    local sceneGroup = self.view
    -- Code here runs when the scene is first created but has not yet appeared on screen

    local function ngIntro()
        local ngLogo = display.newGroup()

        local background = display.newImage(
            ngLogo,
            "resources/images/logo/ng_bg.png",
            display.contentCenterX,
            display.actualContentHeight
        )
        local tank = display.newImage(
            ngLogo,
            "resources/images/logo/ng_tank.png",
            display.contentCenterX,
            display.actualContentHeight
        )
        local labelBox = display.newRect(
            ngLogo,
            display.contentCenterX, 0,
            display.actualContentWidth, 60
        )
        local label = display.newImage(
            ngLogo,
            "resources/images/logo/ng_label.png",
            display.contentCenterX,
            display.actualContentHeight
        )

        local introSound = audio.loadStream "resources/sounds/intro/ng-startup.ogg"

        audio.play( introSound )

        background:scale( 0, 0 )
        background.rotation = 0
        tank:scale( 0, 0.3 )
        tank.y = display.actualContentHeight + tank.height
        labelBox.anchorY = 1
        labelBox.y = display.actualContentHeight + labelBox.height
        labelBox:setFillColor( 0, 0, 0 )
        label:scale( 0.08, 0.08 )
        label.anchorY = 1
        label.y = display.safeActualContentHeight + label.height
        label.fill.effect = "filter.brightness"
        label.fill.effect.intensity = 1

        local backgroundScaleAnimate = transition.to(
            background, {
                time = audio.getDuration( introSound ) - 5000,
                xScale = 0.3,
                yScale = 0.3,
                transition = easing.outBounce
            }
        )
        local backgroundSpinAnimate = transition.to(
            background, {
                time = 30000,
                rotation = 360,
                iterations = 0,
                transition = easing.linear
            }
        )
        local tankScaleAnimate = transition.to(
            tank, {
                time = audio.getDuration( introSound ) - 5000,
                xScale = 0.25,
                yScale = 0.25,
                transition = easing.outBounce
            }
        )
        local tankPostitionAnimate = transition.to(
            tank, {
                time = audio.getDuration( introSound ) - 5000,
                y = display.contentCenterY
            }
        )
        local labelBoxPostitionAnimate = transition.to(
            labelBox, {
                time = audio.getDuration( introSound ) - 5000,
                y = display.actualContentHeight
            }
        )
        local labelPostitionAnimate = transition.to(
            label, {
                time = audio.getDuration( introSound ) - 2500,
                y = display.actualContentHeight + labelBox.height / 3
            }
        )

        timer.performWithDelay(
            audio.getDuration( introSound ) - 300,
            function()
                transition.cancel( ngLogo )
                background.fill.effect = "filter.brightness"
                background.fill.effect.intensity = -1
                label.fill.effect = "filter.brightness"
                label.fill.effect.intensity = -1
            end
        )
        timer.performWithDelay(
            audio.getDuration( introSound ),
            function() display.remove( ngLogo ) end
        )
    end

    ngIntro()
end


-- show()
function scene:show( event )

    local sceneGroup = self.view
    local phase = event.phase

    if ( phase == "will" ) then
        -- Code here runs when the scene is still off screen (but is about to come on screen)

    elseif ( phase == "did" ) then
        -- Code here runs when the scene is entirely on screen

    end
end


-- hide()
function scene:hide( event )

    local sceneGroup = self.view
    local phase = event.phase

    if ( phase == "will" ) then
        -- Code here runs when the scene is on screen (but is about to go off screen)

    elseif ( phase == "did" ) then
        -- Code here runs immediately after the scene goes entirely off screen

    end
end


-- destroy()
function scene:destroy( event )

    local sceneGroup = self.view
    -- Code here runs prior to the removal of scene's view

end


-- -----------------------------------------------------------------------------------
-- Scene event function listeners
-- -----------------------------------------------------------------------------------
scene:addEventListener( "create", scene )
scene:addEventListener( "show", scene )
scene:addEventListener( "hide", scene )
scene:addEventListener( "destroy", scene )
-- -----------------------------------------------------------------------------------

return scene