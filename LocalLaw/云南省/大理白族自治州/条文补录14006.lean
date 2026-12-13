import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第三十九条（节选）　自治州州级、县（市）级非物质文化遗产代表性项目保护责任单位无正当理由不履行保护传承职责的，由自治州、县（市）人民政府文化行政主管部门责令限期改正；逾期不改正的，由审批机关取消其资格以及享有的相应权利。
后续条件和初始情形分开核对
-/
def check_c2540e3171f2_39 : Rule :=
  ⟨"自治州州级、县（市）级非物质文化遗产代表性项目保护责任单位无正当理由不履行保护传承职责的", "由自治州、县（市）人民政府文化行政主管部门责令限期改正", "逾期不改正的", "由审批机关取消其资格以及享有的相应权利", .later⟩
theorem rule_c2540e3171f2_39 (e : Evidence) :
    ((review check_c2540e3171f2_39 e).1 = .refer check_c2540e3171f2_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c2540e3171f2_39.first = .yes) ∧
    ((review check_c2540e3171f2_39 e).2 = .refer check_c2540e3171f2_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c2540e3171f2_39.second = .yes ∧ additional check_c2540e3171f2_39 e = .yes) :=
  review_iff check_c2540e3171f2_39 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_39 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
