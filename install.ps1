# Installateur client - RLCraft 2.9.3 - Forge 1.12.2-14.23.5.2860
param([string]$GameDir = '', [switch]$NoForge, [switch]$NoProfile)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$packUrl = 'https://www.curseforge.com/api/v1/mods/285109/files/4612979/download'
$forgeId = '1.12.2-forge-14.23.5.2860'
$forgeJar = 'forge-1.12.2-14.23.5.2860-installer.jar'
$mc   = Join-Path $env:APPDATA '.minecraft'
$game = if ($GameDir) { $GameDir } else { Join-Path $env:APPDATA '.minecraft-rlcraft' }
$mods = Join-Path $game 'mods'
$ua   = @{ 'User-Agent' = 'Mozilla/5.0' }

$files = @(
    @('284754','2725062','SpawnerControl-1.6.3b.jar'),
    @('427597','3136255','dynamictreesdefiledlands-1.12.2-1.0.0.jar'),
    @('678889','4370067','Emis_Rlcraft.zip'),
    @('252818','3812473','DynamicTrees-1.12.2-0.9.29.jar'),
    @('315773','3341793','FantasticLib-1.12.2.047.jar'),
    @('238222','3043174','jei_1.12.2-4.16.1.302.jar'),
    @('238911','3711089','grapplemod-1.12.2-v12.3.jar'),
    @('407190','4448655','BetterTabs-1.0.4.jar'),
    @('517821','4325774','AnimEmis_InF_SW_Blue.zip'),
    @('313477','3002646','fxcontrol-1.12-0.1.15.jar'),
    @('310375','2683258','MainMenuScale-1.3.2.jar'),
    @('224770','4486512','lycanitesmobs-1.12.2-2.0.8.9.jar'),
    @('280510','4427962','AttributeFix-Forge-1.12.2-1.0.12.jar'),
    @('237414','2505261','RealBench-1.12.2-1.3.3.jar'),
    @('246996','3440963','base-1.12.2-3.14.0.jar'),
    @('253211','3308160','MTLib-3.0.7.jar'),
    @('279900','4469269','Trinkets and Baubles-32.4.jar'),
    @('238891','3098835','DynamicSurroundings-1.12.2-3.6.2.1.jar'),
    @('257814','3626833','CreativeCore_v1.10.70_mc1.12.2.jar'),
    @('245755','2859589','Waystones_1.12.2-4.1.0.jar'),
    @('489807','3334528','Lum.1.12.2.zip'),
    @('361579','3542217','spark-forge.jar'),
    @('253689','3648545','WolfArmorAndStorage-3.8.1+1.12.2.alpha.1-SNAPSHOT-signed.jar'),
    @('256141','3107974','rustic-1.1.7.jar'),
    @('252188','2801268','GooglyEyes-1.12.2-7.1.1.jar'),
    @('248453','2785465','Forgelin-1.8.4.jar'),
    @('350337','2834985','FriendlyEndermite_v1.0.1_mc1.12.2.jar'),
    @('291874','2799213','SereneSeasons-1.12.2-1.2.18-universal.jar'),
    @('60028','2659258','Aquaculture-1.12.2-1.6.8.jar'),
    @('310383','2660325','armorunder-mc1.12.2-1.0.0.jar'),
    @('345460','3932025','ISeeDragons-1.2.1.jar'),
    @('274259','4507139','carryon-1.12.2-1.12.7.23.jar'),
    @('624967','4486119','RenderLib-1.12.2-1.2.8.jar'),
    @('255389','3507523','EnhancedVisuals_v1.4.4_mc1.12.2.jar'),
    @('423758','4448659','BQTweaker-1.3.5.jar'),
    @('235729','3152820','RealisticTorches-1.12.2-2.1.2.jar'),
    @('264231','2693547','iceandfire-1.7.1-1.12.2.jar'),
    @('676133','3987130','PortalDupeBegone-1.0.0.jar'),
    @('60089','3359843','MouseTweaks-2.10.1-mc1.12.2.jar'),
    @('307152','3177947','champions-1.12.2-1.0.11.10.jar'),
    @('303657','2704824','Kiwi-1.12.2-0.5.3.32.jar'),
    @('311327','2660247','carrotslib-mc1.12.2-1.0.0b1.jar'),
    @('543277','4442322','BedBreakBegone-1.0.2.jar'),
    @('258587','3487676','ItemPhysic_Full_1.4.37_mc1.12.2.jar'),
    @('238856','2950248','BetterQuesting-3.5.329.jar'),
    @('278141','4467344','SpartanWeaponry-1.12.2-1.5.3.jar'),
    @('227877','2817288','BattleTowers-1.12.2.jar'),
    @('446253','3554486','betterbiomeblend-1.12.2-1.1.7-forge.jar'),
    @('243298','3116493','llibrary-1.7.20-1.12.2.jar'),
    @('260262','3459767','ToolBelt-1.12.2-1.9.14.jar'),
    @('223150','4356582','RecurrentComplex-1.4.8.4.jar'),
    @('223094','2923460','InventoryTweaks-1.64+dev.151.jar'),
    @('290541','2815688','CompatSkills-1.12.2-1.17.0.jar'),
    @('248027','2816920','ScalingHealth-1.12.2-1.3.42+147.jar'),
    @('255257','3507866','LootTweaker-0.3.1+MC1.12.2.jar'),
    @('226447','2477566','ResourceLoader-MC1.12.1-1.5.3.jar'),
    @('264756','2732994','QualityTools-1.0.7_for_1.12.2.jar'),
    @('224535','2443253','IvToolkit-1.3.3-1.12.jar'),
    @('289043','2983385','notreepunching-2.0.21.jar'),
    @('639575','3858923','AnimEmis_Forgottenitems.zip'),
    @('257820','3561087','switchbow-1.6.8.jar'),
    @('262886','3459390','tschipplib-1.12.2-1.1.7.jar'),
    @('236484','3850023','ChunkAnimator-1.12.2-1.2.1.jar'),
    @('326400','2911713','LycanitesMobs32X.zip'),
    @('226406','2857869','CustomMainMenu-MC1.12.2-2.0.9.1.jar'),
    @('307605','2733042','playerbosses-1.12.2-1.1.0.jar'),
    @('251136','2763516','Level Up! 2-1.1.23-1.12.jar'),
    @('407056','3093214','DynamicTreesTraverse-1.12.2-2.1.jar'),
    @('243121','2924091','Quark-r1.6-179.jar'),
    @('709188','4102778','framevoidpatch-1.0.0.jar'),
    @('563768','3591538','spartandefiled-1.0.jar'),
    @('813247','4375806','RLTooltips.zip'),
    @('251670','2573301','roughTweaks0.2.4-1.12.2.jar'),
    @('252910','3041340','librarianlib-1.12.2-4.22.jar'),
    @('222789','3025806','SoundFilters-0.12.1_for_1.12.jar'),
    @('676392','4434589','spartanfire_rlcraft-1.1.0.jar'),
    @('360779','3613814','SimpleDifficulty-1.12.2-0.3.9.jar'),
    @('684624','4203074','WearableBackpacks-RLCraft-1.12.2-3.2.6.jar'),
    @('238857','2863771','StandardExpansion-3.4.173.jar'),
    @('227083','2518667','Baubles-1.12-1.5.2.jar'),
    @('278494','3973967','foamfix-0.10.15-1.12.2.jar'),
    @('309516','3570157','Bountiful-1.12.2-2.2.3.jar'),
    @('228529','3393955','BetterFoliage-MC1.12-2.3.3.jar'),
    @('237065','3331364','ContentTweaker-1.12.2-4.10.0.jar'),
    @('250363','2746011','AutoRegLib-1.3-32.jar'),
    @('229587','2698688','BNBGamingLib-1.12.2-2.17.6.jar'),
    @('408853','4439001','particleculling-1.12.2-v1.4.1.jar'),
    @('734347','4486442','RLTweaker-1.12.2-0.5.12.jar'),
    @('306780','4389339','FishingMadeBetter-1.12.2-2.2.6.jar'),
    @('284007','2843007','Inspirations-1.12.2-0.2.9.jar'),
    @('227875','3431758','InfernalMobs-1.12.2.jar'),
    @('815314','4358088','Wilhelm.zip'),
    @('357178','3437402','_MixinBootstrap-1.1.0.jar'),
    @('262884','4167346','forgottenitems-1.12.2-1.3.1.4.jar'),
    @('227449','2514484','tnt_utilities-mc1.12-1.2.3.jar'),
    @('319264','2698971','LoadingScreens-1.12.2-0.3.1.jar'),
    @('318255','2747710','phosphor-1.12.2-0.2.6+build50-universal.jar'),
    @('348025','4436467','SRParasites-1.12.2v1.9.11.jar'),
    @('373104','3575333','ElenaiDodge-1.12.2-2.1.jar'),
    @('311377','2859893','betternether-0.1.8.6.jar'),
    @('239197','4459202','CraftTweaker2-1.12-4.1.20.687.jar'),
    @('286382','2815686','Reskillable-1.12.2-1.13.0.jar'),
    @('304493','2666560','alcatrazcore-1.0.4.jar'),
    @('627630','4005371','AnimEmis_srparasites.zip'),
    @('405327','3045381','[___MixinCompat-0.8___].jar'),
    @('281125','2722339','classyhats-1.6.0.jar'),
    @('260360','4469260','better_survival-1.5.3.jar'),
    @('351725','3383460','mcw-bridges-1.0.6b-mc1.12.2.jar'),
    @('331746','3568565','callablehorses-1.12.2-1.1.1.jar'),
    @('389665','3247154','BetterMineshaftsForge-1.12.2-2.2.1.jar'),
    @('237903','3330308','RebornCore-1.12.2-3.19.5-universal.jar'),
    @('580690','3650166','BlockOverlayFix-1.12.2-1.0.0.jar'),
    @('225738','2503041','MmmMmmMmmMmm-1.12-1.14.jar'),
    @('522574','4501444','ShieldBreak-1.1.3.jar'),
    @('367831','3543884','AIReducer-1.12.2-0.3.0.jar'),
    @('376145','2931151','Leviosa.zip'),
    @('271605','3176964','corpsecomplex-1.12.2-1.0.12.0.jar'),
    @('227887','2790649','MultiMine-1.12.2.jar'),
    @('409087','4433037','EntityCulling-1.12.2-6.3.1.jar'),
    @('308663','4406440','SnowRealMagic-1.12.2-0.7.1.jar'),
    @('237989','2782568','RTG-1.12.2-6.1.0.0-snapshot.1.jar'),
    @('494559','4442257','CollisionDamage-1.2.2.jar'),
    @('307806','2820815','OreLib-1.12.2-3.6.0.1.jar'),
    @('231347','3573346','MoBends_1.12.2-1.2.1-19.12.21.jar'),
    @('373157','4414973','RoguelikeDungeonsFnarEdition-1.12.2-2.4.4.jar'),
    @('318872','3146596','Charm-1.12.2-1.4.1.jar'),
    @('245769','3519704','disenchanter[1.12]1.8.jar'),
    @('232791','3330021','itlt-1.12.x-1.0.4.jar'),
    @('244849','3554966','AdHooks-1.12.2-3.3.1.0-build.0626.jar'),
    @('313536','3568240','Bountiful Baubles-1.12.2-0.1.8.jar'),
    @('271740','2707353','Toast Control-1.12.2-1.8.1.jar'),
    @('269024','2861574','lostcities-1.12-2.0.22.jar'),
    @('285789','2641661','Born In A Barn V1.8-1.12-1.1.jar'),
    @('250290','2916357','Surge-1.12.2-2.0.79.jar'),
    @('320093','3602349','anvilpatch-1.1.1.jar'),
    @('344696','2825356','PotionFingers-r1.0-8.jar'),
    @('74246','4094523','DoomlikeDungeons-1.14.12-MC1.12.2.jar'),
    @('276951','2880613','comforts-1.12.2-1.4.1.3.jar'),
    @('235328','2573308','FoodExpansion1.3.3-1.12.2.jar'),
    @('319746','2701067','craftablechainmail-1.0.jar'),
    @('273771','3517236','astikorcarts-1.12.2-0.1.2.8.jar'),
    @('557117','3566426','SpartanHUDBaubles-1.12.2-1.0.0.jar'),
    @('279311','2549462','trumpetskeleton-1.12-1.0.2.1.jar'),
    @('283644','2694382','Placebo-1.12.2-1.6.0.jar'),
    @('556777','4344825','ReachFix-1.12.2-1.0.8.jar'),
    @('289397','2960301','XPFromHarvest-1.12.2-1.2.0.jar'),
    @('267035','3574478','SoManyEnchantments-0.5.5.jar'),
    @('273502','2835318','defiledlands-1.12.2-1.4.3.jar'),
    @('229060','2801262','iChunUtil-1.12.2-7.2.2.jar'),
    @('375285','4448656','BQ_Multiblock_Structure_Integration-1.0.9.jar'),
    @('819886','4475428','RLArtifacts-1.1.2.jar'),
    @('238372','2595310','Neat 1.4-17.jar'),
    @('679116','4178657','MaterialTweaker-1.1.1.jar'),
    @('242998','2851111','SilentLib-1.12.2-3.0.14+168.jar'),
    @('711730','4611530','RLMixins-1.2.15.jar'),
    @('309318','2820653','DynamicSurroundingsHuds-1.12.2-3.6.0.0.jar'),
    @('638065','3852378','AnimEmis_defiledlands.zip'),
    @('344787','3007206','xptome-1.12.2-v1.1.6.jar'),
    @('303541','2636803','Advanced-Fishing-1.12.2-1.3.3.jar'),
    @('289347','2644656','FamiliarFauna-1.12.2-1.0.11.jar'),
    @('254441','2632107','FancyBlockParticles-1.12.x-2.4.1.jar'),
    @('532127','4358246','LegendaryTooltips-1.12.2-1.1.9.jar'),
    @('257356','3101719','incontrol-1.12-3.9.18.jar'),
    @('220954','3840577','modtweaker-4.0.20.11.jar'),
    @('227657','2654852','GlobalGameRules-1.12.2-2.2.7.jar'),
    @('227795','2823030','antiqueatlas-1.12.2-4.6.3.jar'),
    @('278717','2848862','sit-1.12.2-v1.3.jar'),
    @('257777','4466956','VariedCommodities_1.12.2-(31Mar23).jar'),
    @('250398','4428378','Controlling-3.0.12.2.jar'),
    @('244844','4402062','ForgeEndertech-1.12.2-4.5.6.1-build.0648.jar'),
    @('74924','2713386','Mantle-1.12-1.3.3.55.jar'),
    @('267769','2613657','Traverse-1.12.2-1.6.0-69.jar'),
    @('276837','4414252','firstaid-1.6.22.jar'),
    @('399377','3113274','YungsLaw-1.12.2-1.0.4.jar'),
    @('250419','2898966','EnchantmentDescriptions-1.12.2-1.1.20.jar'),
    @('245028','2876841','tumbleweed-1.12-0.4.7.jar'),
    @('711714','4373489','RLCombat-1.12.2-2.0.8.jar'),
    @('242872','2905184','PotionCore-1.9_for_1.12.2.jar'),
    @('223797','2479308','HelpFixer-1.12.1-1.5.18.jar'),
    @('252239','3567495','SpartanShields-1.12.2-1.5.5.jar'),
    @('340583','3003242','bettercaves-1.12.2-2.0.4.jar'),
    @('227873','2721268','Ruins-1.12.2.jar'),
    @('248994','2560552','CoralReef-2.5-1.12.2.jar'),
    @('253456','3568569','Locks-1.12.2-3.0.0.jar'),
    @('226321','2537917','Bloodmoon-MC1.12.2-1.5.3.jar'),
    @('317158','3075168','SetBonus-1.12.2.020.jar'),
    @('381953','2951925','pigstep-1.12.jar')
)

function Get-File($url, $dest) {
    for ($try = 1; $try -le 3; $try++) {
        try { $wc = New-Object Net.WebClient; $wc.Headers.Add('User-Agent', 'Mozilla/5.0'); $wc.DownloadFile($url, $dest); return $true }
        catch { Start-Sleep -Seconds (2 * $try) }
    }
    return $false
}

Write-Host ''
Write-Host '=== RLCraft 2.9.3 - installation automatique ===' -ForegroundColor Red
Write-Host "Dossier du jeu : $game"
Write-Host '(tes autres modpacks ne sont pas touches)'
New-Item -ItemType Directory -Force $game, $mods | Out-Null

# 1. Configs, structures, resource packs du pack officiel
Write-Host ''
Write-Host '[1/4] Telechargement du pack officiel (configs)...' -ForegroundColor Cyan
$tmp = Join-Path $env:TEMP ('rlcraft_' + [guid]::NewGuid())
New-Item -ItemType Directory -Force $tmp | Out-Null
if (-not (Get-File $packUrl "$tmp\pack.zip")) { throw 'Impossible de telecharger le pack depuis CurseForge.' }
Add-Type -AssemblyName System.IO.Compression.FileSystem
[IO.Compression.ZipFile]::ExtractToDirectory("$tmp\pack.zip", "$tmp\x")
$ov = Join-Path $tmp 'x\overrides'
$keep = 'options.txt', 'optionsof.txt'
Get-ChildItem $ov -Force | ForEach-Object {
    if (($keep -contains $_.Name) -and (Test-Path (Join-Path $game $_.Name))) { return }
    Copy-Item $_.FullName $game -Recurse -Force
}
Remove-Item $tmp -Recurse -Force

# 2. Mods
Write-Host ''
Write-Host ("[2/4] Telechargement des {0} mods..." -f $files.Count) -ForegroundColor Cyan
$i = 0; $fail = @()
foreach ($f in $files) {
    $i++
    $dir = if ($f[2] -like '*.zip') { Join-Path $game 'resourcepacks' } else { $mods }
    New-Item -ItemType Directory -Force $dir | Out-Null
    $dest = [IO.Path]::Combine($dir, $f[2])
    if ([IO.File]::Exists($dest) -and ((New-Object IO.FileInfo $dest).Length -gt 0)) { Write-Host ("[{0,3}/{1}] {2} (deja la)" -f $i, $files.Count, $f[2]) -ForegroundColor DarkGray; continue }
    Write-Host ("[{0,3}/{1}] {2}" -f $i, $files.Count, $f[2])
    if (-not (Get-File "https://www.curseforge.com/api/v1/mods/$($f[0])/files/$($f[1])/download" $dest)) {
        $fail += $f[2]; if ([IO.File]::Exists($dest)) { [IO.File]::Delete($dest) }
        Write-Host '      ECHEC' -ForegroundColor Red
    }
}

# Adresse du serveur dans la liste Multijoueur
$sd = Join-Path $game 'servers.dat'
if (-not (Test-Path $sd)) { [IO.File]::WriteAllBytes($sd, [Convert]::FromBase64String('CgAACQAHc2VydmVycwoAAAABCAAEbmFtZQATUkxDcmFmdCBlbnRyZSBwb3RlcwgAAmlwAB9kZWRpY2F0aW9uLXJhZGlhdGlvbi50dW4ucGx5LmdnAAA=')) }

# 3. Forge
Write-Host ''
Write-Host '[3/4] Forge 1.12.2...' -ForegroundColor Cyan
if ($NoForge) { Write-Host 'ignore' }
elseif (Test-Path (Join-Path $mc "versions\$forgeId")) { Write-Host 'Forge deja installe.' }
else {
    if (-not (Test-Path (Join-Path $mc 'launcher_profiles.json'))) {
        Write-Host 'Lance une fois le launcher Minecraft officiel (et connecte-toi), puis relance cet installateur.' -ForegroundColor Yellow
    } else {
        $jar = Join-Path $env:TEMP $forgeJar
        if (-not (Get-File "https://maven.minecraftforge.net/net/minecraftforge/forge/1.12.2-14.23.5.2860/$forgeJar" $jar)) { throw 'Impossible de telecharger Forge.' }
        $java = $null
        $cmd = Get-Command java -ErrorAction SilentlyContinue
        if ($cmd) { $java = $cmd.Source } else {
            $j = Get-ChildItem "${env:ProgramFiles(x86)}\Minecraft Launcher\runtime", "$env:LOCALAPPDATA\Packages\Microsoft.4297127D64EC6_8wekyb3d8bbwe\LocalCache\Local\runtime", "$mc\runtime" -Recurse -Filter javaw.exe -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($j) { $java = $j.FullName }
        }
        if ($java) {
            Write-Host '>>> Une fenetre Forge va s''ouvrir : laisse "Install client" coche et clique OK.' -ForegroundColor Yellow
            Start-Process -FilePath $java -ArgumentList "-jar `"$jar`"" -Wait
        } else {
            $copy = Join-Path ([Environment]::GetFolderPath('Desktop')) $forgeJar
            Copy-Item $jar $copy
            Write-Host "Java introuvable : double-clique sur $forgeJar (sur ton Bureau) pour installer Forge." -ForegroundColor Yellow
        }
        Remove-Item $jar -ErrorAction SilentlyContinue
    }
}

# 4. Profil dans le launcher Minecraft (dossier separe + 6 Go de RAM)
Write-Host ''
Write-Host '[4/4] Profil "RLCraft 2.9.3" dans le launcher Minecraft...' -ForegroundColor Cyan
$lp = Join-Path $mc 'launcher_profiles.json'
if ($NoProfile) { Write-Host 'ignore' }
elseif (Test-Path $lp) {
    Copy-Item $lp "$lp.bak-rlcraft" -Force
    $j = Get-Content $lp -Raw -Encoding UTF8 | ConvertFrom-Json
    if (-not $j.profiles) { $j | Add-Member -NotePropertyName profiles -NotePropertyValue ([pscustomobject]@{}) }
    $now = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ss.fffZ')
    $p = [pscustomobject]@{
        name = 'RLCraft 2.9.3'; type = 'custom'; icon = 'Furnace'
        lastVersionId = $forgeId; gameDir = $game
        javaArgs = '-Xmx6G -Xms2G -XX:+UseG1GC -XX:+UnlockExperimentalVMOptions -XX:G1NewSizePercent=20 -XX:G1ReservePercent=20 -XX:MaxGCPauseMillis=50 -XX:G1HeapRegionSize=32M'
        created = $now; lastUsed = $now
    }
    $j.profiles | Add-Member -NotePropertyName 'rlcraft-2-9-3' -NotePropertyValue $p -Force
    [IO.File]::WriteAllText($lp, ($j | ConvertTo-Json -Depth 20), (New-Object Text.UTF8Encoding $false))
    Write-Host 'Profil cree (6 Go de RAM).'
} else { Write-Host 'Launcher Minecraft pas encore lance : profil non cree.' -ForegroundColor Yellow }

Write-Host ''
if ($fail.Count) {
    Write-Host ("{0} mod(s) n'ont pas pu etre telecharges :" -f $fail.Count) -ForegroundColor Red
    $fail | ForEach-Object { Write-Host "  - $_" }
    Write-Host 'Relance simplement l''installateur : il reprend la ou il s''est arrete.'
} else {
    Write-Host 'Tout est installe !' -ForegroundColor Green
    Write-Host 'Ouvre le launcher Minecraft, choisis le profil "RLCraft 2.9.3" et clique sur Jouer.'
    Write-Host 'Le serveur est deja dans la liste Multijoueur.'
}

