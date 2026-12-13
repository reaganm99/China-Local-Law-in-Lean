import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第九条（节选）　具备条件的城市道路，应当规划和建设公共交通专用道、港湾式公共交通停靠站台。
主语或事项与履行记录
-/
def check_64044345efd6_9 : Rule :=
  ⟨"具备条件的城市道路，", .subject, "应当规划和建设公共交通专用道、港湾式公共交通停靠站台"⟩
theorem rule_64044345efd6_9 (e : Evidence) :
    review check_64044345efd6_9 e = .supports ↔ e.scope check_64044345efd6_9.lead = .yes ∧
      e.subject check_64044345efd6_9.lead = .yes ∧ frameMatches check_64044345efd6_9 e = .yes ∧ e.excepted = .no ∧
      found check_64044345efd6_9 e true = true ∧ found check_64044345efd6_9 e false = false :=
  support_iff check_64044345efd6_9 e
example : tests check_64044345efd6_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第十五条（节选）　制定、调整立法规划和立法计划，在通过前应当报经自治区人民代表大会常务委员会主任会议同意。
主语或事项与履行记录
-/
def check_220289818c48_15 : Rule :=
  ⟨"制定、调整立法规划和立法计划，在通过前", .subject, "应当报经自治区人民代表大会常务委员会主任会议同意"⟩
theorem rule_220289818c48_15 (e : Evidence) :
    review check_220289818c48_15 e = .supports ↔ e.scope check_220289818c48_15.lead = .yes ∧
      e.subject check_220289818c48_15.lead = .yes ∧ frameMatches check_220289818c48_15 e = .yes ∧ e.excepted = .no ∧
      found check_220289818c48_15 e true = true ∧ found check_220289818c48_15 e false = false :=
  support_iff check_220289818c48_15 e
example : tests check_220289818c48_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第四十五条（节选）　在审议法规案的过程中，专门委员会对法规案的重要意见，应当以书面形式向主任会议报告。
主语或事项与履行记录
-/
def check_220289818c48_45 : Rule :=
  ⟨"在审议法规案的过程中，专门委员会对法规案的重要意见，", .subject, "应当以书面形式向主任会议报告"⟩
theorem rule_220289818c48_45 (e : Evidence) :
    review check_220289818c48_45 e = .supports ↔ e.scope check_220289818c48_45.lead = .yes ∧
      e.subject check_220289818c48_45.lead = .yes ∧ frameMatches check_220289818c48_45 e = .yes ∧ e.excepted = .no ∧
      found check_220289818c48_45 e true = true ∧ found check_220289818c48_45 e false = false :=
  support_iff check_220289818c48_45 e
example : tests check_220289818c48_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
