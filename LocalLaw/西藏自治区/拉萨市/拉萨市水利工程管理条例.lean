import Std

/- 《拉萨市水利工程管理条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-04-02
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市水利工程管理条例»

/- 原文
第十条　河道、湖泊、沼泽管理范围的划定：
有堤防的河道，其管理范围为两堤之间的水域、沙洲、滩地（包括可耕地）、行洪区、滞洪区、两岸堤防及护堤地。无堤防的河道，其管理范围为水域、沙洲、滩地及根据历史最高洪水位或设计洪水位确定。
湖泊、沼泽的管理范围为湖泊、沼泽的水域、蓄洪区、滞洪区。
-/

/- 河道、湖泊和沼泽管理范围。按水体类别、堤防及无堤防河段的获认定洪水位边界区分管理范围。 -/
inductive WaterBody where
  | embankedRiver | unembankedRiver | lake | marsh

inductive ManagedFeature where
  | water | sandbank | beach | floodConveyance | floodDetention
  | embankment | embankmentProtection | floodStorage | floodLevelArea

def managedWaterArea : WaterBody → ManagedFeature → Bool → Bool → Bool
  | .embankedRiver, .water, betweenDikes, _
  | .embankedRiver, .sandbank, betweenDikes, _
  | .embankedRiver, .beach, betweenDikes, _ => betweenDikes
  | .embankedRiver, .floodConveyance, _, _
  | .embankedRiver, .floodDetention, _, _
  | .embankedRiver, .embankment, _, _
  | .embankedRiver, .embankmentProtection, _, _ => true
  | .unembankedRiver, .water, _, _
  | .unembankedRiver, .sandbank, _, _
  | .unembankedRiver, .beach, _, _ => true
  | .unembankedRiver, .floodLevelArea, _, withinEstablishedFloodLevel => withinEstablishedFloodLevel
  | .lake, .water, _, _
  | .lake, .floodStorage, _, _
  | .lake, .floodDetention, _, _
  | .marsh, .water, _, _
  | .marsh, .floodStorage, _, _
  | .marsh, .floodDetention, _, _ => true
  | _, _, _, _ => false

theorem unembankedFloodBoundary : managedWaterArea .unembankedRiver .floodLevelArea false true = true := rfl
example : managedWaterArea .embankedRiver .beach true false = true := rfl
example : managedWaterArea .embankedRiver .beach false false = false := rfl

/- 原文
第二十八条　在水利工程防洪、排涝范围内直接受益的单位和个人，根据受益大小，按规定向水利工程管理单位缴纳水利工程维护管理费。
水利工程维护管理费及水费主要用于水利工程的养护、维修及更新。
-/

/- 在水利工程防洪、排涝范围内直接受益的单位与个人。表示缴费适用条件及维护管理费和水费的主要用途。 -/
def paysMaintenanceFee (inFloodProtectionOrDrainageArea directlyBenefits : Bool) : Bool :=
  inFloodProtectionOrDrainageArea && directlyBenefits

inductive WaterFeeUse where
  | upkeep | repair | renewal | unrelated

def principalWaterFeeUse : WaterFeeUse → Bool
  | .upkeep | .repair | .renewal => true
  | .unrelated => false

theorem directBeneficiaryPaysMaintenanceFee : paysMaintenanceFee true true = true := rfl
example : principalWaterFeeUse .renewal = true := rfl
example : paysMaintenanceFee true false = false := rfl

/- 原文
第二十九条　违反本条例第二十五条规定的，由水行政主管部门责令其停止违法行为，限期排除阻碍或采取其他补救措施，并按以下标准罚款：
（一）违反本条例第二十五条第（一）项规定的，处以2000元以下的罚款；
（二）违反本条例第二十五条第（二）、（三）项规定的，处以3000元以上8000元以下的罚款；
（三）违反本条例第二十五条第（四）项规定，有违法所得的，除没收违法所得外，处以5000元以上10000元以下的罚款；
（四）违反本条例第二十五条第（五）、（六）、（七）项规定的，处以5000元以上10000元以下的罚款；
-/

/- 违反第二十五条列举事项的处理。区分水行政主管部门责令事项、罚款区间和第四项有违法所得时的没收。 -/
def waterAuthorityOrdersCessationAndRemedy (item : Nat) : Bool :=
  1 ≤ item && item ≤ 7

def waterViolationFineRange (item : Nat) (unlawfulProceeds : Bool) : Option (Nat × Nat) :=
  match item with
  | 1 => some (0, 2000)
  | 2 | 3 => some (3000, 8000)
  | 4 => if unlawfulProceeds then some (5000, 10000) else none
  | 5 | 6 | 7 => some (5000, 10000)
  | _ => none

def waterViolationConfiscation (item : Nat) (unlawfulProceeds : Bool) : Bool :=
  item == 4 && unlawfulProceeds

theorem fourthItemWithProceeds :
    waterViolationFineRange 4 true = some (5000, 10000) ∧ waterViolationConfiscation 4 true = true :=
  ⟨rfl, rfl⟩
example : waterAuthorityOrdersCessationAndRemedy 7 = true := rfl
example : waterViolationFineRange 4 false = none := rfl

/- 原文
第三十二条　在水利工程管理范围内从事生产经营活动的单位和个人，违反本条例第二十一条规定，危害防洪滞洪功能正常发挥的，责令其纠正违法行为，采取补救措施，赔偿损失，有违法所得的，没收违法所得。
-/

/- 水利工程管理范围内从事生产经营的单位和个人。适用纠正、补救和赔偿须同时满足第二十一条违反与防洪滞洪功能受危害，另据违法所得决定没收。 -/
def ordersCorrectionRemedyAndCompensation
    (inManagedArea businessActivity violatesArticle21 impairsFloodFunction : Bool) : Bool :=
  inManagedArea && businessActivity && violatesArticle21 && impairsFloodFunction

def confiscatesBusinessProceeds
    (inManagedArea businessActivity violatesArticle21 impairsFloodFunction unlawfulProceeds : Bool) : Bool :=
  ordersCorrectionRemedyAndCompensation inManagedArea businessActivity violatesArticle21 impairsFloodFunction &&
    unlawfulProceeds

theorem confiscationForObstructiveBusiness : confiscatesBusinessProceeds true true true true true = true := rfl
example : ordersCorrectionRemedyAndCompensation true true true true = true := rfl
example : confiscatesBusinessProceeds true true true false true = false := rfl

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市水利工程管理条例»
