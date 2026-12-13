import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《鹤岗市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae
原文节选
第十六条（节选）　有关部门及其工作人员违反本条例规定的，由有权机关责令改正；情节严重的，对负有直接责任的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_8b0888674abe_16 : Rule :=
  ⟨"有关部门及其工作人员违反本条例规定的", "由有权机关责令改正", "情节严重的", "对负有直接责任的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_8b0888674abe_16 (e : Evidence) :
    ((review check_8b0888674abe_16 e).1 = .refer check_8b0888674abe_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8b0888674abe_16.first = .yes) ∧
    ((review check_8b0888674abe_16 e).2 = .refer check_8b0888674abe_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8b0888674abe_16.second = .yes ∧ additional check_8b0888674abe_16 e = .yes) :=
  review_iff check_8b0888674abe_16 e
set_option maxRecDepth 4096 in
example : tests check_8b0888674abe_16 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
