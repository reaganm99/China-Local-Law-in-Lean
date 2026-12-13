import Std

/- 《河北省退役军人保障条例》
河北省人民代表大会常务委员会 · 索引公布日 2022-11-29，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
-/

namespace LocalLaw.«河北省».«本级».«河北省退役军人保障条例»

/- 原文
第十五条　退役军人及随军未就业配偶的养老、医疗等社会保险关系和相应资金，按照有关规定转入安置地社会保险经办机构，纳入当地社会保险体系。
安置地人民政府退役军人工作主管部门应当协助同级人民政府人力资源社会保障、医疗保障等部门，依法做好退役军人及随军未就业配偶社会保险关系和相应资金的转移接续工作。
-/

/- 第一款适用对象。退役军人与随军未就业配偶的社会保险关系及资金依规转入安置地 -/
def insuranceTransferApplies (veteran spouse accompanied unemployed : Bool) : Bool :=
  veteran || (spouse && accompanied && unemployed)

theorem insuranceTransferRecipients (veteran spouse accompanied unemployed : Bool) :
    insuranceTransferApplies veteran spouse accompanied unemployed = true ↔
      veteran = true ∨ (spouse = true ∧ accompanied = true ∧ unemployed = true) := by
  simp [insuranceTransferApplies, and_assoc]

example : insuranceTransferApplies false true true true = true := by decide
example : insuranceTransferApplies false true true false = false := by decide

/- 原文
第四十条　退役的军士和义务兵入伍前是机关、群团组织、事业单位或者国有企业人员的，退役后可以选择复职复工，工资、福利和其他待遇不得低于所在单位同等条件人员的平均水平。
退役军人服现役年限计算为工龄，退役后与所在单位工作年限累计计算。
-/

/- 第一款复职复工资格。退役军士或义务兵入伍前在四类单位工作的可选复职复工 -/
def returnToWorkEligible (retiredNco retiredConscript publicOffice massOrganization
    publicInstitution stateEnterprise : Bool) : Bool :=
  (retiredNco || retiredConscript) &&
    (publicOffice || massOrganization || publicInstitution || stateEnterprise)

theorem returnToWorkEligibility (retiredNco retiredConscript publicOffice massOrganization
    publicInstitution stateEnterprise : Bool) :
    returnToWorkEligible retiredNco retiredConscript publicOffice massOrganization
      publicInstitution stateEnterprise = true ↔
      (retiredNco = true ∨ retiredConscript = true) ∧
      (publicOffice = true ∨ massOrganization = true ∨ publicInstitution = true ∨
        stateEnterprise = true) := by
  simp [returnToWorkEligible, or_assoc]

example : returnToWorkEligible false true false false false true = true := by decide
example : returnToWorkEligible true false false false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省退役军人保障条例»
