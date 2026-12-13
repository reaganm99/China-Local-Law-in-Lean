import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第二十三条（节选）　市、县（市、区）精神文明建设指导委员会及其工作机构应当深化文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动。
主语或事项与履行记录
-/
def check_124ce75c09d8_23 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会及其工作机构", .subject, "应当深化文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_124ce75c09d8_23 (e : Evidence) :
    review check_124ce75c09d8_23 e = .supports ↔ e.scope check_124ce75c09d8_23.lead = .yes ∧
      e.subject check_124ce75c09d8_23.lead = .yes ∧ frameMatches check_124ce75c09d8_23 e = .yes ∧ e.excepted = .no ∧
      found check_124ce75c09d8_23 e true = true ∧ found check_124ce75c09d8_23 e false = false :=
  support_iff check_124ce75c09d8_23 e
example : tests check_124ce75c09d8_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第二十条（节选）　县城北部、南部和九甲片区农田作为昌宁田园城市景观风貌的重要组成部分，应当永久保护。
主语或事项与履行记录
-/
def check_d7ca7bd1ef78_20 : Rule :=
  ⟨"县城北部、南部和九甲片区农田作为昌宁田园城市景观风貌的重要组成部分，", .subject, "应当永久保护"⟩
theorem rule_d7ca7bd1ef78_20 (e : Evidence) :
    review check_d7ca7bd1ef78_20 e = .supports ↔ e.scope check_d7ca7bd1ef78_20.lead = .yes ∧
      e.subject check_d7ca7bd1ef78_20.lead = .yes ∧ frameMatches check_d7ca7bd1ef78_20 e = .yes ∧ e.excepted = .no ∧
      found check_d7ca7bd1ef78_20 e true = true ∧ found check_d7ca7bd1ef78_20 e false = false :=
  support_iff check_d7ca7bd1ef78_20 e
example : tests check_d7ca7bd1ef78_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
