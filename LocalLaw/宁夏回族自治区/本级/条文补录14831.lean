import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第三十条（节选）　经营者的合法权益受到不正当竞争行为侵害时，有权向监督检查部门投诉，监督检查部门收到当事人的投诉后，应当在十日内作出受理或者不受理的决定，并书面通知当事人。
后续时点下的义务记录
-/
def check_3d6bc906a97c_30 : Rule :=
  ⟨"经营者的合法权益受到不正当竞争行为侵害时，有权向监督检查部门投诉，监督检查部门收到当事人的投诉后", "", "在十日内作出受理或者不受理的决定，并书面通知当事人", .after, .duty⟩
theorem rule_3d6bc906a97c_30 (e : Evidence) :
    review check_3d6bc906a97c_30 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_3d6bc906a97c_30.condition = .yes ∧
      e.sameSubject check_3d6bc906a97c_30.subject = .yes ∧ stageFact check_3d6bc906a97c_30 e = .yes ∧
      e.occurrence check_3d6bc906a97c_30.action = .yes :=
  positive_iff check_3d6bc906a97c_30 e
example : tests check_3d6bc906a97c_30 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第十九条（节选）　离休、退休、退职的归侨、侨眷职工出境定居后，应当每年向原工作单位提供由我国驻外国的外交代表机关、领事机关出具的或者当地公证机关出具的经我国驻外国的外交代表机关、领事机关认证的本人生存证明，其养老金、离休金、退休金、退职金继续发放。
后续时点下的义务记录
-/
def check_a65552261a7d_19 : Rule :=
  ⟨"离休、退休、退职的归侨、侨眷职工出境定居后", "", "每年向原工作单位提供由我国驻外国的外交代表机关、领事机关出具的或者当地公证机关出具的经我国驻外国的外交代表机关、领事机关认证的本人生存证明，其养老金、离休金、退休金、退职金继续发放", .after, .duty⟩
theorem rule_a65552261a7d_19 (e : Evidence) :
    review check_a65552261a7d_19 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_a65552261a7d_19.condition = .yes ∧
      e.sameSubject check_a65552261a7d_19.subject = .yes ∧ stageFact check_a65552261a7d_19 e = .yes ∧
      e.occurrence check_a65552261a7d_19.action = .yes :=
  positive_iff check_a65552261a7d_19 e
example : tests check_a65552261a7d_19 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

end LocalLaw.Supplement
