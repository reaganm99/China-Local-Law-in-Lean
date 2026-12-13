import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第二十五条（节选）　市、县（市、区）人民政府、园区管委会应加强海绵城市建设和管理的人才队伍建设，纳入各类人才培养、引进计划，支持教育机构、科研院校开设海绵城市建设管理课程，鼓励开展行业培训、技术交流活动。
单字义务词与主语或事项与履行记录
-/
def check_cf90b48eede3_25 : Rule :=
  ⟨"市、县（市、区）人民政府、园区管委会", .subject, "应加强海绵城市建设和管理的人才队伍建设，纳入各类人才培养、引进计划，支持教育机构、科研院校开设海绵城市建设管理课程，鼓励开展行业培训、技术交流活动"⟩
theorem rule_cf90b48eede3_25 (e : Evidence) :
    review check_cf90b48eede3_25 e = .supports ↔ e.scope check_cf90b48eede3_25.lead = .yes ∧
      e.subject check_cf90b48eede3_25.lead = .yes ∧ frameMatches check_cf90b48eede3_25 e = .yes ∧ e.excepted = .no ∧
      found check_cf90b48eede3_25 e true = true ∧ found check_cf90b48eede3_25 e false = false :=
  support_iff check_cf90b48eede3_25 e
example : tests check_cf90b48eede3_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
