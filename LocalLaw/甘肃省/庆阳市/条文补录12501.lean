import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第六十六条（节选）　建筑物及其附属设施的费用分摊、收益分配等事项，有约定的，按照约定；没有约定或者约定不明确的，按照业主专有部分面积所占比例确定。
两处明示条件及对应事项核对
-/
def check_e39cb1f0f207_66 : Rule :=
  ⟨"建筑物及其附属设施的费用分摊、收益分配等事项，有约定的", "按照约定", "没有约定或者约定不明确的", "按照业主专有部分面积所占比例确定", .independent⟩
theorem rule_e39cb1f0f207_66 (e : Evidence) :
    ((review check_e39cb1f0f207_66 e).1 = .refer check_e39cb1f0f207_66.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e39cb1f0f207_66.first = .yes) ∧
    ((review check_e39cb1f0f207_66 e).2 = .refer check_e39cb1f0f207_66.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e39cb1f0f207_66.second = .yes ∧ additional check_e39cb1f0f207_66 e = .yes) :=
  review_iff check_e39cb1f0f207_66 e
set_option maxRecDepth 4096 in
example : tests check_e39cb1f0f207_66 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
