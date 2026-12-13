import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第七条（节选）　建立科技特派员工作报告制度，市、县（市、区）人民政府应当每五年向本级人民代表大会常务委员会报告科技特派员工作情况。
主语或事项与履行记录
-/
def check_1337f75b0e61_7 : Rule :=
  ⟨"建立科技特派员工作报告制度，市、县（市、区）人民政府", .subject, "应当每五年向本级人民代表大会常务委员会报告科技特派员工作情况"⟩
theorem rule_1337f75b0e61_7 (e : Evidence) :
    review check_1337f75b0e61_7 e = .supports ↔ e.scope check_1337f75b0e61_7.lead = .yes ∧
      e.subject check_1337f75b0e61_7.lead = .yes ∧ frameMatches check_1337f75b0e61_7 e = .yes ∧ e.excepted = .no ∧
      found check_1337f75b0e61_7 e true = true ∧ found check_1337f75b0e61_7 e false = false :=
  support_iff check_1337f75b0e61_7 e
example : tests check_1337f75b0e61_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
