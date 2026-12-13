import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第十三条（节选）　养犬人应当具有完全民事行为能力，在本市内有固定住所。
主语或事项与履行记录
-/
def check_6274aa828133_13 : Rule :=
  ⟨"养犬人", .subject, "应当具有完全民事行为能力，在本市内有固定住所"⟩
theorem rule_6274aa828133_13 (e : Evidence) :
    review check_6274aa828133_13 e = .supports ↔ e.scope check_6274aa828133_13.lead = .yes ∧
      e.subject check_6274aa828133_13.lead = .yes ∧ frameMatches check_6274aa828133_13 e = .yes ∧ e.excepted = .no ∧
      found check_6274aa828133_13 e true = true ∧ found check_6274aa828133_13 e false = false :=
  support_iff check_6274aa828133_13 e
example : tests check_6274aa828133_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第九条（节选）　编制或者修改详细规划以及道路、绿地、水系、排水防涝等相关专项规划，应当与海绵城市专项规划相衔接。
主语或事项与履行记录
-/
def check_1c53010df2f2_9 : Rule :=
  ⟨"编制或者修改详细规划以及道路、绿地、水系、排水防涝等相关专项规划，", .subject, "应当与海绵城市专项规划相衔接"⟩
theorem rule_1c53010df2f2_9 (e : Evidence) :
    review check_1c53010df2f2_9 e = .supports ↔ e.scope check_1c53010df2f2_9.lead = .yes ∧
      e.subject check_1c53010df2f2_9.lead = .yes ∧ frameMatches check_1c53010df2f2_9 e = .yes ∧ e.excepted = .no ∧
      found check_1c53010df2f2_9 e true = true ∧ found check_1c53010df2f2_9 e false = false :=
  support_iff check_1c53010df2f2_9 e
example : tests check_1c53010df2f2_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
