import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第四十一条（节选）　绿化主管部门和其他相关部门的主要负责人、分管领导和直接责任人员违反本条例规定的，由上级主管机关、监察机关或者其所在单位责令改正、通报批评；情节严重，造成严重后果的，依法给予处分。
程度条件与前段情形分开核对
-/
def check_f5f96acfdd47_41 : Rule :=
  ⟨"绿化主管部门和其他相关部门的主要负责人、分管领导和直接责任人员违反本条例规定的", "由上级主管机关、监察机关或者其所在单位责令改正、通报批评", "情节严重，造成严重后果的", "依法给予处分", .degree⟩
theorem rule_f5f96acfdd47_41 (e : Evidence) :
    ((review check_f5f96acfdd47_41 e).1 = .refer check_f5f96acfdd47_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f5f96acfdd47_41.first = .yes) ∧
    ((review check_f5f96acfdd47_41 e).2 = .refer check_f5f96acfdd47_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f5f96acfdd47_41.second = .yes ∧ additional check_f5f96acfdd47_41 e = .yes) :=
  review_iff check_f5f96acfdd47_41 e
set_option maxRecDepth 4096 in
example : tests check_f5f96acfdd47_41 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
