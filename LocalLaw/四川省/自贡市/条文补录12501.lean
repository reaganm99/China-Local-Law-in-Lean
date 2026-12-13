import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第二十二条（节选）　因管理不当、建设活动或者其他违法行为造成山体破损，修复治理责任人不修复治理或者修复治理未达到修复治理方案要求的，由市、区人民政府自然资源主管部门责令限期修复治理；逾期仍不修复治理或者期满仍未达到规定要求的，由市、区人民政府自然资源主管部门代为修复治理，或者委托第三方修复治理，所需费用依法由责任人承担。
后续条件和初始情形分开核对
-/
def check_4fb45ad8b517_22 : Rule :=
  ⟨"因管理不当、建设活动或者其他违法行为造成山体破损，修复治理责任人不修复治理或者修复治理未达到修复治理方案要求的", "由市、区人民政府自然资源主管部门责令限期修复治理", "逾期仍不修复治理或者期满仍未达到规定要求的", "由市、区人民政府自然资源主管部门代为修复治理，或者委托第三方修复治理，所需费用依法由责任人承担", .later⟩
theorem rule_4fb45ad8b517_22 (e : Evidence) :
    ((review check_4fb45ad8b517_22 e).1 = .refer check_4fb45ad8b517_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4fb45ad8b517_22.first = .yes) ∧
    ((review check_4fb45ad8b517_22 e).2 = .refer check_4fb45ad8b517_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4fb45ad8b517_22.second = .yes ∧ additional check_4fb45ad8b517_22 e = .yes) :=
  review_iff check_4fb45ad8b517_22 e
set_option maxRecDepth 4096 in
example : tests check_4fb45ad8b517_22 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
