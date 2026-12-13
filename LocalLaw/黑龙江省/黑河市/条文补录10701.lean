import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第十六条（节选）　婚丧喜庆、朋友和家庭聚会等用餐的组织者，应当理性消费，按照用餐需求适度备餐、点餐，自觉抵制铺张浪费和攀比摆阔等行为。
主语或事项与履行记录
-/
def check_4bab1cb1801d_16 : Rule :=
  ⟨"婚丧喜庆、朋友和家庭聚会等用餐的组织者，", .subject, "应当理性消费，按照用餐需求适度备餐、点餐，自觉抵制铺张浪费和攀比摆阔等行为"⟩
theorem rule_4bab1cb1801d_16 (e : Evidence) :
    review check_4bab1cb1801d_16 e = .supports ↔ e.scope check_4bab1cb1801d_16.lead = .yes ∧
      e.subject check_4bab1cb1801d_16.lead = .yes ∧ frameMatches check_4bab1cb1801d_16 e = .yes ∧ e.excepted = .no ∧
      found check_4bab1cb1801d_16 e true = true ∧ found check_4bab1cb1801d_16 e false = false :=
  support_iff check_4bab1cb1801d_16 e
example : tests check_4bab1cb1801d_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
