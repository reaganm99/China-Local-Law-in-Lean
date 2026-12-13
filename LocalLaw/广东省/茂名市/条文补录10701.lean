import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第二十九条（节选）　市、区（县级市）精神文明建设委员会应当整合各级各类公共服务资源，加强文明实践志愿者队伍建设，积极探索推动文明实践积分超市等项目建设，推进新时代文明实践中心（所、站）建设。
主语或事项与履行记录
-/
def check_210403cce665_29 : Rule :=
  ⟨"市、区（县级市）精神文明建设委员会", .subject, "应当整合各级各类公共服务资源，加强文明实践志愿者队伍建设，积极探索推动文明实践积分超市等项目建设，推进新时代文明实践中心（所、站）建设"⟩
theorem rule_210403cce665_29 (e : Evidence) :
    review check_210403cce665_29 e = .supports ↔ e.scope check_210403cce665_29.lead = .yes ∧
      e.subject check_210403cce665_29.lead = .yes ∧ frameMatches check_210403cce665_29 e = .yes ∧ e.excepted = .no ∧
      found check_210403cce665_29 e true = true ∧ found check_210403cce665_29 e false = false :=
  support_iff check_210403cce665_29 e
example : tests check_210403cce665_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第十八条（节选）　设备应当由专人负责管理，定期维护和保养，使其处于良好状态，确保正常使用。
主语或事项与履行记录
-/
def check_5b644322a57e_18 : Rule :=
  ⟨"设备", .subject, "应当由专人负责管理，定期维护和保养，使其处于良好状态，确保正常使用"⟩
theorem rule_5b644322a57e_18 (e : Evidence) :
    review check_5b644322a57e_18 e = .supports ↔ e.scope check_5b644322a57e_18.lead = .yes ∧
      e.subject check_5b644322a57e_18.lead = .yes ∧ frameMatches check_5b644322a57e_18 e = .yes ∧ e.excepted = .no ∧
      found check_5b644322a57e_18 e true = true ∧ found check_5b644322a57e_18 e false = false :=
  support_iff check_5b644322a57e_18 e
example : tests check_5b644322a57e_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
