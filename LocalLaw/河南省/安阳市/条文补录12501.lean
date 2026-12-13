import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第五十条（节选）　因分洪造成蓄滞洪区损失的，按照国家规定的程序和标准进行补偿；因启用蓄滞洪区，造成蓄滞洪区外相邻区域损失的，依法统筹有关方面资金，参照相应蓄滞洪区补偿标准补偿。
两处明示条件及对应事项核对
-/
def check_47cf90c40795_50 : Rule :=
  ⟨"因分洪造成蓄滞洪区损失的", "按照国家规定的程序和标准进行补偿", "因启用蓄滞洪区，造成蓄滞洪区外相邻区域损失的", "依法统筹有关方面资金，参照相应蓄滞洪区补偿标准补偿", .independent⟩
theorem rule_47cf90c40795_50 (e : Evidence) :
    ((review check_47cf90c40795_50 e).1 = .refer check_47cf90c40795_50.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_47cf90c40795_50.first = .yes) ∧
    ((review check_47cf90c40795_50 e).2 = .refer check_47cf90c40795_50.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_47cf90c40795_50.second = .yes ∧ additional check_47cf90c40795_50 e = .yes) :=
  review_iff check_47cf90c40795_50 e
set_option maxRecDepth 4096 in
example : tests check_47cf90c40795_50 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
