
MODE.name = "superfighters"

local MODE = MODE

local radius = nil
local mapsize = 7500
-- MODE.MapSize = mapsize

StartTime = StartTime or 0

zb.ROUND_START = zb.ROUND_START or 0

ZonePos = ZonePos or Vector(0,0,0)
dmmusic = dmmusic or nil

local roundend = false

local snds = {
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/iwhxpivf/01.%20A%20Grim%20Feeling.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/mtgdygkh/02.%20Alley%20.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/fflmfnap/03.%20Anarchy%20.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/korpbnkj/05.%20Balista.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/kskuvrwi/09.%20Cowboy%20Robot.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/pzdrcika/11.%20Downtown.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/ttnjhkbe/14.%20Funnyman.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/imlvujpu/17.%20Hazardous.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/digfibga/18.%20Heroes%20Battle.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/leltjoug/19.%20High%20Moon.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/vmvsazvg/20.%20Iron%20Fists.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/rwhvibkt/25.%20Military.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/ptymnflo/26.%20Rooftops.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/odapyyyv/27.%20Rust%20And%20Gore.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/icnhxrsl/28.%20Seek%20And%20Destroy.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/awhxnyct/29.%20SFD%20Classic.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/jrhivbwe/30.%20Shards.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/gucepmnf/31.%20Steamship%20Synths.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/mumzmlvt/32.%20Steamship.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/gakzpeyi/33.%20Steamy.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/rlfuhzdr/34.%20Submarine.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/pxtzqfeh/38.%20The%20Dragon.mp3",
	"https://vgmtreasurechest.com/soundtracks/superfighters-deluxe-original-soundtrack-2018/wkmgufqo/39.%20Zombie%20Nightmare.mp3",
}

local function restartMusic()
	local snd = snds[math.random(#snds)]

	if IsValid(dmmusic) then
		dmmusic:Stop()
		dmmusic = nil
	end
	
	sound.PlayURL(snd, "mono noblock noplay", function(station, errID, err)
		if IsValid(station) then
			station:SetVolume(0.1)
			
			dmmusic = station
		else
			print(errID, err)
		end
	end)
end

net.Receive("supfight_start",function()	
	roundend = false

	restartMusic()

	zb.RemoveFade()
	
    StartTime = CurTime()
	ZonePos = net.ReadVector()
    --surface.PlaySound("snd_jack_hmcd_deathmatch.mp3")
end)

local fighter = {
    objective = "Kill everyone.",
    name = "Superfighter",
    color1 = Color(0,120,190)
}

--local zonemodel = ClientsideModel("models/hunter/misc/sphere375x375.mdl",RENDERGROUP_TRANSLUCENT)
--zonemodel:SetNoDraw(true)
--zonemodel:SetMaterial("hmcd_dmzone")

local mat = Material("hmcd_dmzone")

local mapsize = 7500

function MODE:PostDrawTranslucentRenderables(bDepth, bSkybox, isDraw3DSkybox)
	if(!bSkybox and !isDraw3DSkybox)then
		--render.SetMaterial(mat)
		--render.DrawSphere( ZonePos, -(mapsize * math.max(( (zb.ROUND_START + 300) - CurTime()) / 300,0.025)), 60, 60, color_white )
	end
	--zonemodel:DrawModel()
end
local dtime = nil
function MODE:RenderScreenspaceEffects()
	if not lply:Alive() then
		dtime = dtime or CurTime()
		local elapsed = CurTime() - dtime
		local alpha = 0
		if elapsed > 6 then
			alpha = math.Clamp((elapsed - 6) / 4, 0, 1)
		end
		if alpha < 1 then
			DrawColorModify({["$pp_colour_colour"] = alpha})
		end
	else
		dtime = nil
	end
    if zb.ROUND_START + 7.5 < CurTime() then return end
	
    local fade = math.Clamp(zb.ROUND_START + 7.5 - CurTime(),0,1)

    surface.SetDrawColor(0,0,0,255 * fade)
    surface.DrawRect(-1,-1,ScrW() + 1,ScrH() + 1)
end
surface.CreateFont("ZB_SFDFontSmall", {
	font = "Ari-W9500", --use sfd font here...
	size = ScreenScale(8),
	extended = true,
	weight = 600,
})
surface.CreateFont("ZB_SFDFontWin", {
	font = "Ari-W9500", --use sfd font here...
	size = ScreenScale(24),
	extended = true,
	weight = 800,
})
surface.CreateFont("ZB_SFDFontMedium", {
	font = "Ari-W9500", --use sfd font here...
	size = ScreenScale(12),
	extended = true,
	weight = 600,
})
local wepbl = {
	["weapon_walkie_talkie"] = true,
	["weapon_hands_sh"] = true,
	["weapon_hg_coolhands"] = true,
	["weapon_hg_snowball"] = true
}
local wonply = nil
local lhealth = IsValid(lply) and lply:Health()/100 or nil
local gradup    = Material("vgui/gradient-u")
local graddown  = Material("vgui/gradient-d")
local gradleft  = Material("vgui/gradient-l")
local gradright = Material("vgui/gradient-r")
function MODE:HUDPaint()
	if roundend then
		local txt = string.upper((wonply and wonply:GetPlayerName() or "Nobody").."\nwins!")
		draw.DrawText(txt,"ZB_SFDFontWin",ScrW() / 1.99,ScrH()/7.8,Color(20,20,20),TEXT_ALIGN_CENTER,TEXT_ALIGN_TOP)
		draw.DrawText(txt,"ZB_SFDFontWin",ScrW() / 2,ScrH()/8,(CurTime() % 0.6) < (0.6 / 2) and Color(255,255,255) or Color(242,226,25),TEXT_ALIGN_CENTER,TEXT_ALIGN_TOP)
	end
	if zb.ROUND_START + 5 > CurTime() then
		draw.SimpleText( string.FormattedTime(zb.ROUND_START + 5 - CurTime(), "%02i:%02i:%02i"	), "ZB_HomicideMedium", sw * 0.5, sh * 0.75, Color(255,55,55), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	else
		local ply = LocalPlayer()
		if ply:Alive() and ply.organism.superfighter then
			local shp = ply:Health()/100
			local cur = ply.organism.stamina[1]
    		local max = ply.organism.stamina["range"] * 180
			local meh = cur/(max/100)
			local stam = math.Clamp(meh,0,1)
			surface.SetDrawColor(0,0,0,185)
			surface.DrawRect(ScrW() / 390, ScrH()/100, ScrW()/6, ScrH()/6)
			surface.SetDrawColor(0,0,0,185)
			surface.DrawRect(ScrW() / 45, ScrH()/19, ScrW()/8, ScrH()/40)
			if lhealth ~= shp then
				surface.SetDrawColor(255,255,255) --REALISTIC IMPACT FREMESSS SIGMA
				lhealth = shp
			else
				surface.SetDrawColor(255 * (1 - shp),255 * shp,0,255)
			end
			surface.DrawRect(ScrW() / 45, ScrH()/20, ScrW()/8*shp, ScrH()/36)
			surface.SetDrawColor(150,150,150,85)
			surface.DrawRect(ScrW() / 45, ScrH()/20, ScrW()/8*shp, ScrH()/60)
			surface.SetDrawColor(255,255,255,85)
			surface.DrawOutlinedRect(ScrW() / 46, ScrH()/20.5, ScrW()/7.9, ScrH()/32,2)
			surface.SetDrawColor(0,0,0,185)
			surface.DrawRect(ScrW() / 45, ScrH()/9.95, ScrW()/8, ScrH()/40)
			surface.SetDrawColor(255,255,255)
			surface.DrawRect(ScrW() / 45, ScrH()/10, ScrW()/8*stam, ScrH()/35)
			surface.SetDrawColor(255,255,255,85)
			surface.DrawOutlinedRect(ScrW() / 46, ScrH()/10.235, ScrW()/7.9, ScrH()/32,2)
			surface.SetFont("ZB_SFDFontSmall")
			surface.SetTextPos(ScrW()/17.5,ScrH()/88)
			surface.SetTextColor(0,0,0)
			surface.DrawText(ply:Nick())
			surface.SetFont("ZB_SFDFontSmall")
			surface.SetTextPos(ScrW()/18,ScrH()/100)
			surface.SetTextColor(255,255,255)
			surface.DrawText(ply:Nick())
			if IsValid(lply:GetActiveWeapon()) and not wepbl[lply:GetActiveWeapon():GetClass()] and language.GetPhrase(lply:GetActiveWeapon():GetPrintName()) then
				surface.SetDrawColor(125,28,2)
				surface.DrawRect(ScrW() / 180, ScrH()/6.7, ScrW()/6.25, ScrH()/45)
				surface.SetFont("ZB_SFDFontSmall")
				surface.SetTextPos(ScrW()/120,ScrH()/6.665)
				surface.SetTextColor(0,0,0)
				surface.DrawText(language.GetPhrase(lply:GetActiveWeapon():GetPrintName()))
				surface.SetFont("ZB_SFDFontSmall")
				surface.SetTextPos(ScrW()/170,ScrH()/6.68)
				surface.SetTextColor(255,255,255)
				surface.DrawText(language.GetPhrase(lply:GetActiveWeapon():GetPrintName()))
			end
		end


		if dtime then
			local elapsed = CurTime() - dtime
			if elapsed <= 6 and (CurTime() % 0.8) < (0.8 / 2) then
				draw.SimpleText("YOU ARE DEAD","ZB_SFDFontSmall",ScrW() / 1.9975,ScrH() - 99.25,Color(20,20,20),TEXT_ALIGN_CENTER,TEXT_ALIGN_BOTTOM)
				draw.SimpleText("YOU ARE DEAD","ZB_SFDFontSmall",ScrW() / 2,ScrH() - 100,Color(216,96,113),TEXT_ALIGN_CENTER,TEXT_ALIGN_BOTTOM)
			end
		end
		if IsValid(dmmusic) then
			if dmmusic:GetTime() >= (dmmusic:GetLength() - 1) then
				restartMusic()

				return
			end

			if dmmusic:GetState() != GMOD_CHANNEL_PLAYING then
				dmmusic:Play()
				
				return
			end

			local vol = math.Clamp((CurTime() - (zb.ROUND_START + 7)),0.1, ply:Alive() and ply.organism.otrub and 0.1 or 1 + math.min((ply.organism.adrenaline or 0) * 25,2))
			if roundend then
				vol = math.Clamp((roundend - CurTime() + 1) / 2,0.1, ply:Alive() and ply.organism.otrub and 0.1 or 1 + math.min((ply.organism.adrenaline or 0) * 25,2))
			end
			local musicVolume = GetConVar("snd_musicvolume"):GetFloat()
			dmmusic:SetVolume(vol*musicVolume)
		end
	end
	
	for i, ply in player.Iterator() do
		if ply == LocalPlayer() or not ply:Alive() then continue end
		local tr = hg.eyeTrace(ply)
		local dist = ply:GetPos():Distance(LocalPlayer():GetPos())
		local pos = tr.StartPos + vector_up * 15
		local posscr = pos:ToScreen()
		dist = math.Clamp(dist / 128, 1, 16)
		local width = ScrW() / 8 / dist
		local height = ScrH() / 64 / dist
		local health = ply:Health() / 100
		surface.SetDrawColor(122,122,122,255)
		surface.DrawRect(posscr.x - width / 2, posscr.y - height, width, height)
		surface.SetDrawColor(255 * (1 - health),255 * health,0,255)
		surface.DrawRect(posscr.x - width / 2, posscr.y - height, width * health, height)
		
		surface.SetTextColor(0,0,0)
		surface.SetFont("ZB_SFDFontMedium")
		local txt = ply:Name()
		local w, h = surface.GetTextSize(txt)
		local x,y = posscr.x - w / 2, posscr.y - h * 1 - height
		surface.SetTextPos(x, y)
		surface.DrawText(txt)
		surface.SetTextColor(255,255,255)
		surface.SetFont("ZB_SFDFontMedium")
		local txt = ply:Name()
		local w, h = surface.GetTextSize(txt)
		surface.SetTextPos(posscr.x - w / 1.85, y)
		surface.DrawText(txt)
		--draw.DrawText(txt, "ScoreboardDefault", posscr.x, posscr.y - h * 1 - height, color_white, TEXT_ALIGN_CENTER )
	end

	 
	if not lply:Alive() then return end
    if zb.ROUND_START + 8.5 < CurTime() then return end
	zb.RemoveFade()
    local fade = math.Clamp(zb.ROUND_START + 8 - CurTime(),0,1)
    
    draw.SimpleText("Superfighters 3D", "ZB_HomicideMediumLarge", sw * 0.5, sh * 0.1, Color(0,162,255, 255 * fade), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    local Rolename = fighter.name
	local ColorRole = fighter.color1
    ColorRole.a = 255 * fade
    draw.SimpleText("You are a "..Rolename , "ZB_HomicideMediumLarge", sw * 0.5, sh * 0.5, ColorRole, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    local Objective = fighter.objective
    local ColorObj = fighter.color1
    ColorObj.a = 255 * fade
    draw.SimpleText( Objective, "ZB_HomicideMedium", sw * 0.5, sh * 0.9, ColorObj, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

local CreateEndMenu = nil


net.Receive("supfight_end",function()
	local ent = net.ReadEntity()
	wonply = nil
	if IsValid(ent) then
		ent.won = true
		wonply = ent
	end
	
	roundend = CurTime()

	hook.Remove("Think", "ZoneSoundThink")
	
	if(MODE.SoundStation and MODE.SoundStation:IsValid())then
		MODE.SoundStation:Stop()
		
		MODE.SoundStation = nil
	end
	surface.PlaySound("ambient/alarms/warningbell1.wav")
    --CreateEndMenu()
end)

local colGray = Color(85,85,85,255)
local colRed = Color(217,201,99)
local colRedUp = Color(207,181,59)

local colBlue = Color(10,10,160)
local colBlueUp = Color(40,40,160)
local col = Color(255,255,255,255)

local colSpect1 = Color(75,75,75,255)
local colSpect2 = Color(255,255,255)

local colorBG = Color(55,55,55,255)
local colorBGBlacky = Color(40,40,40,255)

local blurMat = Material("pp/blurscreen")
local Dynamic = 0

BlurBackground = BlurBackground or hg.DrawBlur

if IsValid(hmcdEndMenu) then
    hmcdEndMenu:Remove()
    hmcdEndMenu = nil
end

CreateEndMenu = function()
	if IsValid(hmcdEndMenu) then
		hmcdEndMenu:Remove()
		hmcdEndMenu = nil
	end
	Dynamic = 0
	hmcdEndMenu = vgui.Create("ZFrame")

    surface.PlaySound("ambient/alarms/warningbell1.wav")

	local sizeX,sizeY = ScrW() / 2.5 ,ScrH() / 1.2
	local posX,posY = ScrW() / 1.3 - sizeX / 2,ScrH() / 2 - sizeY / 2

	hmcdEndMenu:SetPos(posX,posY)
	hmcdEndMenu:SetSize(sizeX,sizeY)
	--hmcdEndMenu:SetBackgroundColor(colGray)
	hmcdEndMenu:MakePopup()
	hmcdEndMenu:SetKeyboardInputEnabled(false)
	hmcdEndMenu:ShowCloseButton(false)

	local closebutton = vgui.Create("DButton",hmcdEndMenu)
	closebutton:SetPos(5,5)
	closebutton:SetSize(ScrW() / 20,ScrH() / 30)
	closebutton:SetText("")
	
	closebutton.DoClick = function()
		if IsValid(hmcdEndMenu) then
			hmcdEndMenu:Close()
			hmcdEndMenu = nil
		end
	end

	closebutton.Paint = function(self,w,h)
		surface.SetDrawColor( 122, 122, 122, 255)
        surface.DrawOutlinedRect( 0, 0, w, h, 2.5 )
		surface.SetFont( "ZB_InterfaceMedium" )
		surface.SetTextColor(col.r,col.g,col.b,col.a)
		local lengthX, lengthY = surface.GetTextSize("Close")
		surface.SetTextPos( lengthX - lengthX/1.1, 4)
		surface.DrawText("Close")
	end

    hmcdEndMenu.Paint = function(self,w,h)
		BlurBackground(self)
		local txt = (wonply and wonply:GetPlayerName() or "Nobody").." won!"
		surface.SetFont( "ZB_InterfaceMediumLarge" )
		surface.SetTextColor(col.r,col.g,col.b,col.a)
		local lengthX, lengthY = surface.GetTextSize(txt)
		surface.SetTextPos(w / 2 - lengthX/2,20)
		surface.DrawText(txt)

		surface.SetDrawColor( 255, 0, 0, 128)
        surface.DrawOutlinedRect( 0, 0, w, h, 2.5 )
	end
	
	local DScrollPanel = vgui.Create("DScrollPanel", hmcdEndMenu)
	DScrollPanel:SetPos(10, 80)
	DScrollPanel:SetSize(sizeX - 20, sizeY - 90)
	function DScrollPanel:Paint( w, h )
		BlurBackground(self)

		surface.SetDrawColor( 255, 0, 0, 128)
        surface.DrawOutlinedRect( 0, 0, w, h, 2.5 )
	end

	for i,ply in player.Iterator() do
		if ply:Team() == TEAM_SPECTATOR then continue end
		local but = vgui.Create("DButton",DScrollPanel)
		but:SetSize(100,50)
		but:Dock(TOP)
		but:DockMargin( 8, 6, 8, -1 )
		but:SetText("")
		but.Paint = function(self,w,h)
			local col1 = (ply.won and colRed) or (ply:Alive() and colBlue) or colGray
            local col2 = (ply.won and colRedUp) or (ply:Alive() and colBlueUp) or colSpect1
			
			surface.SetDrawColor(col1.r,col1.g,col1.b,col1.a)
			surface.DrawRect(0,0,w,h)
			surface.SetDrawColor(col2.r,col2.g,col2.b,col2.a)
			surface.DrawRect(0,h/2,w,h/2)

            local col = ply:GetPlayerColor():ToColor()
			surface.SetFont( "ZB_InterfaceMediumLarge" )
			local lengthX, lengthY = surface.GetTextSize( ply:GetPlayerName() or "He quited..." )
			
			surface.SetTextColor(0,0,0,255)
			surface.SetTextPos(w / 2 + 1,h/2 - lengthY/2 + 1)
			surface.DrawText(ply:GetPlayerName() or "He quited...")

			surface.SetTextColor(col.r,col.g,col.b,col.a)
			surface.SetTextPos(w / 2,h/2 - lengthY/2)
			surface.DrawText(ply:GetPlayerName() or "He quited...")

            
			local col = colSpect2
			surface.SetFont( "ZB_InterfaceMediumLarge" )
			surface.SetTextColor(col.r,col.g,col.b,col.a)
			local lengthX, lengthY = surface.GetTextSize( ply:GetPlayerName() or "He quited..." )
			surface.SetTextPos(15,h/2 - lengthY/2)
			surface.DrawText((ply:Name() .. (not ply:Alive() and " - died" or "")) or "He quited...")

			surface.SetFont( "ZB_InterfaceMediumLarge" )
			surface.SetTextColor(col.r,col.g,col.b,col.a)
			local lengthX, lengthY = surface.GetTextSize( ply:Frags() or "He quited..." )
			surface.SetTextPos(w - lengthX -15,h/2 - lengthY/2)
			surface.DrawText(ply:Frags() or "He quited...")
		end

		function but:DoClick()
			if ply:IsBot() then chat.AddText(Color(255,0,0), "no, you can't") return end
			gui.OpenURL("https://steamcommunity.com/profiles/"..ply:SteamID64())
		end

		DScrollPanel:AddItem(but)
	end

	return true
end

function MODE:RoundStart()
    for i,ply in player.Iterator() do
		ply.won = nil
    end

    if IsValid(hmcdEndMenu) then
        hmcdEndMenu:Remove()
        hmcdEndMenu = nil
    end
end
