repeat task.wait() until game:IsLoaded()
if _G.FTAPAntiLagRunning then return end _G.FTAPAntiLagRunning=true
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local TweenService=game:GetService("TweenService")
local ReplicatedFirst=game:GetService("ReplicatedFirst")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local Look=ReplicatedStorage.CharacterEvents.Look
local CreateGrabLine=ReplicatedStorage.GrabEvents.CreateGrabLine
local DestroyGrabLine=ReplicatedStorage.GrabEvents.DestroyGrabLine
local ExtendGrabLine=ReplicatedStorage.GrabEvents.ExtendGrabLine
local CurrentCamera=workspace.CurrentCamera
local LocalPlayer=Players.LocalPlayer
local PlayerScripts=LocalPlayer:WaitForChild("PlayerScripts")
local CharacterAndBeamMove=PlayerScripts:WaitForChild("CharacterAndBeamMove")
local Character=LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Torso,HumanoidRootPart,Humanoid=Character:WaitForChild("Torso"),Character:WaitForChild("HumanoidRootPart"),Character:WaitForChild("Humanoid")
local Neck,RightShoulder,RootJoint,Animator=Torso:WaitForChild("Neck"),Torso:WaitForChild("Right Shoulder"),HumanoidRootPart:WaitForChild("RootJoint"),Humanoid:WaitForChild("Animator")
local GrabAnimation=CharacterAndBeamMove:WaitForChild("GrabAnimation")
local LoadedGrabAnimation=Animator:LoadAnimation(GrabAnimation)
local NeckC0=Neck.C0
local NeckY=Neck.C0.Y
local RootC0=RootJoint.C0
local RootX=RootJoint.C0.X
local RootY=RootJoint.C0.Y
local RootZ=RootJoint.C0.Z
local ShoulderC0=RightShoulder.C0
local ShoulderX=RightShoulder.C0.X
local ShoulderY=RightShoulder.C0.Y
local ShoulderZ=RightShoulder.C0.Z
local NewCFrame,Angles,Asin=CFrame.new,CFrame.Angles,math.asin
CharacterAndBeamMove.Disabled=true

LocalPlayer.CharacterAdded:Connect(function(NewCharacter)
    Character=NewCharacter
    Torso,HumanoidRootPart,Humanoid=Character:WaitForChild("Torso"),Character:WaitForChild("HumanoidRootPart"),Character:WaitForChild("Humanoid")
    Neck,RootJoint,RightShoulder,Animator=Torso:WaitForChild("Neck"),HumanoidRootPart:WaitForChild("RootJoint"),Torso:WaitForChild("Right Shoulder"),Humanoid:WaitForChild("Animator")
    NeckC0,NeckY=Neck.C0,Neck.C0.Y
    LoadedGrabAnimation=Animator:LoadAnimation(GrabAnimation)
end)
LocalPlayer.CharacterRemoving:Connect(function()
    Character,Torso,HumanoidRootPart,Neck,Humanoid,RootJoint,RightShoulder,Animator,LoadedGrabAnimation=nil,nil,nil,nil,nil,nil,nil,nil,nil
    if workspace:FindFirstChild("GrabParts") then workspace.GrabParts:Destroy() end
end)

Look.OnClientEvent:Connect(function(Player,NeckC0Target,RootC0Target,ShoulderC0Target,Speed)
    local Torso,HumanoidRootPart=Player.Character:FindFirstChild("Torso"),Player.Character:FindFirstChild("HumanoidRootPart")
    if not Torso or not HumanoidRootPart then return end
    local Neck,RightShoulder,RootJoint=Torso:FindFirstChild("Neck"),Torso:FindFirstChild("Right Shoulder"),HumanoidRootPart:FindFirstChild("RootJoint")
    if Neck and RightShoulder and RootJoint then
        if Speed=="lowest" then
            TweenService:Create(Neck,TweenInfo.new(1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=NeckC0Target}):Play()
            TweenService:Create(RootJoint,TweenInfo.new(1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=RootC0Target}):Play()
            if ShoulderC0Target~=nil then TweenService:Create(RightShoulder,TweenInfo.new(1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=ShoulderC0Target}):Play() end
        elseif Speed=="low" then
            TweenService:Create(Neck,TweenInfo.new(0.5,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=NeckC0Target}):Play()
            TweenService:Create(RootJoint,TweenInfo.new(0.5,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=RootC0Target}):Play()
            if ShoulderC0Target~=nil then TweenService:Create(RightShoulder,TweenInfo.new(0.5,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=ShoulderC0Target}):Play() end
        elseif Speed=="medium" then
            TweenService:Create(Neck,TweenInfo.new(0.25,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=NeckC0Target}):Play()
            TweenService:Create(RootJoint,TweenInfo.new(0.25,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=RootC0Target}):Play()
            if ShoulderC0Target~=nil then TweenService:Create(RightShoulder,TweenInfo.new(0.25,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=ShoulderC0Target}):Play() end
        elseif Speed=="high" then
            TweenService:Create(Neck,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=NeckC0Target}):Play()
            TweenService:Create(RootJoint,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=RootC0Target}):Play()
            if ShoulderC0Target~=nil then TweenService:Create(RightShoulder,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{C0=ShoulderC0Target}):Play() end
        end
    end
end)

local LowQualityMode=false
CharacterAndBeamMove:WaitForChild("LowQualityMode").Event:Connect(function() LowQualityMode=true end)

CreateGrabLine.OnClientEvent:Connect(function(Player,Part,Attach)
    local IsBasePart,IsCFrame=Part and typeof(Part)=="Instance" and Part:IsA("BasePart"),Attach and typeof(Attach)=="CFrame"
    if Player~=Players.LocalPlayer and Player.Character and IsBasePart and Part.CanQuery and IsCFrame and (Vector3.zero-Attach.Position).Magnitude<10000 then
        if Player.Character:FindFirstChild("GrabParts") then Player.Character.GrabParts:Destroy() end
        local Head,Torso,RightArm,BeamColor,FartherReach=Player.Character:FindFirstChild("Head"),Player.Character:FindFirstChild("Torso"),Player.Character:FindFirstChild("Right Arm"),Player:FindFirstChild("BeamColor"),Player:FindFirstChild("FartherReach")
        if not Head or not Torso or not RightArm or not BeamColor then return end
        local BodyFrontAttachment,RightGripAttachment,ColorSequenceHolder,BallColorHolder=Torso:FindFirstChild("BodyFrontAttachment"),RightArm:FindFirstChild("RightGripAttachment"),BeamColor:FindFirstChild("ColorSequenceHolder"),BeamColor:FindFirstChild("BallColorHolder")
        if not BodyFrontAttachment or not RightGripAttachment or not ColorSequenceHolder or not BallColorHolder then return end
        local GrabPartsClone,Position=ReplicatedFirst.GrabParts:Clone(),(Part.CFrame*Attach).Position

        if LowQualityMode then
            GrabPartsClone.GrabPart.LowQualityGrabPartBall.Transparency=0
            GrabPartsClone.GrabPart.Transparency=1
            GrabPartsClone.BeamPart.GrabBeam.Segments=20
        end

        if FartherReach and FartherReach.Value then
            GrabPartsClone.BeamPart.GrabBeam.Texture="rbxassetid://8933355899"
        end

        GrabPartsClone.GrabPart.Color=BallColorHolder.Value
        GrabPartsClone.GrabPart.LowQualityGrabPartBall.Color=BallColorHolder.Value
        GrabPartsClone.BeamPart.GrabBeam.Color=ColorSequenceHolder.Color

        GrabPartsClone.DragPart.AlignOrientation:Destroy()
        GrabPartsClone.DragPart.AlignPosition:Destroy()

        GrabPartsClone.DragPart.WeldConstraint.Part0=GrabPartsClone.DragPart
        GrabPartsClone.DragPart.WeldConstraint.Part1=Head
        GrabPartsClone.DragPart.Position=Head.CFrame.LookVector*10+Head.Position
        GrabPartsClone.BeamPart.GrabBeam.Attachment0=RightGripAttachment
        GrabPartsClone.BeamPart.Position=Position
        GrabPartsClone.GrabPart.WeldConstraint.Part1=Part
        GrabPartsClone.GrabPart.Position=Position
        GrabPartsClone.Parent=Player.Character

        GrabPartsClone.GrabPart.AttachSound:Play()
        GrabPartsClone.GrabPart.BeamSound:Play()

        local RenderSteppedConnection=RunService.RenderStepped:Connect(function() if not GrabPartsClone or not GrabPartsClone:FindFirstChild("GrabPart") or not GrabPartsClone:FindFirstChild("BeamPart") or not GrabPartsClone:FindFirstChild("DragPart") then return end 
            GrabPartsClone.BeamPart.CFrame=CFrame.lookAt(GrabPartsClone.GrabPart.Position,GrabPartsClone.DragPart.Position,(Vector3.new(0,0,1)))
            GrabPartsClone.DragPart.DragAttach.WorldOrientation=BodyFrontAttachment.WorldOrientation
            local CurveSize=(GrabPartsClone.GrabPart.Position-GrabPartsClone.DragPart.Position).Magnitude*1.5
            GrabPartsClone.BeamPart.GrabBeam.CurveSize1=CurveSize
            GrabPartsClone.GrabPart.BeamSound.PlaybackSpeed=CurveSize/2+2.5
        end)

        GrabPartsClone.AncestryChanged:Connect(function()
            if not GrabPartsClone:IsDescendantOf(workspace) then RenderSteppedConnection:Disconnect() end
        end)
    end
end)

ExtendGrabLine.OnClientEvent:Connect(function(Player,Distance)
    if Player~=Players.LocalPlayer and Player.Character then
        local GrabParts,Head=Player.Character:FindFirstChild("GrabParts"),Player.Character:FindFirstChild("Head")
        if GrabParts and GrabParts:FindFirstChild("DragPart") and Head then GrabParts.DragPart.Position=Head.CFrame.LookVector*Distance+Head.Position end
    end
end)

DestroyGrabLine.OnClientEvent:Connect(function(Player)
    if Player~=Players.LocalPlayer and Player.Character then
        local GrabParts=Player.Character:FindFirstChild("GrabParts")
        if GrabParts then GrabParts:Destroy() end
    end
end)

local Controls=require(PlayerScripts:WaitForChild("PlayerModule")):GetControls()
local function GetInputDirection()
    local MoveVector,DirectionX,DirectionZ=Controls:GetMoveVector(),0,0
    if MoveVector.X~=0 or MoveVector.Z~=0 then
        local Angle=math.atan2(MoveVector.Z,MoveVector.X)
        DirectionX,DirectionZ=math.sin(Angle),math.cos(Angle)
        if (math.abs(DirectionX))<0.001 then DirectionX=0 end
        if (math.abs(DirectionZ))<0.001 then DirectionZ=0 end
    end
    return DirectionZ,DirectionX
end

local IsGrabbing=false
CharacterAndBeamMove:WaitForChild("GrabNotifyEvent").Event:Connect(function(Grabbing) IsGrabbing=Grabbing
    if Animator and LoadedGrabAnimation and Grabbing then
        while task.wait() and Grabbing do
            if Humanoid and not Humanoid.SeatPart and not Humanoid.Sit and workspace:FindFirstChild("GrabParts") then
                if not LoadedGrabAnimation.IsPlaying then LoadedGrabAnimation:Play() end
            elseif LoadedGrabAnimation then
                LoadedGrabAnimation:Stop()
            end
        end
        LoadedGrabAnimation:Stop()
    end
end)

RunService.RenderStepped:Connect(function()
    if HumanoidRootPart and Neck then
        local LookVector=(HumanoidRootPart.CFrame:toObjectSpace(CurrentCamera.CFrame)).lookVector
        Neck.C0=(NewCFrame(0,Neck.C0.Y,0))*Angles(4.71238898038469,0,3.141592653589793)*Angles(-Asin(LookVector.y),0,0)
    end
end)

local Ticker,TurnAngle=1,0
task.spawn(function()
    local LookVector,CameraLookVector,NeckTarget,RootTarget,ShoulderTarget,InputX,InputZ
    while task.wait(0.05) do
        if Neck and RootJoint then
            if not Humanoid.SeatPart then
                InputX,InputZ=GetInputDirection()
                if InputX~=0 then
                    if not (InputZ<0.25) then
                        if InputZ>-0.25 and InputZ<0 then InputZ=0.25 end
                    elseif InputZ>=0 then
                        InputZ=-0.25
                    elseif InputZ>-0.25 and InputZ<0 then
                        InputZ=0.25
                    end
                end
                if InputX~=0 or InputZ~=0 then
                    TurnAngle=(math.deg((math.atan2(-InputZ,-InputX)))-90)*-1
                    if 90<(math.abs(TurnAngle)) then TurnAngle=TurnAngle-180 end
                elseif TurnAngle<0 then
                    TurnAngle=TurnAngle+10
                    if TurnAngle>0 then TurnAngle=0 end
                elseif TurnAngle>0 then
                    TurnAngle=TurnAngle-10
                    if TurnAngle<0 then TurnAngle=0 end
                end

                RootTarget=(CFrame.new(RootX,RootY,RootZ))*CFrame.Angles(4.71238898038469,0,3.141592653589793)*CFrame.Angles(0,0,(math.rad(TurnAngle)))
                CameraLookVector=HumanoidRootPart.CFrame:toObjectSpace(CurrentCamera.CFrame).lookVector
                NeckTarget=(CFrame.new(0,NeckY,0))*CFrame.Angles(4.71238898038469,0,3.141592653589793)*CFrame.Angles(-math.asin(CameraLookVector.y),0,0)*CFrame.Angles(0,(math.rad(TurnAngle))*CameraLookVector.y*0.8,0)*CFrame.Angles(0,0,-math.rad(TurnAngle)*(1-math.abs(0-CameraLookVector.Y)))
                Neck.C0=NeckTarget
                ShoulderTarget=ShoulderC0

                if IsGrabbing then
                    ShoulderTarget=(CFrame.new(ShoulderX,ShoulderY,ShoulderZ))*CFrame.Angles(0,1.5707963267948966,1.5707963267948966)*CFrame.Angles(0,0,(math.asin(CameraLookVector.y)))*CFrame.Angles(-math.rad(TurnAngle)*(1-math.abs(0-CameraLookVector.Y)),0,0)
                end
            else
                InputZ=math.atan2(CurrentCamera.CFrame.LookVector.X,CurrentCamera.CFrame.LookVector.Z)
                InputX=math.atan2(HumanoidRootPart.CFrame.LookVector.Z,HumanoidRootPart.CFrame.LookVector.X)
                RootTarget=(CFrame.new(RootX,RootY,RootZ))*CFrame.Angles(4.71238898038469,0,3.141592653589793)*CFrame.Angles(0,0,InputZ+InputX-1.5707963267948966)
                LookVector=HumanoidRootPart.CFrame:toObjectSpace(CurrentCamera.CFrame).lookVector
                NeckTarget=(CFrame.new(0,NeckY,0))*CFrame.Angles(4.71238898038469,0,3.141592653589793)*CFrame.Angles(-math.asin(LookVector.y),0,0)*CFrame.Angles(0,0*LookVector.y*0.8,0)
                Neck.C0=NeckTarget
                ShoulderTarget=ShoulderC0

                if IsGrabbing then
                    ShoulderTarget=(CFrame.new(ShoulderX,ShoulderY,ShoulderZ))*CFrame.Angles(0,1.5707963267948966,1.5707963267948966)*CFrame.Angles(0,0,(math.asin(LookVector.y)))
                end
            end

            if not Humanoid.Sit then
                Ticker=Ticker+1
                if Ticker>20 then Ticker=1 end
                if Ticker==5 or Ticker==15 then
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"high")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"medium")
                elseif Ticker==10 then
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"high")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"medium")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"low")
                elseif Ticker~=20 then
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"high")
                else
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"high")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"medium")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"low")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"lowest")
                end
            elseif Humanoid.SeatPart==nil then
                Look:FireServer(NeckC0,RootC0,ShoulderC0,"high")
                Look:FireServer(NeckC0,RootC0,ShoulderC0,"medium")
                Look:FireServer(NeckC0,RootC0,ShoulderC0,"low")
                Look:FireServer(NeckC0,RootC0,ShoulderC0,"lowest")
            else
                Ticker=Ticker+1
                if Ticker>20 then Ticker=1 end

                if Ticker==5 or Ticker==15 then
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"high")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"medium")
                elseif Ticker==10 then
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"high")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"medium")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"low")
                elseif Ticker~=20 then
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"high")
                else
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"high")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"medium")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"low")
                    Look:FireServer(NeckTarget,RootTarget,ShoulderTarget,"lowest")
                end
            end
        end
    end
end)
