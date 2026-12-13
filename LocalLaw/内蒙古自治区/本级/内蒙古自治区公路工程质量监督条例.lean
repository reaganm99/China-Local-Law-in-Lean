import Std

/- 《内蒙古自治区公路工程质量监督条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-07-24，施行日 2025-09-15
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公路工程质量监督条例»

/- 原文
第二十三条　经审批或者核准的勘察、设计文件不得擅自修改，确需修改的，应当按照国家、自治区有关规定执行。
-/

/- 经审批或者核准的勘察设计文件。禁止擅自修改，确需修改时应按国家及自治区有关规定执行 -/
def designChangeBlocked (approved ratified necessary nationalCompliant regionalCompliant : Bool) : Prop :=
  (approved = true ∨ ratified = true) ∧
    ¬ (necessary = true ∧ nationalCompliant = true ∧ regionalCompliant = true)

theorem regionalComplianceRequired (approved : Bool) :
    designChangeBlocked approved true true true false := by
  simp [designChangeBlocked]

example : designChangeBlocked true false false true true := by unfold designChangeBlocked; decide
example : ¬ designChangeBlocked false true true true true := by unfold designChangeBlocked; decide

/- 原文
第三十九条　旗县级以上人民政府交通运输主管部门所属的质量监督机构从事质量监督的专业技术人员数量不少于本单位职工总数的百分之七十，且专业结构配置合理，满足质量监督工作需要。
-/

/- 质量监督机构人员配置。从事质量监督的专业技术人员至少占全部职工百分之七十，且专业结构合理并满足工作需要 -/
def qualityStaffingCompliant (technical total : Nat) (balanced meetsNeeds : Bool) : Prop :=
  70 * total ≤ 100 * technical ∧ balanced = true ∧ meetsNeeds = true

theorem headcountAloneInsufficient (technical total : Nat) (meetsNeeds : Bool) :
    ¬ qualityStaffingCompliant technical total false meetsNeeds := by
  simp [qualityStaffingCompliant]

example : qualityStaffingCompliant 7 10 true true := by unfold qualityStaffingCompliant; decide
example : ¬ qualityStaffingCompliant 6 10 true true := by unfold qualityStaffingCompliant; decide
example : ¬ qualityStaffingCompliant 7 10 true false := by unfold qualityStaffingCompliant; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公路工程质量监督条例»
