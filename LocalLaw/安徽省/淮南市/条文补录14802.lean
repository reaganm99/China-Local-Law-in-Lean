import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第六条（节选）　广播、电视、报刊等新闻媒体，应当积极宣传见义勇为人员的先进事迹。
主语或事项与履行记录
-/
def check_9043f43d9c55_6 : Rule :=
  ⟨"广播、电视、报刊等新闻媒体，", .subject, "应当积极宣传见义勇为人员的先进事迹"⟩
theorem rule_9043f43d9c55_6 (e : Evidence) :
    review check_9043f43d9c55_6 e = .supports ↔ e.scope check_9043f43d9c55_6.lead = .yes ∧
      e.subject check_9043f43d9c55_6.lead = .yes ∧ frameMatches check_9043f43d9c55_6 e = .yes ∧ e.excepted = .no ∧
      found check_9043f43d9c55_6 e true = true ∧ found check_9043f43d9c55_6 e false = false :=
  support_iff check_9043f43d9c55_6 e
example : tests check_9043f43d9c55_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
