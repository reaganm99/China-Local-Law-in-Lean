import Std

/- 《太原市森林防火条例》
太原市人民代表大会常务委员会 · 施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
-/

namespace LocalLaw.«山西省».«太原市».«太原市森林防火条例»

/- 原文
第七条　市、县（市、区）人民政府应当对在森林防火工作中作出突出成绩的单位和个人给予表彰和奖励。
-/

/- 表彰奖励条件。分别核实市或县（市、区）政府的表彰和奖励。
同一对象、同一事迹及管辖关系由外部核实，未达到本条条件不推断其他奖励依据。 -/
inductive Contributor where
  | unit | person

inductive AwardAuthority where
  | city | countyLevel | other

inductive AwardResult where
  | outside | noTrigger | missingBoth | missingAward | missingCommendation | complete

def reviewAward (org : AwardAuthority) (subject : Contributor)
    (inForestPrevention outstanding : Bool) (honoured rewarded : Contributor → Bool) : AwardResult :=
  match org with
  | .other => .outside
  | .city | .countyLevel =>
    if inForestPrevention && outstanding then
      match honoured subject, rewarded subject with
      | true, true => .complete
      | true, false => .missingAward
      | false, true => .missingCommendation
      | false, false => .missingBoth
    else .noTrigger

theorem commendationAloneInsufficient (who : Contributor)
    (honoured rewarded : Contributor → Bool) (h : honoured who = true) (r : rewarded who = false) :
    reviewAward .city who true true honoured rewarded = .missingAward ∧
    reviewAward .countyLevel who true true honoured rewarded = .missingAward := by
  simp [reviewAward, h, r]

example : reviewAward .city .person true true (fun _ => true) (fun _ => true) = .complete := rfl
example : reviewAward .countyLevel .unit true true (fun _ => false) (fun _ => true) =
    .missingCommendation := rfl
example : reviewAward .city .person false true (fun _ => true) (fun _ => true) = .noTrigger := rfl
example : reviewAward .other .unit true true (fun _ => true) (fun _ => true) = .outside := rfl

/- 原文
第三十条　森林防火实行市、县（市、区）、乡（镇）、村及森林经营单位联防责任制度。
森林防火工作涉及两个以上行政区域的，有关地方人民政府应当建立森林防火联防机制，确定联防区域，互通防火信息，并加强监督检查。
乡（镇）人民政府应当与属地森林经营单位建立森林防火联防机制。
-/

/- 跨行政区域森林防火联防。森林防火工作涉及两个以上行政区域时，有关地方人民政府应建立联防机制 -/
def crossRegionMechanismRequired (regionCount : Nat) : Bool :=
  decide (2 ≤ regionCount)

theorem twoRegionsTriggerJointMechanism :
    crossRegionMechanismRequired 2 = true := by decide

example : crossRegionMechanismRequired 3 = true := by decide
example : crossRegionMechanismRequired 1 = false := by decide

end LocalLaw.«山西省».«太原市».«太原市森林防火条例»


/- 《太原市森林防火条例》
太原市人民代表大会常务委员会 · 施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
-/

namespace LocalLaw.«山西省».«太原市».«太原市森林防火条例».Extra3

/- 原文
第三条　森林防火工作实行预防为主、积极消灭的方针。
-/

/- 全文。森林防火实行预防为主与积极消灭相结合。 -/
def forestFirePrinciple3 (forestFireWork preventionPrimary proactiveSuppression : Bool) : Bool := forestFireWork && preventionPrimary && proactiveSuppression
theorem forestFirePrinciple3Positive : forestFirePrinciple3 true true true = true := rfl
example : forestFirePrinciple3 true true true = true := rfl
example : forestFirePrinciple3 true false true = false := rfl

/- 原文
第六条　森林、林木、林地的经营单位和个人，在其经营范围内承担森林防火责任。
-/

/- 全文。森林林木林地经营主体在其经营范围内承担防火责任。 -/
def forestOperatorDuty6 (entity individual forest trees woodland withinBusinessArea : Bool) : Bool := (entity || individual) && (forest || trees || woodland) && withinBusinessArea
theorem forestOperatorDuty6Positive : forestOperatorDuty6 false true false false true true = true := rfl
example : forestOperatorDuty6 false true false false true true = true := rfl
example : forestOperatorDuty6 false true false false true false = false := rfl

/- 原文
第十四条　禁止在铁路、公路和田间的林网林带烧灰积肥、堆放秸草及其他易燃易爆物品。
-/

/- 全文。铁路公路及田间林带内禁止烧灰积肥、堆放秸秆和其他易燃易爆物。 -/
def shelterbeltFireBan14 (railway road field shelterbelt burningForFertilizer strawStorage flammableStorage : Bool) : Bool := (railway || road || field) && shelterbelt && (burningForFertilizer || strawStorage || flammableStorage)
theorem shelterbeltFireBan14Positive : shelterbeltFireBan14 false false true true false true false = true := rfl
example : shelterbeltFireBan14 false false true true false true false = true := rfl
example : shelterbeltFireBan14 false false true false false true false = false := rfl

/- 原文
第三十八条　辖区范围内发生森林火灾的（雷击等自然因素引起的火灾除外），追究县（市、区）人民政府行政首长的领导责任,根据森林火灾受损情况，依据有关规定承担相应行政责任。
其他负有领导责任的人员，依其应承担的责任分别给予相应的处分。
-/

/- 全文。辖区非自然起火时追究县级行政首长及其他负有领导责任人员的相应责任。 -/
def forestFireLeadership38 (fireInJurisdiction naturalCause countyExecutive : Bool) : Bool := fireInJurisdiction && !naturalCause && countyExecutive
theorem forestFireLeadership38Positive : forestFireLeadership38 true false true = true := rfl
example : forestFireLeadership38 true false true = true := rfl
example : forestFireLeadership38 true true true = false := rfl

/- 原文
第四十八条　本市森林防火重点区，包括凌井沟自然保护区、汾河上游自然保护区、云顶山自然保护区、天龙山国家级森林公园、清徐县葡峰森林公园、山西省金牛森林公园、阳曲县新阳森林公园、娄烦县娄烦森林公园、山西省龙城森林公园、汾河公园，以及本市城区东西山范围内的森林和林地等。
-/

/- 全文。重点防火区含列举自然保护区、公园及城区东西山森林林地。 -/
def forestKeyProtectionArea48 (namedReserveOrPark urbanEastWestMountains forestOrWoodland : Bool) : Bool := namedReserveOrPark || (urbanEastWestMountains && forestOrWoodland)
theorem forestKeyProtectionArea48Positive : forestKeyProtectionArea48 false true true = true := rfl
example : forestKeyProtectionArea48 false true true = true := rfl
example : forestKeyProtectionArea48 false true false = false := rfl

/- 原文
第四十九条　各开发区、街道办事处所辖区域的森林防火工作按照本条例执行。
-/

/- 全文。开发区及街道辖区森林防火适用本条例。 -/
def forestRegulationCoverage49 (developmentZone streetJurisdiction forestFireWork : Bool) : Bool := (developmentZone || streetJurisdiction) && forestFireWork
theorem forestRegulationCoverage49Positive : forestRegulationCoverage49 false true true = true := rfl
example : forestRegulationCoverage49 false true true = true := rfl
example : forestRegulationCoverage49 false true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市森林防火条例».Extra3
