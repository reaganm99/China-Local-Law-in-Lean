import Std

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
海西蒙古族藏族自治州人民代表大会常务委员会 · 索引公布日 2024-09-10，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州农牧区人居环境治理条例»

/- 原文
第十四条　政府建设的农牧区人居环境治理基础设施可以选择以下运营维护方式：
（一）由乡镇人民政府、街道办事处运营维护；
（二）委托所在村民委员会运营维护；
（三）通过招投标、竞争性谈判等公平竞争方式确定符合条件的单位运营维护。
村民自筹自建的农牧区人居环境治理基础设施，可以由所有权人自行管理或者参照前款规定的方式运营维护。
-/

/- 两款。政府建设的设施可由乡镇政府或街道办事处、受委托的所在村委会或经公平竞争确定的合格单位运营维护；村民自筹自建的设施还可由所有权人自行管理。 -/
inductive MaintenanceMode where
  | townshipOrSubdistrict
  | delegatedLocalCommittee
  | qualifiedUnitSelectedFairly
  | ownerManaged

def maintenanceAllowed (residentBuiltAndFunded : Bool) (mode : MaintenanceMode) : Bool :=
  match mode with
  | .ownerManaged => residentBuiltAndFunded
  | _ => true

theorem ownerManagementForResidentBuilt :
    maintenanceAllowed true .ownerManaged = true ∧
    maintenanceAllowed false .ownerManaged = false := ⟨rfl, rfl⟩

example : maintenanceAllowed false .qualifiedUnitSelectedFairly = true := by decide
example : maintenanceAllowed false .ownerManaged = false := by decide

/- 原文
第四十条　违反本条例第三十八条规定的，由县级以上人民政府相关职能部门给予警告，并责令限期改正；逾期不改正的，处五百元以下罚款。
-/

/- 罚款部分。违反第三十八条并经责令限期改正后逾期不改正的，适用五百元以下罚款。 -/
def fineWithinArticle (article38Violation orderedToCorrect overdueUncorrected : Bool)
    (yuan : Nat) : Bool :=
  article38Violation && orderedToCorrect && overdueUncorrected &&
    decide (0 < yuan ∧ yuan ≤ 500)

theorem fineLimitAtFiveHundred :
    fineWithinArticle true true true 500 = true ∧
    fineWithinArticle true true true 501 = false := by decide

example : fineWithinArticle true true true 350 = true := by decide
example : fineWithinArticle true true false 350 = false := by decide

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州农牧区人居环境治理条例»
