import Std

/- 《牡丹江市红色文化遗存保护利用条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2020-12-25，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市红色文化遗存保护利用条例»

/- 原文
第十九条　不可移动红色文化遗存保护范围内，不得进行与红色文化遗存保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行其他建设工程或者上述作业的，必须保证不可移动红色文化遗存的安全，由相关主管部门征求市人民政府文化行政主管部门意见后办理。
-/

/- 不可移动红色文化遗存保护范围内无关建设工程。无关建设工程原则上不得进行。因特殊情况确需进行时，须保证遗存安全，由相关主管部门征求市文化行政主管部门意见后办理。 -/
def constructionMayBeProcessed (specialNeed safetyEnsured consultedBeforeProcessing : Bool) : Bool :=
  specialNeed && safetyEnsured && consultedBeforeProcessing

theorem priorCulturalConsultationRequired (specialNeed safetyEnsured : Bool) :
    constructionMayBeProcessed specialNeed safetyEnsured false = false := by
  cases specialNeed <;> cases safetyEnsured <;> rfl

example : constructionMayBeProcessed true true true = true := by decide
example : constructionMayBeProcessed true true false = false := by decide
example : constructionMayBeProcessed false true true = false := by decide

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市红色文化遗存保护利用条例»


/- 《牡丹江市红色文化遗存保护利用条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2020-12-25，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市红色文化遗存保护利用条例».Extra18

/- 原文
第十八条　不可移动红色文化遗存保护范围内，禁止开荒、取土、放牧等破坏红色文化遗存环境的行为，禁止存放易燃、易爆、易腐蚀等危及红色文化遗存安全的物品。
-/

/- 不可移动红色文化遗存保护范围内的行为和存放。在保护范围内，开荒、取土、放牧及其他破坏遗存环境的行为，以及存放危及遗存安全的物品，均属禁止。 -/
inductive Conduct where
  | reclaimLand | removeSoil | grazeLivestock
  | otherActivity (damagesEnvironment : Bool)
  | storeItem (endangersSite : Bool)

def prohibited (inProtectedArea : Bool) (conduct : Conduct) : Bool :=
  inProtectedArea && (match conduct with
    | .reclaimLand | .removeSoil | .grazeLivestock => true
    | .otherActivity damagesEnvironment => damagesEnvironment
    | .storeItem endangersSite => endangersSite)

theorem protectedAreaBarsSoilRemovalAndDangerousStorage :
    prohibited true .removeSoil = true ∧ prohibited true (.storeItem true) = true :=
  ⟨rfl, rfl⟩

example : prohibited true .grazeLivestock = true := rfl
example : prohibited false .reclaimLand = false := rfl
example : prohibited true (.storeItem false) = false := rfl

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市红色文化遗存保护利用条例».Extra18
