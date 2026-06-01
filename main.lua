-----------------------------------------------------------------------------------------
--
-- main.lua
--
-----------------------------------------------------------------------------------------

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