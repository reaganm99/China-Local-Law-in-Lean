import Std

/- 《舟山市国家级海洋特别保护区管理条例》
舟山市人民代表大会常务委员会 · 索引公布日 2022-06-24，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市国家级海洋特别保护区管理条例»

/- 原文
第十九条　严格控制保护区陆源污染物的排放总量,不得新建排污口,现有排污口应当逐步关停或者改造成离岸排放。
保护区内生活污水、工业废水以及餐饮服务等产生的污水,应当实现达标排放。
完善保护区生活垃圾接收、转运以及处理等基础设施,全面实行生活垃圾分类管理。
-/

/- 保护区排污口管理。禁止新建排污口，现有排污口应逐步关停或改造成离岸排放 -/
def outfallRequirements (newOutfall existingOutfall phasedClosure offshoreConversion : Bool) : Bool :=
  !newOutfall && (!existingOutfall || phasedClosure || offshoreConversion)

theorem newOutfallAlwaysFails (existingOutfall phasedClosure offshoreConversion : Bool) :
    outfallRequirements true existingOutfall phasedClosure offshoreConversion = false := by
  rfl

example : outfallRequirements false true false true = true := by decide
example : outfallRequirements false true false false = false := by decide

/- 原文
第三十一条　按照保护优先的原则，对保护区内的海钓活动采取禁钓区、禁钓期、禁钓品种和渔获物限额等管理措施，对保护区内从事海钓活动的个人和船舶实行总量控制。
在保护区内从事海钓活动的个人应当向保护区所在地县(区)渔业主管部门申请海钓许可证。未取得海钓许可证的，不得从事海钓活动，休闲渔业船舶上的垂钓活动除外。
休闲渔业船舶可以在保护区内从事海钓活动。其他船舶从事海钓活动的，应当经保护区管理机构登记取得统一标识，无统一标识的船舶不得在保护区内从事海钓活动。
海钓活动管理的具体办法由市人民政府制定。
-/

/- 个人海钓许可证与船舶标识。在保护区海钓，个人须取得海钓许可证，休闲渔业船舶上的垂钓除外，其他船舶须登记取得统一标识 -/
inductive AnglingLocation where
  | ashore
  | recreationalFisheryVessel
  | otherVessel

def anglingCredentialRequirements (location : AnglingLocation)
    (anglerLicensed vesselRegisteredAndMarked : Bool) : Bool :=
  match location with
  | .ashore => anglerLicensed
  | .recreationalFisheryVessel => true
  | .otherVessel => anglerLicensed && vesselRegisteredAndMarked

theorem otherVesselRequiresMark (anglerLicensed : Bool) :
    anglingCredentialRequirements .otherVessel anglerLicensed false = false := by
  cases anglerLicensed <;> rfl

example : anglingCredentialRequirements .recreationalFisheryVessel false false = true := by decide
example : anglingCredentialRequirements .otherVessel true false = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市国家级海洋特别保护区管理条例»


/- 《舟山市国家级海洋特别保护区管理条例》
舟山市人民代表大会常务委员会 · 索引公布日 2022-06-24，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市国家级海洋特别保护区管理条例».Extra44

/- 原文
第四十四条　龟足、藤壶、海葵等其他潮间带海洋生物的捕捞，参照本条例关于贝藻类捕捞的规定执行。
-/

/- 捕捞规则参照范围。龟足、藤壶、海葵等其他潮间带海洋生物的捕捞参照本条例贝藻类捕捞规定。 -/
inductive IntertidalFishingObject where
  | gooseneckBarnacle | barnacle | seaAnemone | otherIntertidalMarineLife | outsideScope
  deriving DecidableEq

def shellfishAndAlgaeRulesApplyByReference (fishing : Bool) (target : IntertidalFishingObject) : Bool :=
  fishing && (target != .outsideScope)

theorem referenceToShellfishAndAlgaeFishing (fishing : Bool) (target : IntertidalFishingObject) :
    shellfishAndAlgaeRulesApplyByReference fishing target = true ↔
    fishing = true ∧ target ≠ .outsideScope := by
  cases fishing <;> cases target <;> decide

example : shellfishAndAlgaeRulesApplyByReference true .seaAnemone = true := by decide
example : shellfishAndAlgaeRulesApplyByReference false .seaAnemone = false := by decide
example : shellfishAndAlgaeRulesApplyByReference true .outsideScope = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市国家级海洋特别保护区管理条例».Extra44
