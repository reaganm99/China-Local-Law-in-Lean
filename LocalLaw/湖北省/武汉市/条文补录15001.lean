import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第十一条（节选）　风景区总体规划应当根据保护风景区整体风貌和生态环境的需要，在风景区周围划定一定范围的控制地带作为外围协调区，控制周边用地建设项目对风景区的影响。
主语或事项与履行记录
-/
def check_423e666bec29_11 : Rule :=
  ⟨"风景区总体规划", .subject, "应当根据保护风景区整体风貌和生态环境的需要，在风景区周围划定一定范围的控制地带作为外围协调区，控制周边用地建设项目对风景区的影响"⟩
theorem rule_423e666bec29_11 (e : Evidence) :
    review check_423e666bec29_11 e = .supports ↔ e.scope check_423e666bec29_11.lead = .yes ∧
      e.subject check_423e666bec29_11.lead = .yes ∧ frameMatches check_423e666bec29_11 e = .yes ∧ e.excepted = .no ∧
      found check_423e666bec29_11 e true = true ∧ found check_423e666bec29_11 e false = false :=
  support_iff check_423e666bec29_11 e
example : tests check_423e666bec29_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
