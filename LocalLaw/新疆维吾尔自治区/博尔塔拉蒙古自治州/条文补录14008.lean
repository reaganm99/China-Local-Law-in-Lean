import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第三十九条（节选）　质询案以口头答复的，应当由受质询机关的主要负责人到会答复；质询案以书面答复的，应当由受质询机关的主要负责人签署，并由主任会议决定印发常务委员会会议或者提出质询案的常务委员会组成人员。
两处明示条件及对应事项核对
-/
def check_f49b044c4245_39 : Rule :=
  ⟨"质询案以口头答复的", "应当由受质询机关的主要负责人到会答复", "质询案以书面答复的", "应当由受质询机关的主要负责人签署，并由主任会议决定印发常务委员会会议或者提出质询案的常务委员会组成人员", .independent⟩
theorem rule_f49b044c4245_39 (e : Evidence) :
    ((review check_f49b044c4245_39 e).1 = .refer check_f49b044c4245_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f49b044c4245_39.first = .yes) ∧
    ((review check_f49b044c4245_39 e).2 = .refer check_f49b044c4245_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f49b044c4245_39.second = .yes ∧ additional check_f49b044c4245_39 e = .yes) :=
  review_iff check_f49b044c4245_39 e
set_option maxRecDepth 4096 in
example : tests check_f49b044c4245_39 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
