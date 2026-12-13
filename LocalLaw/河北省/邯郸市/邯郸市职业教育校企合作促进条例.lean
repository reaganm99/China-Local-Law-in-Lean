import Std

/- 《邯郸市职业教育校企合作促进条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128167cfc5733
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市职业教育校企合作促进条例»

/- 原文
第十条　企业与职业院校共同研究开发新产品、新技术、新工艺所发生的研究开发费用，税务部门应当按国家有关税前扣除规定加计扣除。
-/

/- 校企联合研发费用。企业与职业院校共同研发新产品、新技术或新工艺产生的研发费用，符合国家有关税前扣除规定时，税务部门应当加计扣除。 -/
def requiresAdditionalDeduction
    (jointResearch newProduct newTechnology newProcess researchExpense complies : Bool) : Prop :=
  jointResearch = true ∧
    (newProduct = true ∨ newTechnology = true ∨ newProcess = true) ∧
    researchExpense = true ∧ complies = true

theorem deductionForAnyListedResearch {product technology process : Bool}
    (eligibleObject : product = true ∨ technology = true ∨ process = true) :
    requiresAdditionalDeduction true product technology process true true :=
  ⟨rfl, eligibleObject, rfl, rfl⟩

example : requiresAdditionalDeduction true false false true true true := by
  unfold requiresAdditionalDeduction
  decide

example : ¬ requiresAdditionalDeduction true true false false true false := by
  unfold requiresAdditionalDeduction
  decide

/- 原文
第十一条　企业与职业院校合作开展订单式人才培养，企业所承担部分的支出可以从企业自留职工教育经费中列支。
-/

/- 订单式人才培养的支出。企业与职业院校合作开展订单式人才培养时，企业承担的部分可从企业自留职工教育经费列支。 -/
def mayChargeRetainedEducationFunds
    (schoolEnterpriseCooperation orderBasedTraining borneByEnterprise : Bool) : Prop :=
  schoolEnterpriseCooperation = true ∧ orderBasedTraining = true ∧ borneByEnterprise = true

theorem noChargeForExpenseNotBorneByEnterprise (cooperation training : Bool) :
    ¬ mayChargeRetainedEducationFunds cooperation training false := by
  intro eligible
  have borne : false = true := eligible.2.2
  cases borne

example : mayChargeRetainedEducationFunds true true true := by
  unfold mayChargeRetainedEducationFunds
  decide

example : ¬ mayChargeRetainedEducationFunds true false true := by
  unfold mayChargeRetainedEducationFunds
  decide

end LocalLaw.«河北省».«邯郸市».«邯郸市职业教育校企合作促进条例»
