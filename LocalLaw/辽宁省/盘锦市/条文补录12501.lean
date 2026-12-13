import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第二十五条（节选）　逝者有遗属的，遗属是其丧事承办人；没有遗属的，其遗赠抚养人、供养机构、生前所在单位或者临终居住地的村（居）民委员会是其丧事承办人。
两处明示条件及对应事项核对
-/
def check_dad7e0fe9aa0_25 : Rule :=
  ⟨"逝者有遗属的", "遗属是其丧事承办人", "没有遗属的", "其遗赠抚养人、供养机构、生前所在单位或者临终居住地的村（居）民委员会是其丧事承办人", .independent⟩
theorem rule_dad7e0fe9aa0_25 (e : Evidence) :
    ((review check_dad7e0fe9aa0_25 e).1 = .refer check_dad7e0fe9aa0_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dad7e0fe9aa0_25.first = .yes) ∧
    ((review check_dad7e0fe9aa0_25 e).2 = .refer check_dad7e0fe9aa0_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_dad7e0fe9aa0_25.second = .yes ∧ additional check_dad7e0fe9aa0_25 e = .yes) :=
  review_iff check_dad7e0fe9aa0_25 e
set_option maxRecDepth 4096 in
example : tests check_dad7e0fe9aa0_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
