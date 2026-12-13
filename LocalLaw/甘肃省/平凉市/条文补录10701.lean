import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第二十三条（节选）　市、县（市、区）精神文明建设牵头协调部门在开展精神文明建设先进典型评选表彰活动中，应当将文明行为相关要求作为评选推荐条件，对文明行为促进工作进行文明程度指数测评。
主语或事项与履行记录
-/
def check_b9227ab85a19_23 : Rule :=
  ⟨"市、县（市、区）精神文明建设牵头协调部门在开展精神文明建设先进典型评选表彰活动中，", .subject, "应当将文明行为相关要求作为评选推荐条件，对文明行为促进工作进行文明程度指数测评"⟩
theorem rule_b9227ab85a19_23 (e : Evidence) :
    review check_b9227ab85a19_23 e = .supports ↔ e.scope check_b9227ab85a19_23.lead = .yes ∧
      e.subject check_b9227ab85a19_23.lead = .yes ∧ frameMatches check_b9227ab85a19_23 e = .yes ∧ e.excepted = .no ∧
      found check_b9227ab85a19_23 e true = true ∧ found check_b9227ab85a19_23 e false = false :=
  support_iff check_b9227ab85a19_23 e
example : tests check_b9227ab85a19_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
