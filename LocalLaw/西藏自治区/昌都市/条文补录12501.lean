import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第三十二条（节选）　违反本条例规定，采砂作业结束后，未按照河道清理和修复治理方案，对作业现场进行清理和修复的，由市、县（区）人民政府水行政主管部门责令采砂业主限期清理、修复；逾期不清理、修复的，由市、县（区）人民政府水行政主管部门组织现场清理、修复，或者委托没有利害关系的第三人进行现场清理、修复，所需费用由采砂业主承担。
后续条件和初始情形分开核对
-/
def check_0bb8b763f17f_32 : Rule :=
  ⟨"违反本条例规定，采砂作业结束后，未按照河道清理和修复治理方案，对作业现场进行清理和修复的", "由市、县（区）人民政府水行政主管部门责令采砂业主限期清理、修复", "逾期不清理、修复的", "由市、县（区）人民政府水行政主管部门组织现场清理、修复，或者委托没有利害关系的第三人进行现场清理、修复，所需费用由采砂业主承担", .later⟩
theorem rule_0bb8b763f17f_32 (e : Evidence) :
    ((review check_0bb8b763f17f_32 e).1 = .refer check_0bb8b763f17f_32.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0bb8b763f17f_32.first = .yes) ∧
    ((review check_0bb8b763f17f_32 e).2 = .refer check_0bb8b763f17f_32.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0bb8b763f17f_32.second = .yes ∧ additional check_0bb8b763f17f_32 e = .yes) :=
  review_iff check_0bb8b763f17f_32 e
set_option maxRecDepth 4096 in
example : tests check_0bb8b763f17f_32 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
