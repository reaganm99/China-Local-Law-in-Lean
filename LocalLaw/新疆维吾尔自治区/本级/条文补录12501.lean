import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第五十六条（节选）　代表要求在自治区人民代表大会全体会议上发言的，应当在会前向大会秘书处报名，由大会执行主席安排发言顺序；代表临时要求发言的，经大会执行主席许可，始得发言。
两处明示条件及对应事项核对
-/
def check_f8fbae7d799a_56 : Rule :=
  ⟨"代表要求在自治区人民代表大会全体会议上发言的", "应当在会前向大会秘书处报名，由大会执行主席安排发言顺序", "代表临时要求发言的", "经大会执行主席许可，始得发言", .independent⟩
theorem rule_f8fbae7d799a_56 (e : Evidence) :
    ((review check_f8fbae7d799a_56 e).1 = .refer check_f8fbae7d799a_56.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f8fbae7d799a_56.first = .yes) ∧
    ((review check_f8fbae7d799a_56 e).2 = .refer check_f8fbae7d799a_56.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f8fbae7d799a_56.second = .yes ∧ additional check_f8fbae7d799a_56 e = .yes) :=
  review_iff check_f8fbae7d799a_56 e
set_option maxRecDepth 4096 in
example : tests check_f8fbae7d799a_56 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
