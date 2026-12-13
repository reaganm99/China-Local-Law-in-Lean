import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第四十二条（节选）　国家机关及其工作人员在文明行为促进工作中，不依法履行职责或者不正确履职的，由相关单位依法责令改正；情节严重的，对有关责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_c6ed0a405891_42 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中，不依法履行职责或者不正确履职的", "由相关单位依法责令改正", "情节严重的", "对有关责任人员依法给予处分", .degree⟩
theorem rule_c6ed0a405891_42 (e : Evidence) :
    ((review check_c6ed0a405891_42 e).1 = .refer check_c6ed0a405891_42.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c6ed0a405891_42.first = .yes) ∧
    ((review check_c6ed0a405891_42 e).2 = .refer check_c6ed0a405891_42.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c6ed0a405891_42.second = .yes ∧ additional check_c6ed0a405891_42 e = .yes) :=
  review_iff check_c6ed0a405891_42 e
set_option maxRecDepth 4096 in
example : tests check_c6ed0a405891_42 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
