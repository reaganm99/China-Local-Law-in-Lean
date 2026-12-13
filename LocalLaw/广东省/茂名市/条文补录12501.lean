import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规，特别规定与一般规定不一致的，适用特别规定；新的规定与旧的规定不一致的，适用新的规定。
两处明示条件及对应事项核对
-/
def check_ef6133525b40_68 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，特别规定与一般规定不一致的", "适用特别规定", "新的规定与旧的规定不一致的", "适用新的规定", .independent⟩
theorem rule_ef6133525b40_68 (e : Evidence) :
    ((review check_ef6133525b40_68 e).1 = .refer check_ef6133525b40_68.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ef6133525b40_68.first = .yes) ∧
    ((review check_ef6133525b40_68 e).2 = .refer check_ef6133525b40_68.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ef6133525b40_68.second = .yes ∧ additional check_ef6133525b40_68 e = .yes) :=
  review_iff check_ef6133525b40_68 e
set_option maxRecDepth 4096 in
example : tests check_ef6133525b40_68 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
