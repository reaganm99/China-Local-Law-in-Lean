import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第十一条（节选）　县（市、区）之间城市管理综合行政执法管辖权发生争议的，由双方协商解决；经协商不能达成一致的，由市城市综合管理部门指定管辖或者直接管辖。
两处明示条件及对应事项核对
-/
def check_41f9608dc501_11 : Rule :=
  ⟨"县（市、区）之间城市管理综合行政执法管辖权发生争议的", "由双方协商解决", "经协商不能达成一致的", "由市城市综合管理部门指定管辖或者直接管辖", .independent⟩
theorem rule_41f9608dc501_11 (e : Evidence) :
    ((review check_41f9608dc501_11 e).1 = .refer check_41f9608dc501_11.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_41f9608dc501_11.first = .yes) ∧
    ((review check_41f9608dc501_11 e).2 = .refer check_41f9608dc501_11.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_41f9608dc501_11.second = .yes ∧ additional check_41f9608dc501_11 e = .yes) :=
  review_iff check_41f9608dc501_11 e
set_option maxRecDepth 4096 in
example : tests check_41f9608dc501_11 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
