; Evos+moves data structure:
; - Evolution methods:
;    * db EVOLVE_LEVEL, level, species
;    * db EVOLVE_ITEM, used item, min level (1), species
;    * db EVOLVE_TRADE, min level (1), species
; - db 0 ; no more evolutions
; - Learnset (in increasing level order):
;    * db level, move
; - db 0 ; no more level-up moves

EvosMovesPointerTable:
	table_width 2
	dw RhydonEvosMoves
	dw KangaskhanEvosMoves
	dw NidoranMEvosMoves
	dw ClefairyEvosMoves
	dw SpearowEvosMoves
	dw VoltorbEvosMoves
	dw NidokingEvosMoves
	dw SlowbroEvosMoves
	dw IvysaurEvosMoves
	dw ExeggutorEvosMoves
	dw LickitungEvosMoves
	dw ExeggcuteEvosMoves
	dw GrimerEvosMoves
	dw GengarEvosMoves
	dw NidoranFEvosMoves
	dw NidoqueenEvosMoves
	dw CuboneEvosMoves
	dw RhyhornEvosMoves
	dw LaprasEvosMoves
	dw ArcanineEvosMoves
	dw MewEvosMoves
	dw GyaradosEvosMoves
	dw ShellderEvosMoves
	dw TentacoolEvosMoves
	dw GastlyEvosMoves
	dw ScytherEvosMoves
	dw StaryuEvosMoves
	dw BlastoiseEvosMoves
	dw PinsirEvosMoves
	dw TangelaEvosMoves
	dw MissingNo1FEvosMoves
	dw MissingNo20EvosMoves
	dw GrowlitheEvosMoves
	dw OnixEvosMoves
	dw FearowEvosMoves
	dw PidgeyEvosMoves
	dw SlowpokeEvosMoves
	dw KadabraEvosMoves
	dw GravelerEvosMoves
	dw ChanseyEvosMoves
	dw MachokeEvosMoves
	dw MrMimeEvosMoves
	dw HitmonleeEvosMoves
	dw HitmonchanEvosMoves
	dw ArbokEvosMoves
	dw ParasectEvosMoves
	dw PsyduckEvosMoves
	dw DrowzeeEvosMoves
	dw GolemEvosMoves
	dw MissingNo32EvosMoves
	dw MagmarEvosMoves
	dw MissingNo34EvosMoves
	dw ElectabuzzEvosMoves
	dw MagnetonEvosMoves
	dw KoffingEvosMoves
	dw MissingNo38EvosMoves
	dw MankeyEvosMoves
	dw SeelEvosMoves
	dw DiglettEvosMoves
	dw TaurosEvosMoves
	dw MissingNo3DEvosMoves
	dw MissingNo3EEvosMoves
	dw MissingNo3FEvosMoves
	dw FarfetchdEvosMoves
	dw VenonatEvosMoves
	dw DragoniteEvosMoves
	dw MissingNo43EvosMoves
	dw MissingNo44EvosMoves
	dw MissingNo45EvosMoves
	dw DoduoEvosMoves
	dw PoliwagEvosMoves
	dw JynxEvosMoves
	dw MoltresEvosMoves
	dw ArticunoEvosMoves
	dw ZapdosEvosMoves
	dw DittoEvosMoves
	dw MeowthEvosMoves
	dw KrabbyEvosMoves
	dw MissingNo4FEvosMoves
	dw MissingNo50EvosMoves
	dw MissingNo51EvosMoves
	dw VulpixEvosMoves
	dw NinetalesEvosMoves
	dw PikachuEvosMoves
	dw RaichuEvosMoves
	dw MissingNo56EvosMoves
	dw MissingNo57EvosMoves
	dw DratiniEvosMoves
	dw DragonairEvosMoves
	dw KabutoEvosMoves
	dw KabutopsEvosMoves
	dw HorseaEvosMoves
	dw SeadraEvosMoves
	dw MissingNo5EEvosMoves
	dw MissingNo5FEvosMoves
	dw SandshrewEvosMoves
	dw SandslashEvosMoves
	dw OmanyteEvosMoves
	dw OmastarEvosMoves
	dw JigglypuffEvosMoves
	dw WigglytuffEvosMoves
	dw EeveeEvosMoves
	dw FlareonEvosMoves
	dw JolteonEvosMoves
	dw VaporeonEvosMoves
	dw MachopEvosMoves
	dw ZubatEvosMoves
	dw EkansEvosMoves
	dw ParasEvosMoves
	dw PoliwhirlEvosMoves
	dw PoliwrathEvosMoves
	dw WeedleEvosMoves
	dw KakunaEvosMoves
	dw BeedrillEvosMoves
	dw MissingNo73EvosMoves
	dw DodrioEvosMoves
	dw PrimeapeEvosMoves
	dw DugtrioEvosMoves
	dw VenomothEvosMoves
	dw DewgongEvosMoves
	dw MissingNo79EvosMoves
	dw MissingNo7AEvosMoves
	dw CaterpieEvosMoves
	dw MetapodEvosMoves
	dw ButterfreeEvosMoves
	dw MachampEvosMoves
	dw MissingNo7FEvosMoves
	dw GolduckEvosMoves
	dw HypnoEvosMoves
	dw GolbatEvosMoves
	dw MewtwoEvosMoves
	dw SnorlaxEvosMoves
	dw MagikarpEvosMoves
	dw MissingNo86EvosMoves
	dw MissingNo87EvosMoves
	dw MukEvosMoves
	dw MissingNo8AEvosMoves
	dw KinglerEvosMoves
	dw CloysterEvosMoves
	dw MissingNo8CEvosMoves
	dw ElectrodeEvosMoves
	dw ClefableEvosMoves
	dw WeezingEvosMoves
	dw PersianEvosMoves
	dw MarowakEvosMoves
	dw MissingNo92EvosMoves
	dw HaunterEvosMoves
	dw AbraEvosMoves
	dw AlakazamEvosMoves
	dw PidgeottoEvosMoves
	dw PidgeotEvosMoves
	dw StarmieEvosMoves
	dw BulbasaurEvosMoves
	dw VenusaurEvosMoves
	dw TentacruelEvosMoves
	dw MissingNo9CEvosMoves
	dw GoldeenEvosMoves
	dw SeakingEvosMoves
	dw MissingNo9FEvosMoves
	dw MissingNoA0EvosMoves
	dw MissingNoA1EvosMoves
	dw MissingNoA2EvosMoves
	dw PonytaEvosMoves
	dw RapidashEvosMoves
	dw RattataEvosMoves
	dw RaticateEvosMoves
	dw NidorinoEvosMoves
	dw NidorinaEvosMoves
	dw GeodudeEvosMoves
	dw PorygonEvosMoves
	dw AerodactylEvosMoves
	dw MissingNoACEvosMoves
	dw MagnemiteEvosMoves
	dw MissingNoAEEvosMoves
	dw MissingNoAFEvosMoves
	dw CharmanderEvosMoves
	dw SquirtleEvosMoves
	dw CharmeleonEvosMoves
	dw WartortleEvosMoves
	dw CharizardEvosMoves
	dw MissingNoB5EvosMoves
	dw FossilKabutopsEvosMoves
	dw FossilAerodactylEvosMoves
	dw MonGhostEvosMoves
	dw OddishEvosMoves
	dw GloomEvosMoves
	dw VileplumeEvosMoves
	dw BellsproutEvosMoves
	dw WeepinbellEvosMoves
	dw VictreebelEvosMoves
	assert_table_length NUM_POKEMON_INDEXES

RhydonEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, RHYHORN
	db 0
; Learnset
	db 30, STOMP
	db 40, FURY_ATTACK
	db 48, HORN_DRILL
	db 64, TAKE_DOWN
	db 0

KangaskhanEvosMoves:
; Evolutions
	db 0
; Learnset
	db 26, BITE
	db 36, MEGA_PUNCH
	db 46, DIZZY_PUNCH
	db 0

NidoranMEvosMoves:
; Evolutions
	db 0
; Learnset
	db 8, HORN_ATTACK
	db 14, POISON_STING
	db 32, FURY_ATTACK
	db 41, HORN_DRILL
	db 50, DOUBLE_KICK
	db 0

ClefairyEvosMoves:
; Evolutions
	db 0
; Learnset
	db 13, SING
	db 18, DOUBLESLAP
	db 31, METRONOME
	db 0

SpearowEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, FURY_ATTACK
	db 25, MIRROR_MOVE
	db 34, DRILL_PECK
	db 0

VoltorbEvosMoves:
; Evolutions
	db 0
; Learnset
	db 17, SONICBOOM
	db 22, SELFDESTRUCT
	db 40, SWIFT
	db 50, EXPLOSION
	db 0

NidokingEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, NIDORINO
	db 0
; Learnset
	db 8, HORN_ATTACK
	db 14, POISON_STING
	db 32, FURY_ATTACK
	db 41, HORN_DRILL
	db 50, DOUBLE_KICK
	db 0

SlowbroEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, SLOWPOKE
	db 0
; Learnset
	db 18, DISABLE
	db 22, HEADBUTT
	db 33, WATER_GUN
	db 55, PSYCHIC_M
	db 0

IvysaurEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, BULBASAUR
	db 0
; Learnset
	db 7, LEECH_SEED
	db 13, VINE_WHIP
	db 22, POISONPOWDER
	db 30, RAZOR_LEAF
	db 55, SLEEP_POWDER
	db 65, SOLARBEAM
	db 0

ExeggutorEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, EXEGGCUTE
	db 0
; Learnset
	db 28, LEECH_SEED
	db 32, STUN_SPORE
	db 37, POISONPOWDER
	db 42, SOLARBEAM
	db 48, SLEEP_POWDER
	db 0

LickitungEvosMoves:
; Evolutions
	db 0
; Learnset
	db 7, STOMP
	db 15, DISABLE
	db 31, SLAM
	db 0

ExeggcuteEvosMoves:
; Evolutions
	db 0
; Learnset
	db 28, LEECH_SEED
	db 32, STUN_SPORE
	db 37, POISONPOWDER
	db 42, SOLARBEAM
	db 48, SLEEP_POWDER
	db 0

GrimerEvosMoves:
; Evolutions
	db 0
; Learnset
	db 30, POISON_GAS
	db 37, SLUDGE
	db 0

GengarEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, HAUNTER
	db 0
; Learnset
	db 29, HYPNOSIS
	db 38, DREAM_EATER
	db 0

NidoranFEvosMoves:
; Evolutions
	db 0
; Learnset
	db 8, SCRATCH
	db 14, POISON_STING
	db 32, BITE
	db 41, FURY_SWIPES
	db 50, DOUBLE_KICK
	db 0

NidoqueenEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, NIDORINA
	db 0
; Learnset
	db 8, SCRATCH
	db 14, POISON_STING
	db 32, BITE
	db 41, FURY_SWIPES
	db 50, DOUBLE_KICK
	db 0

CuboneEvosMoves:
; Evolutions
	db 0
; Learnset
	db 41, THRASH
	db 48, BONEMERANG
	db 55, RAGE
	db 0

RhyhornEvosMoves:
; Evolutions
	db 0
; Learnset
	db 30, STOMP
	db 40, FURY_ATTACK
	db 48, HORN_DRILL
	db 64, TAKE_DOWN
	db 0

LaprasEvosMoves:
; Evolutions
	db 0
; Learnset
	db 16, SING
	db 25, BODY_SLAM
	db 31, CONFUSE_RAY
	db 38, ICE_BEAM
	db 46, HYDRO_PUMP
	db 0

ArcanineEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, GROWLITHE
	db 0
; Learnset
	db 18, EMBER
	db 30, TAKE_DOWN
	db 50, FLAMETHROWER
	db 0

MewEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, TRANSFORM
	db 20, MEGA_PUNCH
	db 30, METRONOME
	db 40, PSYCHIC_M
	db 0

GyaradosEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, MAGIKARP
	db 0
; Learnset
	db 15, TACKLE
	db 20, BITE
	db 25, DRAGON_RAGE
	db 41, HYDRO_PUMP
	db 52, HYPER_BEAM
	db 0

ShellderEvosMoves:
; Evolutions
	db 0
; Learnset
	db 18, SUPERSONIC
	db 23, CLAMP
	db 30, AURORA_BEAM
	db 50, ICE_BEAM
	db 0

TentacoolEvosMoves:
; Evolutions
	db 0
; Learnset
	db 7, SUPERSONIC
	db 13, WRAP
	db 18, POISON_STING
	db 22, WATER_GUN
	db 27, CONSTRICT
	db 50, HYDRO_PUMP
	db 0

GastlyEvosMoves:
; Evolutions
	db 0
; Learnset
	db 29, HYPNOSIS
	db 38, DREAM_EATER
	db 0

ScytherEvosMoves:
; Evolutions
	db 0
; Learnset
	db 29, SLASH
	db 0

StaryuEvosMoves:
; Evolutions
	db 0
; Learnset
	db 17, WATER_GUN
	db 27, RECOVER
	db 32, SWIFT
	db 47, HYDRO_PUMP
	db 0

BlastoiseEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, WARTORTLE
	db 0
; Learnset
	db 8, BUBBLE
	db 15, WATER_GUN
	db 24, BITE
	db 42, SKULL_BASH
	db 52, HYDRO_PUMP
	db 0

PinsirEvosMoves:
; Evolutions
	db 0
; Learnset
	db 25, SEISMIC_TOSS
	db 30, GUILLOTINE
	db 49, SLASH
	db 0

TangelaEvosMoves:
; Evolutions
	db 0
; Learnset
	db 29, ABSORB
	db 32, POISONPOWDER
	db 36, STUN_SPORE
	db 39, SLEEP_POWDER
	db 45, SLAM
	db 0

MissingNo1FEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNo20EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

GrowlitheEvosMoves:
; Evolutions
	db 0
; Learnset
	db 18, EMBER
	db 30, TAKE_DOWN
	db 50, FLAMETHROWER
	db 0

OnixEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, BIND
	db 19, ROCK_THROW
	db 25, RAGE
	db 33, SLAM
	db 0

FearowEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, SPEAROW
	db 0
; Learnset
	db 15, FURY_ATTACK
	db 25, MIRROR_MOVE
	db 34, DRILL_PECK
	db 0

PidgeyEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, QUICK_ATTACK
	db 31, WING_ATTACK
	db 54, MIRROR_MOVE
	db 0

SlowpokeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 18, DISABLE
	db 22, HEADBUTT
	db 33, WATER_GUN
	db 55, PSYCHIC_M
	db 0

KadabraEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, ABRA
	db 0
; Learnset
	db 16, CONFUSION
	db 20, DISABLE
	db 27, PSYBEAM
	db 31, RECOVER
	db 38, PSYCHIC_M
	db 0

GravelerEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, GEODUDE
	db 0
; Learnset
	db 16, ROCK_THROW
	db 21, SELFDESTRUCT
	db 36, EARTHQUAKE
	db 43, EXPLOSION
	db 0

ChanseyEvosMoves:
; Evolutions
	db 0
; Learnset
	db 24, SING
	db 54, DOUBLE_EDGE
	db 0

MachokeEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, MACHOP
	db 0
; Learnset
	db 20, LOW_KICK
	db 44, SEISMIC_TOSS
	db 52, SUBMISSION
	db 0

MrMimeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, CONFUSION
	db 31, DOUBLESLAP
	db 0

HitmonleeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 33, ROLLING_KICK
	db 38, JUMP_KICK
	db 48, HI_JUMP_KICK
	db 53, MEGA_KICK
	db 0

HitmonchanEvosMoves:
; Evolutions
	db 0
; Learnset
	db 33, FIRE_PUNCH
	db 38, ICE_PUNCH
	db 43, THUNDERPUNCH
	db 48, MEGA_PUNCH
	db 53, COUNTER
	db 0

ArbokEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, EKANS
	db 0
; Learnset
	db 10, POISON_STING
	db 17, BITE
	db 27, GLARE
	db 47, ACID
	db 0

ParasectEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, PARAS
	db 0
; Learnset
	db 13, STUN_SPORE
	db 20, LEECH_LIFE
	db 30, SPORE
	db 39, SLASH
	db 0

PsyduckEvosMoves:
; Evolutions
	db 0
; Learnset
	db 31, DISABLE
	db 39, CONFUSION
	db 48, FURY_SWIPES
	db 59, HYDRO_PUMP
	db 0

DrowzeeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, DISABLE
	db 17, CONFUSION
	db 24, HEADBUTT
	db 33, POISON_GAS
	db 37, PSYCHIC_M
	db 0

GolemEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, GRAVELER
	db 0
; Learnset
	db 16, ROCK_THROW
	db 21, SELFDESTRUCT
	db 36, EARTHQUAKE
	db 43, EXPLOSION
	db 0

MissingNo32EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MagmarEvosMoves:
; Evolutions
	db 0
; Learnset
	db 39, CONFUSE_RAY
	db 43, FIRE_PUNCH
	db 52, SMOG
	db 55, FLAMETHROWER
	db 0

MissingNo34EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

ElectabuzzEvosMoves:
; Evolutions
	db 0
; Learnset
	db 34, THUNDERSHOCK
	db 42, THUNDERPUNCH
	db 54, THUNDER
	db 0

MagnetonEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, MAGNEMITE
	db 0
; Learnset
	db 21, SONICBOOM
	db 25, THUNDERSHOCK
	db 29, SUPERSONIC
	db 38, THUNDER_WAVE
	db 46, SWIFT
	db 0

KoffingEvosMoves:
; Evolutions
	db 0
; Learnset
	db 32, SLUDGE
	db 43, SELFDESTRUCT
	db 53, EXPLOSION
	db 0

MissingNo38EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MankeyEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, KARATE_CHOP
	db 21, FURY_SWIPES
	db 37, SEISMIC_TOSS
	db 46, THRASH
	db 0

SeelEvosMoves:
; Evolutions
	db 0
; Learnset
	db 35, AURORA_BEAM
	db 44, REST
	db 50, TAKE_DOWN
	db 56, ICE_BEAM
	db 0

DiglettEvosMoves:
; Evolutions
	db 0
; Learnset
	db 19, DIG
	db 35, SLASH
	db 47, EARTHQUAKE
	db 0

TaurosEvosMoves:
; Evolutions
	db 0
; Learnset
	db 21, STOMP
	db 44, RAGE
	db 51, TAKE_DOWN
	db 0

MissingNo3DEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNo3EEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNo3FEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

FarfetchdEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, FURY_ATTACK
	db 39, SLASH
	db 0

VenonatEvosMoves:
; Evolutions
	db 0
; Learnset
	db 24, POISONPOWDER
	db 27, LEECH_LIFE
	db 30, STUN_SPORE
	db 38, PSYBEAM
	db 43, SLEEP_POWDER
	db 50, PSYCHIC_M
	db 0

DragoniteEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, DRAGONAIR
	db 0
; Learnset
	db 10, THUNDER_WAVE
	db 35, SLAM
	db 45, DRAGON_RAGE
	db 60, HYPER_BEAM
	db 0

MissingNo43EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNo44EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNo45EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

DoduoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 24, FURY_ATTACK
	db 30, DRILL_PECK
	db 39, RAGE
	db 45, TRI_ATTACK
	db 0

PoliwagEvosMoves:
; Evolutions
	db 0
; Learnset
	db 16, HYPNOSIS
	db 19, WATER_GUN
	db 26, DOUBLESLAP
	db 33, BODY_SLAM
	db 49, HYDRO_PUMP
	db 0

JynxEvosMoves:
; Evolutions
	db 0
; Learnset
	db 18, LICK
	db 23, DOUBLESLAP
	db 31, ICE_PUNCH
	db 39, BODY_SLAM
	db 47, THRASH
	db 58, BLIZZARD
	db 0

MoltresEvosMoves:
; Evolutions
	db 0
; Learnset
	db 60, SKY_ATTACK
	db 0

ArticunoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 51, BLIZZARD
	db 0

ZapdosEvosMoves:
; Evolutions
	db 0
; Learnset
	db 51, THUNDER
	db 0

DittoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MeowthEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, BITE
	db 17, PAY_DAY
	db 37, FURY_SWIPES
	db 51, SLASH
	db 0

KrabbyEvosMoves:
; Evolutions
	db 0
; Learnset
	db 20, VICEGRIP
	db 25, GUILLOTINE
	db 34, STOMP
	db 42, CRABHAMMER
	db 0

MissingNo4FEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNo50EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNo51EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

VulpixEvosMoves:
; Evolutions
	db 0
; Learnset
	db 16, QUICK_ATTACK
	db 28, CONFUSE_RAY
	db 35, FLAMETHROWER
	db 42, FIRE_SPIN
	db 0

NinetalesEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, VULPIX
	db 0
; Learnset
	db 16, QUICK_ATTACK
	db 28, CONFUSE_RAY
	db 35, FLAMETHROWER
	db 42, FIRE_SPIN
	db 0

PikachuEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, THUNDER_WAVE
	db 16, QUICK_ATTACK
	db 26, SWIFT
	db 43, THUNDER
	db 0

RaichuEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, PIKACHU
	db 0
; Learnset
	db 9, THUNDER_WAVE
	db 16, QUICK_ATTACK
	db 26, SWIFT
	db 43, THUNDER
	db 0

MissingNo56EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNo57EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

DratiniEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, THUNDER_WAVE
	db 35, SLAM
	db 45, DRAGON_RAGE
	db 60, HYPER_BEAM
	db 0

DragonairEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, DRATINI
	db 0
; Learnset
	db 10, THUNDER_WAVE
	db 35, SLAM
	db 45, DRAGON_RAGE
	db 60, HYPER_BEAM
	db 0

KabutoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 34, ABSORB
	db 39, SLASH
	db 53, HYDRO_PUMP
	db 0

KabutopsEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, KABUTO
	db 0
; Learnset
	db 34, ABSORB
	db 39, SLASH
	db 53, HYDRO_PUMP
	db 0

HorseaEvosMoves:
; Evolutions
	db 0
; Learnset
	db 30, WATER_GUN
	db 52, HYDRO_PUMP
	db 0

SeadraEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, HORSEA
	db 0
; Learnset
	db 30, WATER_GUN
	db 52, HYDRO_PUMP
	db 0

MissingNo5EEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNo5FEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

SandshrewEvosMoves:
; Evolutions
	db 0
; Learnset
	db 17, SLASH
	db 27, POISON_STING
	db 36, SWIFT
	db 47, FURY_SWIPES
	db 0

SandslashEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, SANDSHREW
	db 0
; Learnset
	db 17, SLASH
	db 27, POISON_STING
	db 36, SWIFT
	db 47, FURY_SWIPES
	db 0

OmanyteEvosMoves:
; Evolutions
	db 0
; Learnset
	db 34, HORN_ATTACK
	db 44, SPIKE_CANNON
	db 49, HYDRO_PUMP
	db 0

OmastarEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, OMANYTE
	db 0
; Learnset
	db 34, HORN_ATTACK
	db 44, SPIKE_CANNON
	db 49, HYDRO_PUMP
	db 0

JigglypuffEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, POUND
	db 14, DISABLE
	db 24, DOUBLESLAP
	db 29, REST
	db 34, BODY_SLAM
	db 39, DOUBLE_EDGE
	db 0

WigglytuffEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, JIGGLYPUFF
	db 0
; Learnset
	db 9, POUND
	db 14, DISABLE
	db 24, DOUBLESLAP
	db 29, REST
	db 34, BODY_SLAM
	db 39, DOUBLE_EDGE
	db 0

EeveeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 27, QUICK_ATTACK
	db 37, BITE
	db 45, TAKE_DOWN
	db 0

FlareonEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, EEVEE
	db 0
; Learnset
	db 27, QUICK_ATTACK
	db 31, EMBER
	db 40, BITE
	db 44, FIRE_SPIN
	db 48, RAGE
	db 54, FLAMETHROWER
	db 0

JolteonEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, EEVEE
	db 0
; Learnset
	db 27, QUICK_ATTACK
	db 31, THUNDERSHOCK
	db 40, THUNDER_WAVE
	db 42, DOUBLE_KICK
	db 48, PIN_MISSILE
	db 54, THUNDER
	db 0

VaporeonEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, EEVEE
	db 0
; Learnset
	db 27, QUICK_ATTACK
	db 31, WATER_GUN
	db 40, BITE
	db 54, HYDRO_PUMP
	db 0

MachopEvosMoves:
; Evolutions
	db 0
; Learnset
	db 20, LOW_KICK
	db 44, SEISMIC_TOSS
	db 52, SUBMISSION
	db 0

ZubatEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, SUPERSONIC
	db 15, BITE
	db 21, CONFUSE_RAY
	db 32, WING_ATTACK
	db 0

EkansEvosMoves:
; Evolutions
	db 0
; Learnset
	db 10, POISON_STING
	db 17, BITE
	db 27, GLARE
	db 47, ACID
	db 0

ParasEvosMoves:
; Evolutions
	db 0
; Learnset
	db 13, STUN_SPORE
	db 20, LEECH_LIFE
	db 30, SPORE
	db 39, SLASH
	db 0

PoliwhirlEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, POLIWAG
	db 0
; Learnset
	db 16, HYPNOSIS
	db 19, WATER_GUN
	db 26, DOUBLESLAP
	db 33, BODY_SLAM
	db 49, HYDRO_PUMP
	db 0

PoliwrathEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, POLIWHIRL
	db 0
; Learnset
	db 16, HYPNOSIS
	db 19, WATER_GUN
	db 26, DOUBLESLAP
	db 33, BODY_SLAM
	db 49, HYDRO_PUMP
	db 0

WeedleEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, FURY_ATTACK
	db 20, TWINEEDLE
	db 25, RAGE
	db 30, PIN_MISSILE
	db 0

KakunaEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, WEEDLE
	db 0
; Learnset
	db 12, FURY_ATTACK
	db 20, TWINEEDLE
	db 25, RAGE
	db 30, PIN_MISSILE
	db 0

BeedrillEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, KAKUNA
	db 0
; Learnset
	db 12, FURY_ATTACK
	db 20, TWINEEDLE
	db 25, RAGE
	db 30, PIN_MISSILE
	db 0

MissingNo73EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

DodrioEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, DODUO
	db 0
; Learnset
	db 24, FURY_ATTACK
	db 30, DRILL_PECK
	db 39, RAGE
	db 45, TRI_ATTACK
	db 0

PrimeapeEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, MANKEY
	db 0
; Learnset
	db 15, KARATE_CHOP
	db 21, FURY_SWIPES
	db 37, SEISMIC_TOSS
	db 46, THRASH
	db 0

DugtrioEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, DIGLETT
	db 0
; Learnset
	db 19, DIG
	db 35, SLASH
	db 47, EARTHQUAKE
	db 0

VenomothEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, VENONAT
	db 0
; Learnset
	db 24, POISONPOWDER
	db 27, LEECH_LIFE
	db 30, STUN_SPORE
	db 38, PSYBEAM
	db 43, SLEEP_POWDER
	db 50, PSYCHIC_M
	db 0

DewgongEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, SEEL
	db 0
; Learnset
	db 35, AURORA_BEAM
	db 44, REST
	db 50, TAKE_DOWN
	db 56, ICE_BEAM
	db 0

MissingNo79EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNo7AEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

CaterpieEvosMoves:
; Evolutions
	db 0
; Learnset
	db 12, CONFUSION
	db 15, POISONPOWDER
	db 16, STUN_SPORE
	db 17, SLEEP_POWDER
	db 21, SUPERSONIC
	db 32, PSYBEAM
	db 0

MetapodEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, CATERPIE
	db 0
; Learnset
	db 12, CONFUSION
	db 15, POISONPOWDER
	db 16, STUN_SPORE
	db 17, SLEEP_POWDER
	db 21, SUPERSONIC
	db 32, PSYBEAM
	db 0

ButterfreeEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, METAPOD
	db 0
; Learnset
	db 12, CONFUSION
	db 15, POISONPOWDER
	db 16, STUN_SPORE
	db 17, SLEEP_POWDER
	db 21, SUPERSONIC
	db 32, PSYBEAM
	db 0

MachampEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, MACHOKE
	db 0
; Learnset
	db 20, LOW_KICK
	db 44, SEISMIC_TOSS
	db 52, SUBMISSION
	db 0

MissingNo7FEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

GolduckEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, PSYDUCK
	db 0
; Learnset
	db 31, DISABLE
	db 39, CONFUSION
	db 48, FURY_SWIPES
	db 59, HYDRO_PUMP
	db 0

HypnoEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, DROWZEE
	db 0
; Learnset
	db 12, DISABLE
	db 17, CONFUSION
	db 24, HEADBUTT
	db 33, POISON_GAS
	db 37, PSYCHIC_M
	db 0

GolbatEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, ZUBAT
	db 0
; Learnset
	db 10, SUPERSONIC
	db 15, BITE
	db 21, CONFUSE_RAY
	db 32, WING_ATTACK
	db 0

MewtwoEvosMoves:
; Evolutions
	db 0
; Learnset
	db 66, PSYCHIC_M
	db 70, RECOVER
	db 0

SnorlaxEvosMoves:
; Evolutions
	db 0
; Learnset
	db 35, BODY_SLAM
	db 48, DOUBLE_EDGE
	db 56, HYPER_BEAM
	db 0

MagikarpEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, TACKLE
	db 20, BITE
	db 25, DRAGON_RAGE
	db 41, HYDRO_PUMP
	db 52, HYPER_BEAM
	db 0

MissingNo86EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNo87EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MukEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, GRIMER
	db 0
; Learnset
	db 30, POISON_GAS
	db 37, SLUDGE
	db 0

MissingNo8AEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

KinglerEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, KRABBY
	db 0
; Learnset
	db 20, VICEGRIP
	db 25, GUILLOTINE
	db 34, STOMP
	db 42, CRABHAMMER
	db 0

CloysterEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, SHELLDER
	db 0
; Learnset
	db 18, SUPERSONIC
	db 23, CLAMP
	db 30, AURORA_BEAM
	db 50, ICE_BEAM
	db 0

MissingNo8CEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

ElectrodeEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, VOLTORB
	db 0
; Learnset
	db 17, SONICBOOM
	db 22, SELFDESTRUCT
	db 40, SWIFT
	db 50, EXPLOSION
	db 0

ClefableEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, CLEFAIRY
	db 0
; Learnset
	db 13, SING
	db 18, DOUBLESLAP
	db 31, METRONOME
	db 0

WeezingEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, KOFFING
	db 0
; Learnset
	db 32, SLUDGE
	db 43, SELFDESTRUCT
	db 53, EXPLOSION
	db 0

PersianEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, MEOWTH
	db 0
; Learnset
	db 12, BITE
	db 17, PAY_DAY
	db 37, FURY_SWIPES
	db 51, SLASH
	db 0

MarowakEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, CUBONE
	db 0
; Learnset
	db 41, THRASH
	db 48, BONEMERANG
	db 55, RAGE
	db 0

MissingNo92EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

HaunterEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, GASTLY
	db 0
; Learnset
	db 29, HYPNOSIS
	db 38, DREAM_EATER
	db 0

AbraEvosMoves:
; Evolutions
	db 0
; Learnset
	db 16, CONFUSION
	db 20, DISABLE
	db 27, PSYBEAM
	db 31, RECOVER
	db 38, PSYCHIC_M
	db 0

AlakazamEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, KADABRA
	db 0
; Learnset
	db 16, CONFUSION
	db 20, DISABLE
	db 27, PSYBEAM
	db 31, RECOVER
	db 38, PSYCHIC_M
	db 0

PidgeottoEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, PIDGEY
	db 0
; Learnset
	db 12, QUICK_ATTACK
	db 31, WING_ATTACK
	db 54, MIRROR_MOVE
	db 0

PidgeotEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, PIDGEOTTO
	db 0
; Learnset
	db 12, QUICK_ATTACK
	db 31, WING_ATTACK
	db 54, MIRROR_MOVE
	db 0

StarmieEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, STARYU
	db 0
; Learnset
	db 17, WATER_GUN
	db 27, RECOVER
	db 32, SWIFT
	db 47, HYDRO_PUMP
	db 0

BulbasaurEvosMoves:
; Evolutions
	db 0
; Learnset
	db 7, LEECH_SEED
	db 13, VINE_WHIP
	db 22, POISONPOWDER
	db 30, RAZOR_LEAF
	db 55, SLEEP_POWDER
	db 65, SOLARBEAM
	db 0

VenusaurEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, IVYSAUR
	db 0
; Learnset
	db 7, LEECH_SEED
	db 13, VINE_WHIP
	db 22, POISONPOWDER
	db 30, RAZOR_LEAF
	db 55, SLEEP_POWDER
	db 65, SOLARBEAM
	db 0

TentacruelEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, TENTACOOL
	db 0
; Learnset
	db 7, SUPERSONIC
	db 13, WRAP
	db 18, POISON_STING
	db 22, WATER_GUN
	db 27, CONSTRICT
	db 50, HYDRO_PUMP
	db 0

MissingNo9CEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

GoldeenEvosMoves:
; Evolutions
	db 0
; Learnset
	db 19, SUPERSONIC
	db 24, HORN_ATTACK
	db 30, FURY_ATTACK
	db 39, WATERFALL
	db 48, HORN_DRILL
	db 0

SeakingEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, GOLDEEN
	db 0
; Learnset
	db 19, SUPERSONIC
	db 24, HORN_ATTACK
	db 30, FURY_ATTACK
	db 39, WATERFALL
	db 48, HORN_DRILL
	db 0

MissingNo9FEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNoA0EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNoA1EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNoA2EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

PonytaEvosMoves:
; Evolutions
	db 0
; Learnset
	db 32, STOMP
	db 39, FIRE_SPIN
	db 47, TAKE_DOWN
	db 0

RapidashEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, PONYTA
	db 0
; Learnset
	db 32, STOMP
	db 39, FIRE_SPIN
	db 47, TAKE_DOWN
	db 0

RattataEvosMoves:
; Evolutions
	db 0
; Learnset
	db 7, QUICK_ATTACK
	db 14, HYPER_FANG
	db 41, SUPER_FANG
	db 0

RaticateEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 35, RATTATA
	db 0
; Learnset
	db 7, QUICK_ATTACK
	db 14, HYPER_FANG
	db 41, SUPER_FANG
	db 0

NidorinoEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, NIDORAN_M
	db 0
; Learnset
	db 8, HORN_ATTACK
	db 14, POISON_STING
	db 32, FURY_ATTACK
	db 41, HORN_DRILL
	db 50, DOUBLE_KICK
	db 0

NidorinaEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, NIDORAN_F
	db 0
; Learnset
	db 8, SCRATCH
	db 14, POISON_STING
	db 32, BITE
	db 41, FURY_SWIPES
	db 50, DOUBLE_KICK
	db 0

GeodudeEvosMoves:
; Evolutions
	db 0
; Learnset
	db 16, ROCK_THROW
	db 21, SELFDESTRUCT
	db 36, EARTHQUAKE
	db 43, EXPLOSION
	db 0

PorygonEvosMoves:
; Evolutions
	db 0
; Learnset
	db 23, PSYBEAM
	db 28, RECOVER
	db 42, TRI_ATTACK
	db 0

AerodactylEvosMoves:
; Evolutions
	db 0
; Learnset
	db 33, SUPERSONIC
	db 38, BITE
	db 45, TAKE_DOWN
	db 54, HYPER_BEAM
	db 0

MissingNoACEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MagnemiteEvosMoves:
; Evolutions
	db 0
; Learnset
	db 21, SONICBOOM
	db 25, THUNDERSHOCK
	db 29, SUPERSONIC
	db 38, THUNDER_WAVE
	db 46, SWIFT
	db 0

MissingNoAEEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MissingNoAFEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

CharmanderEvosMoves:
; Evolutions
	db 0
; Learnset
	db 9, EMBER
	db 24, RAGE
	db 33, SLASH
	db 46, FLAMETHROWER
	db 55, FIRE_SPIN
	db 0

SquirtleEvosMoves:
; Evolutions
	db 0
; Learnset
	db 8, BUBBLE
	db 15, WATER_GUN
	db 24, BITE
	db 42, SKULL_BASH
	db 52, HYDRO_PUMP
	db 0

CharmeleonEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, CHARMANDER
	db 0
; Learnset
	db 9, EMBER
	db 24, RAGE
	db 33, SLASH
	db 46, FLAMETHROWER
	db 55, FIRE_SPIN
	db 0

WartortleEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, SQUIRTLE
	db 0
; Learnset
	db 8, BUBBLE
	db 15, WATER_GUN
	db 24, BITE
	db 42, SKULL_BASH
	db 52, HYDRO_PUMP
	db 0

CharizardEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, CHARMELEON
	db 0
; Learnset
	db 9, EMBER
	db 24, RAGE
	db 33, SLASH
	db 46, FLAMETHROWER
	db 55, FIRE_SPIN
	db 0

MissingNoB5EvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

FossilKabutopsEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

FossilAerodactylEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

MonGhostEvosMoves:
; Evolutions
	db 0
; Learnset
	db 0

OddishEvosMoves:
; Evolutions
	db 0
; Learnset
	db 15, POISONPOWDER
	db 17, STUN_SPORE
	db 19, SLEEP_POWDER
	db 28, ACID
	db 38, PETAL_DANCE
	db 52, SOLARBEAM
	db 0

GloomEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, ODDISH
	db 0
; Learnset
	db 15, POISONPOWDER
	db 17, STUN_SPORE
	db 19, SLEEP_POWDER
	db 28, ACID
	db 38, PETAL_DANCE
	db 52, SOLARBEAM
	db 0

VileplumeEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, GLOOM
	db 0
; Learnset
	db 15, POISONPOWDER
	db 17, STUN_SPORE
	db 19, SLEEP_POWDER
	db 28, ACID
	db 38, PETAL_DANCE
	db 52, SOLARBEAM
	db 0

BellsproutEvosMoves:
; Evolutions
	db 0
; Learnset
	db 13, WRAP
	db 15, POISONPOWDER
	db 18, SLEEP_POWDER
	db 23, STUN_SPORE
	db 29, ACID
	db 38, RAZOR_LEAF
	db 49, SLAM
	db 0

WeepinbellEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 45, BELLSPROUT
	db 0
; Learnset
	db 13, WRAP
	db 15, POISONPOWDER
	db 18, SLEEP_POWDER
	db 23, STUN_SPORE
	db 29, ACID
	db 38, RAZOR_LEAF
	db 49, SLAM
	db 0

VictreebelEvosMoves:
; Evolutions
	db EVOLVE_LEVEL, 25, WEEPINBELL
	db 0
; Learnset
	db 13, WRAP
	db 15, POISONPOWDER
	db 18, SLEEP_POWDER
	db 23, STUN_SPORE
	db 29, ACID
	db 38, RAZOR_LEAF
	db 49, SLAM
	db 0
