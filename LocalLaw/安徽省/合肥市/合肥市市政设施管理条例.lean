import Std

/- 《合肥市市政设施管理条例》
合肥市人民代表大会常务委员会 · 施行日 2004-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市市政设施管理条例»

/- 原文
第三十三条　履带车、铁轮车、超过道路负荷量的机动车辆确需在城市道路、桥梁上通行的，应当采取必要的保护措施，并应事先征得市政管理部门同意，按照公安交通管理部门指定的时间和路线通行。
-/

/- 全条，特定车辆通行条件。特定车辆确需在城市道路、桥梁通行时，应采取保护措施、事先获市政管理部门同意，并遵守指定时间及路线。 -/
def SpecialVehiclePassageCompliant (protectionTaken priorConsent specifiedTime specifiedRoute : Prop) : Prop :=
  protectionTaken ∧ priorConsent ∧ specifiedTime ∧ specifiedRoute

theorem special_vehicle_missing_prior_consent
    {protectionTaken priorConsent specifiedTime specifiedRoute : Prop} (hNoConsent : ¬ priorConsent) :
    ¬ SpecialVehiclePassageCompliant protectionTaken priorConsent specifiedTime specifiedRoute :=
  fun h => hNoConsent h.2.1

example : SpecialVehiclePassageCompliant True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩
example : ¬ SpecialVehiclePassageCompliant True True True False := fun h => h.2.2.2

/- 原文
第四十九条　当事人对行政处罚不服的，可依法申请行政复议或提起行政诉讼；逾期不申请复议、不向人民法院起诉又不履行处罚决定的，可以由作出处罚决定的机关申请人民法院强制执行。
-/

/- 第二分句，申请法院强制执行。逾期未申请复议、未提起诉讼且未履行行政处罚决定时，作出处罚决定的机关可以申请法院强制执行。 -/
def CourtEnforcementRequestAllowed (deadlinePassed reviewApplied courtSuit penaltyPerformed : Prop) :
    Prop :=
  deadlinePassed ∧ ¬ reviewApplied ∧ ¬ courtSuit ∧ ¬ penaltyPerformed

theorem review_application_blocks_article_forty_nine_trigger
    {deadlinePassed reviewApplied courtSuit penaltyPerformed : Prop} (hReview : reviewApplied) :
    ¬ CourtEnforcementRequestAllowed deadlinePassed reviewApplied courtSuit penaltyPerformed :=
  fun h => h.2.1 hReview

example : CourtEnforcementRequestAllowed True False False False :=
  ⟨trivial, id, id, id⟩
example : ¬ CourtEnforcementRequestAllowed True False True False :=
  fun h => h.2.2.1 trivial

end LocalLaw.«安徽省».«合肥市».«合肥市市政设施管理条例»


/- 《合肥市市政设施管理条例》
合肥市人民代表大会常务委员会 · 施行日 2004-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市市政设施管理条例».Extra38

/- 原文
第三十八条　禁止向城市排水设施排放下列液体：
（一）易燃易爆、腐蚀性、挥发性、放射性的液体；
（二）与酸、碱物质发生作用后能产生有毒有害物质的液体；
（三）能形成胶凝体、凝固体、沉淀物的液体；
（四）未经沉淀的施工浊水；
（五）其他有损排水设施的液体。
-/

/- 全文。禁止将法定危险、反应、凝固、未经沉淀施工浊水或其他有损设施的液体排入。 -/
def prohibitedDrainLiquid38 (cityDrainageDischarge dangerousLiquid createsHarmfulSubstance solidifies unfinishedSettlementWater damagesDrainage : Bool) : Bool := cityDrainageDischarge && (dangerousLiquid || createsHarmfulSubstance || solidifies || unfinishedSettlementWater || damagesDrainage)
theorem prohibitedDrainLiquid38Positive : prohibitedDrainLiquid38 true false false true false false = true := rfl
example : prohibitedDrainLiquid38 true false false true false false = true := rfl
example : prohibitedDrainLiquid38 false false false true false false = false := rfl

/- 原文
第五十三条　本条例下述用语的含义：
（一）"城市道路"是指规划红线以内道路及其地上、地下空间。包括：车行道、人行道、路肩、路坡、路沟、停车场、广场、与新（改、扩）建道路同步移交的挡土墙、道路分隔带、路名牌、护栏等；
（二）"城市桥涵"是指跨河桥、立交桥、人行天桥、高架桥、人行地下通道、涵洞、隧道、桥涵附属设施（桥名牌，挡土墙，桥栏杆，人行扶梯，限高、限长、限载标志牌、桥梁测量标志等）；桥梁净空、涵洞前后30米及桥梁上下游60米的河道；
（三）"城市排水设施"是指雨污水管道、进水口、出水口、雨水井、检查井、明渠、暗渠、排水泵站、涵闸；城市污水处理设施；市区范围内的河道、护堤、护坡、防洪墙等城市防洪设施；
（四）"城市照明设施"是指城市功能照明和景观照明的总称，主要是指城市范围内道路、街巷、桥梁、河道、隧道、广场、公园、公共绿地和建筑物等功能照明设施与夜间景观照明设施。
-/

/- 桥涵定义的距离界限。桥涵范围包括涵洞前后30米以及桥梁上下游60米河道。 -/
def culvertFrontOrRear53 (distance : Nat) : Bool := decide (distance ≤ 30)
def bridgeRiverReach53 (distance : Nat) : Bool := decide (distance ≤ 60)
theorem municipalCulvertBoundary53 : culvertFrontOrRear53 30 = true := by decide
example : culvertFrontOrRear53 31 = false := by decide
example : bridgeRiverReach53 60 = true := by decide
example : bridgeRiverReach53 61 = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市市政设施管理条例».Extra38
