import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第七条（节选）　承接查验资料应当整理归档，并向县（市）住房和城乡建设行政主管部门备案，同时在物业管理区域内公示物业承接查验备案情况。
主语或事项与履行记录
-/
def check_e38925bb941b_7 : Rule :=
  ⟨"承接查验资料", .subject, "应当整理归档，并向县（市）住房和城乡建设行政主管部门备案，同时在物业管理区域内公示物业承接查验备案情况"⟩
theorem rule_e38925bb941b_7 (e : Evidence) :
    review check_e38925bb941b_7 e = .supports ↔ e.scope check_e38925bb941b_7.lead = .yes ∧
      e.subject check_e38925bb941b_7.lead = .yes ∧ frameMatches check_e38925bb941b_7 e = .yes ∧ e.excepted = .no ∧
      found check_e38925bb941b_7 e true = true ∧ found check_e38925bb941b_7 e false = false :=
  support_iff check_e38925bb941b_7 e
example : tests check_e38925bb941b_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第六条（节选）　边城历史文化名镇保护范围所在的社区和村（居）民委员会，应当引导村（居）民按照边城历史文化名镇保护管理要求，合理安排生产、生活。
主语或事项与履行记录
-/
def check_175780ba3bc3_6 : Rule :=
  ⟨"边城历史文化名镇保护范围所在的社区和村（居）民委员会，", .subject, "应当引导村（居）民按照边城历史文化名镇保护管理要求，合理安排生产、生活"⟩
theorem rule_175780ba3bc3_6 (e : Evidence) :
    review check_175780ba3bc3_6 e = .supports ↔ e.scope check_175780ba3bc3_6.lead = .yes ∧
      e.subject check_175780ba3bc3_6.lead = .yes ∧ frameMatches check_175780ba3bc3_6 e = .yes ∧ e.excepted = .no ∧
      found check_175780ba3bc3_6 e true = true ∧ found check_175780ba3bc3_6 e false = false :=
  support_iff check_175780ba3bc3_6 e
example : tests check_175780ba3bc3_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
