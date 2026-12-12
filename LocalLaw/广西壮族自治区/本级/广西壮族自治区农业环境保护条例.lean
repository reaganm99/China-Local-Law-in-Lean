import Std

/- 《广西壮族自治区农业环境保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2016-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农业环境保护条例»

/- 原文
第十六条　禁止在农田、基本农田保护区倾倒、弃置和堆存固体废弃物。在农田、基本农田保护区以外的农业用地倾倒、弃置、堆存固体废弃物的，应当依法办理用地手续。
-/

/- 固体废弃物用地限制。分别检验受保护土地上的禁止规定和其他农业用地上的手续要求。 -/
inductive WasteSite where
  | farmland | protectedFarmland | otherAgriculturalLand
def meetsSolidWasteLandRule (site : WasteSite) (landFormalitiesCompleted : Bool) : Bool :=
  match site with
  | .farmland | .protectedFarmland => false
  | .otherAgriculturalLand => landFormalitiesCompleted
theorem solidWasteLandCases (formalities : Bool) :
    meetsSolidWasteLandRule .otherAgriculturalLand formalities = formalities ∧
    meetsSolidWasteLandRule .protectedFarmland formalities = false := ⟨rfl, rfl⟩
example : meetsSolidWasteLandRule .otherAgriculturalLand true = true := rfl
example : meetsSolidWasteLandRule .farmland true = false := rfl
example : meetsSolidWasteLandRule .otherAgriculturalLand false = false := rfl

/- 原文
第二十七条　造成农业环境污染危害的，有责任排除危害，对直接受到损害的单位或者个人应当给予赔偿损失。
赔偿责任和赔偿金额的纠纷，可以根据当事人的请求，由环境保护行政主管部门或者农业行政主管部门处理。当事人对处理决定不服的，可依法向人民法院起诉。当事人也可以直接向人民法院起诉。
由于不可抗拒的自然灾害，并经及时采取合理措施仍然不能避免造成农业环境污染损害的，免予承担责任。
-/

/- 不可抗拒自然灾害免责。检验灾害不可抗拒、措施及时合理与损害仍不可避免的免责条件。 -/
def agriculturalDisasterExemption (irresistibleNaturalDisaster timelyReasonableMeasures
    damageStillUnavoidable : Bool) : Bool :=
  irresistibleNaturalDisaster && timelyReasonableMeasures && damageStillUnavoidable
theorem agriculturalDisasterExemptionNeedsNaturalDisaster (disaster : Bool) :
    agriculturalDisasterExemption disaster true true = disaster := by
  cases disaster <;> rfl
example : agriculturalDisasterExemption true true true = true := rfl
example : agriculturalDisasterExemption true false true = false := rfl
example : agriculturalDisasterExemption true true false = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农业环境保护条例»
