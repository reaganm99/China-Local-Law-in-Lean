import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门应当公布惠企政策清单，主动向企业精准推送惠企政策。
主语或事项与履行记录
-/
def check_04431e27f7f3_11 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", .subject, "应当公布惠企政策清单，主动向企业精准推送惠企政策"⟩
theorem rule_04431e27f7f3_11 (e : Evidence) :
    review check_04431e27f7f3_11 e = .supports ↔ e.scope check_04431e27f7f3_11.lead = .yes ∧
      e.subject check_04431e27f7f3_11.lead = .yes ∧ frameMatches check_04431e27f7f3_11 e = .yes ∧ e.excepted = .no ∧
      found check_04431e27f7f3_11 e true = true ∧ found check_04431e27f7f3_11 e false = false :=
  support_iff check_04431e27f7f3_11 e
example : tests check_04431e27f7f3_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第二十二条（节选）　犬只应当佩戴口嚼或者嘴套。
主语或事项与履行记录
-/
def check_556298360920_22 : Rule :=
  ⟨"犬只", .subject, "应当佩戴口嚼或者嘴套"⟩
theorem rule_556298360920_22 (e : Evidence) :
    review check_556298360920_22 e = .supports ↔ e.scope check_556298360920_22.lead = .yes ∧
      e.subject check_556298360920_22.lead = .yes ∧ frameMatches check_556298360920_22 e = .yes ∧ e.excepted = .no ∧
      found check_556298360920_22 e true = true ∧ found check_556298360920_22 e false = false :=
  support_iff check_556298360920_22 e
example : tests check_556298360920_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
