import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当将传统村落纳入本级旅游发展规划和乡村旅游规划，支持传统村落参与乡村旅游品牌认定。
主语或事项与履行记录
-/
def check_7902e4e621f0_28 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当将传统村落纳入本级旅游发展规划和乡村旅游规划，支持传统村落参与乡村旅游品牌认定"⟩
theorem rule_7902e4e621f0_28 (e : Evidence) :
    review check_7902e4e621f0_28 e = .supports ↔ e.scope check_7902e4e621f0_28.lead = .yes ∧
      e.subject check_7902e4e621f0_28.lead = .yes ∧ frameMatches check_7902e4e621f0_28 e = .yes ∧ e.excepted = .no ∧
      found check_7902e4e621f0_28 e true = true ∧ found check_7902e4e621f0_28 e false = false :=
  support_iff check_7902e4e621f0_28 e
example : tests check_7902e4e621f0_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第九条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_e412f7978218_9 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量"⟩
theorem rule_e412f7978218_9 (e : Evidence) :
    review check_e412f7978218_9 e = .supports ↔ e.scope check_e412f7978218_9.lead = .yes ∧
      e.subject check_e412f7978218_9.lead = .yes ∧ frameMatches check_e412f7978218_9 e = .yes ∧ e.excepted = .no ∧
      found check_e412f7978218_9 e true = true ∧ found check_e412f7978218_9 e false = false :=
  support_iff check_e412f7978218_9 e
example : tests check_e412f7978218_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第十八条（节选）　市、县（市、区）人民政府应当为具有本市户籍的高龄老年人提供高龄补贴。
主语或事项与履行记录
-/
def check_30d928cca349_18 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当为具有本市户籍的高龄老年人提供高龄补贴"⟩
theorem rule_30d928cca349_18 (e : Evidence) :
    review check_30d928cca349_18 e = .supports ↔ e.scope check_30d928cca349_18.lead = .yes ∧
      e.subject check_30d928cca349_18.lead = .yes ∧ frameMatches check_30d928cca349_18 e = .yes ∧ e.excepted = .no ∧
      found check_30d928cca349_18 e true = true ∧ found check_30d928cca349_18 e false = false :=
  support_iff check_30d928cca349_18 e
example : tests check_30d928cca349_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
