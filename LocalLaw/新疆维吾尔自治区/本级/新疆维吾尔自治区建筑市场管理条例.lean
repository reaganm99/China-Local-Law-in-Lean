import Std

/- 《新疆维吾尔自治区建筑市场管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区建筑市场管理条例»

/- 原文
第八条　建设单位发包建筑工程，应当具备与其发包的建筑工程管理相适应的专业技术人员和管理人员。不具备条件的，应当委托建筑工程招标代理中介机构代理发包。
-/

/- 建筑工程发包人员条件及代理。建设单位须配备相适应的专业技术人员和管理人员，欠缺任一类人员时应委托建筑工程招标代理中介机构。 -/
def contractingStaffOrAgency (technicalStaff managementStaff delegatedToAgency : Bool) :
    Bool :=
  (technicalStaff && managementStaff) || delegatedToAgency

theorem agencyWhenManagementStaffMissing (technicalStaff delegatedToAgency : Bool) :
    contractingStaffOrAgency technicalStaff false delegatedToAgency = delegatedToAgency := by
  simp [contractingStaffOrAgency]

example : contractingStaffOrAgency true true false = true := by decide
example : contractingStaffOrAgency false true true = true := by decide
example : contractingStaffOrAgency true false false = false := by decide

/- 原文
第二十八条　建筑工程竣工结算应当在合同约定的期限内完成；没有约定期限的，应当在工程竣工验收后3个月内结算完毕。双方对工程结算有争议的，可以委托双方共同认可的建筑工程中介机构审核。工程造价审核不得按审定的结算差价收取费用或者提取奖励金。
-/

/- 竣工结算期限。有合同约定的，依约定期限完成结算。没有约定的，在竣工验收后三个月内完成。 -/
def settlementTimely (agreedPeriod : Option Nat) (elapsedMonths : Nat) : Bool :=
  decide (elapsedMonths ≤ agreedPeriod.getD 3)

theorem settlementDefaultLimit (elapsedMonths : Nat) :
    settlementTimely none elapsedMonths = true ↔ elapsedMonths ≤ 3 := by
  simp [settlementTimely]

example : settlementTimely none 3 = true := by decide
example : settlementTimely none 4 = false := by decide
example : settlementTimely (some 5) 4 = true := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区建筑市场管理条例»
