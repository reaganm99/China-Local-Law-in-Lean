import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第十五条（节选）　起草法规草案，应当深入调查研究，广泛听取意见，科学论证评估，遵循立法技术规范，提高法规草案质量。
主语或事项与履行记录
-/
def check_eda75d09a9c1_15 : Rule :=
  ⟨"起草法规草案，", .subject, "应当深入调查研究，广泛听取意见，科学论证评估，遵循立法技术规范，提高法规草案质量"⟩
theorem rule_eda75d09a9c1_15 (e : Evidence) :
    review check_eda75d09a9c1_15 e = .supports ↔ e.scope check_eda75d09a9c1_15.lead = .yes ∧
      e.subject check_eda75d09a9c1_15.lead = .yes ∧ frameMatches check_eda75d09a9c1_15 e = .yes ∧ e.excepted = .no ∧
      found check_eda75d09a9c1_15 e true = true ∧ found check_eda75d09a9c1_15 e false = false :=
  support_iff check_eda75d09a9c1_15 e
example : tests check_eda75d09a9c1_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第三十二条（节选）　企事业单位、机关团体的节日装饰、外体泛光，在法定节假日，应当按规定时间启闭。
主语或事项与履行记录
-/
def check_acb4bdf41d93_32 : Rule :=
  ⟨"企事业单位、机关团体的节日装饰、外体泛光，在法定节假日，", .subject, "应当按规定时间启闭"⟩
theorem rule_acb4bdf41d93_32 (e : Evidence) :
    review check_acb4bdf41d93_32 e = .supports ↔ e.scope check_acb4bdf41d93_32.lead = .yes ∧
      e.subject check_acb4bdf41d93_32.lead = .yes ∧ frameMatches check_acb4bdf41d93_32 e = .yes ∧ e.excepted = .no ∧
      found check_acb4bdf41d93_32 e true = true ∧ found check_acb4bdf41d93_32 e false = false :=
  support_iff check_acb4bdf41d93_32 e
example : tests check_acb4bdf41d93_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
