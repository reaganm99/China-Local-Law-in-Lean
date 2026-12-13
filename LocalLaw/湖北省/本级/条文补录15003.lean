import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第十九条（节选）　开发利用旅游资源以及建设对旅游资源有影响的项目，应当严格执行旅游发展规划和专项规划，依法进行生态环境影响评价，制定旅游资源开发保护和恢复治理方案，实现可持续发展。
主语或事项与履行记录
-/
def check_f1ee77ccddae_19 : Rule :=
  ⟨"开发利用旅游资源以及建设对旅游资源有影响的项目，", .subject, "应当严格执行旅游发展规划和专项规划，依法进行生态环境影响评价，制定旅游资源开发保护和恢复治理方案，实现可持续发展"⟩
theorem rule_f1ee77ccddae_19 (e : Evidence) :
    review check_f1ee77ccddae_19 e = .supports ↔ e.scope check_f1ee77ccddae_19.lead = .yes ∧
      e.subject check_f1ee77ccddae_19.lead = .yes ∧ frameMatches check_f1ee77ccddae_19 e = .yes ∧ e.excepted = .no ∧
      found check_f1ee77ccddae_19 e true = true ∧ found check_f1ee77ccddae_19 e false = false :=
  support_iff check_f1ee77ccddae_19 e
example : tests check_f1ee77ccddae_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
