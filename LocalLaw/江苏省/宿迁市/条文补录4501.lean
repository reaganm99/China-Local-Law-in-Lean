import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第八条（节选）　市、县商务部门应当会同自然资源和规划等部门，按照统一规划、合理布局、方便生活、利于交易的原则，编制农贸市场专项规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_713f456be461_8 : Rule := ⟨"市、县商务部门应当会同自然资源和规划等部门，按照统一规划、合理布局、方便生活、利于交易的原则，编制农贸市场专项规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_713f456be461_8 (e : Evidence) : review check_713f456be461_8 e = .met ↔ inOrder check_713f456be461_8 e :=
  ordered_iff check_713f456be461_8 e
example : tests check_713f456be461_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第八条（节选）　市、县住房和城乡建设部门应当会同自然资源和规划、水行政、交通运输等部门，编制海绵城市专项规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_2e2b94654fd9_8 : Rule := ⟨"市、县住房和城乡建设部门应当会同自然资源和规划、水行政、交通运输等部门，编制海绵城市专项规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_2e2b94654fd9_8 (e : Evidence) : review check_2e2b94654fd9_8 e = .met ↔ inOrder check_2e2b94654fd9_8 e :=
  ordered_iff check_2e2b94654fd9_8 e
example : tests check_2e2b94654fd9_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第十条（节选）　市、县（区）住房和城乡建设部门应当会同发展和改革、水行政、自然资源和规划、交通运输等部门，根据海绵城市专项规划，制定海绵城市建设年度计划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_2e2b94654fd9_10 : Rule := ⟨"市、县（区）住房和城乡建设部门应当会同发展和改革、水行政、自然资源和规划、交通运输等部门，根据海绵城市专项规划，制定海绵城市建设年度计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_2e2b94654fd9_10 (e : Evidence) : review check_2e2b94654fd9_10 e = .met ↔ inOrder check_2e2b94654fd9_10 e :=
  ordered_iff check_2e2b94654fd9_10 e
example : tests check_2e2b94654fd9_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第十二条（节选）　市、县（区）林业主管部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划、生态环境保护规划和上一级湿地保护规划，编制本行政区域的湿地保护规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_9c2b30aeec61_12 : Rule := ⟨"市、县（区）林业主管部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划、生态环境保护规划和上一级湿地保护规划，编制本行政区域的湿地保护规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_9c2b30aeec61_12 (e : Evidence) : review check_9c2b30aeec61_12 e = .met ↔ inOrder check_9c2b30aeec61_12 e :=
  ordered_iff check_9c2b30aeec61_12 e
example : tests check_9c2b30aeec61_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
