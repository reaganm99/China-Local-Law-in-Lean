import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
原文节选
第十八条（节选）　对自然资源和人文资源进行生态旅游利用，应当符合生态保护红线、环境质量底线、资源利用上线和生态环境准入清单要求，符合文化和旅游发展规划，评估资源承载力，合理控制利用强度和产业规模，维持资源利用的可持续性。
主语或事项与履行记录
-/
def check_767f05af29a5_18 : Rule :=
  ⟨"对自然资源和人文资源进行生态旅游利用，", .subject, "应当符合生态保护红线、环境质量底线、资源利用上线和生态环境准入清单要求，符合文化和旅游发展规划，评估资源承载力，合理控制利用强度和产业规模，维持资源利用的可持续性"⟩
theorem rule_767f05af29a5_18 (e : Evidence) :
    review check_767f05af29a5_18 e = .supports ↔ e.scope check_767f05af29a5_18.lead = .yes ∧
      e.subject check_767f05af29a5_18.lead = .yes ∧ frameMatches check_767f05af29a5_18 e = .yes ∧ e.excepted = .no ∧
      found check_767f05af29a5_18 e true = true ∧ found check_767f05af29a5_18 e false = false :=
  support_iff check_767f05af29a5_18 e
example : tests check_767f05af29a5_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第二十一条（节选）　城镇道路范围内的管线、箱体、杆柱、井具、照明等市政设施，应当符合城镇规划和城镇容貌要求，保证公共安全。
主语或事项与履行记录
-/
def check_925c3ed63582_21 : Rule :=
  ⟨"城镇道路范围内的管线、箱体、杆柱、井具、照明等市政设施，", .subject, "应当符合城镇规划和城镇容貌要求，保证公共安全"⟩
theorem rule_925c3ed63582_21 (e : Evidence) :
    review check_925c3ed63582_21 e = .supports ↔ e.scope check_925c3ed63582_21.lead = .yes ∧
      e.subject check_925c3ed63582_21.lead = .yes ∧ frameMatches check_925c3ed63582_21 e = .yes ∧ e.excepted = .no ∧
      found check_925c3ed63582_21 e true = true ∧ found check_925c3ed63582_21 e false = false :=
  support_iff check_925c3ed63582_21 e
example : tests check_925c3ed63582_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第三十九条（节选）　州、县（市）人民政府在新区建设、旧城改造和市政基础设施建设时，应当落实海绵城市建设理念，因地制宜配套建设再生水利用设施，提高雨水资源利用率。
办理场合与履行记录
-/
def check_5548bee23828_39 : Rule :=
  ⟨"州、县（市）人民政府在新区建设、旧城改造和市政基础设施建设时，", .event, "应当落实海绵城市建设理念，因地制宜配套建设再生水利用设施，提高雨水资源利用率"⟩
theorem rule_5548bee23828_39 (e : Evidence) :
    review check_5548bee23828_39 e = .supports ↔ e.scope check_5548bee23828_39.lead = .yes ∧
      e.subject check_5548bee23828_39.lead = .yes ∧ frameMatches check_5548bee23828_39 e = .yes ∧ e.excepted = .no ∧
      found check_5548bee23828_39 e true = true ∧ found check_5548bee23828_39 e false = false :=
  support_iff check_5548bee23828_39 e
example : tests check_5548bee23828_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第八条（节选）　对无法实施原址保护的石刻文物，应当依法迁移至州博物馆收藏。
主语或事项与履行记录
-/
def check_1d3a9db63382_8 : Rule :=
  ⟨"对无法实施原址保护的石刻文物，", .subject, "应当依法迁移至州博物馆收藏"⟩
theorem rule_1d3a9db63382_8 (e : Evidence) :
    review check_1d3a9db63382_8 e = .supports ↔ e.scope check_1d3a9db63382_8.lead = .yes ∧
      e.subject check_1d3a9db63382_8.lead = .yes ∧ frameMatches check_1d3a9db63382_8 e = .yes ∧ e.excepted = .no ∧
      found check_1d3a9db63382_8 e true = true ∧ found check_1d3a9db63382_8 e false = false :=
  support_iff check_1d3a9db63382_8 e
example : tests check_1d3a9db63382_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
