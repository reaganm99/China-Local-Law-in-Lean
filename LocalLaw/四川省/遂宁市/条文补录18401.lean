import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第十三条（节选）　业主委员会应当对业主大会会议、业主委员会会议、物业服务合同签订等重要事项如实记录，
首项明确行为的履行义务
-/
def check_8fcc0df56b5b_13 : Rule :=
  ⟨"本条适用范围与共同条件", "业主委员会", "", "对业主大会会议、业主委员会会议、物业服务合同签订等重要事项如实记录", .duty⟩
theorem rule_8fcc0df56b5b_13 (e : Evidence) :
    review check_8fcc0df56b5b_13 e = outcome check_8fcc0df56b5b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fcc0df56b5b_13.context = .yes ∧ e.party check_8fcc0df56b5b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fcc0df56b5b_13.action = .yes ∧ qualification check_8fcc0df56b5b_13 e = .yes :=
  review_iff check_8fcc0df56b5b_13 e
example : tests check_8fcc0df56b5b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第二十三条（节选）　观音湖保护范围内应当严格控制使用化肥和农药，
首项明确行为的履行义务
-/
def check_9e0923b58264_23 : Rule :=
  ⟨"观音湖保护范围内", "本分句依上下文确定的适用主体", "严格", "控制使用化肥和农药", .duty⟩
theorem rule_9e0923b58264_23 (e : Evidence) :
    review check_9e0923b58264_23 e = outcome check_9e0923b58264_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e0923b58264_23.context = .yes ∧ e.party check_9e0923b58264_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e0923b58264_23.action = .yes ∧ qualification check_9e0923b58264_23 e = .yes :=
  review_iff check_9e0923b58264_23 e
example : tests check_9e0923b58264_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第十三条（节选）　集中式饮用水水源保护区划定后，市、县（市、区）人民政府应当组织生态环境、水行政、公安、交通运输等部门，
首项明确行为的履行义务
-/
def check_8b097fe53623_13 : Rule :=
  ⟨"集中式饮用水水源保护区划定后", "市、县（市、区）人民政府", "", "组织生态环境、水行政、公安、交通运输等部门", .duty⟩
theorem rule_8b097fe53623_13 (e : Evidence) :
    review check_8b097fe53623_13 e = outcome check_8b097fe53623_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b097fe53623_13.context = .yes ∧ e.party check_8b097fe53623_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b097fe53623_13.action = .yes ∧ qualification check_8b097fe53623_13 e = .yes :=
  review_iff check_8b097fe53623_13 e
example : tests check_8b097fe53623_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
