import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第十五条（节选）　城乡规划区内新建、改建、扩建的建设工程项目应当同步规划建设道路、管线、应急避难场所、停车场（库）、消防、绿化、给排水、公厕、环卫、公交车（出租车）站点、无障碍、道路交通等设施和标志。
明确要求的主语或事项与履行记录
-/
def check_64ed5c446ae3_15 : Rule :=
  ⟨"城乡规划区内新建、改建、扩建的建设工程项目", .subject, "应当同步规划建设道路、管线、应急避难场所、停车场（库）、消防、绿化、给排水、公厕、环卫、公交车（出租车）站点、无障碍、道路交通等设施和标志"⟩
theorem rule_64ed5c446ae3_15 (e : Evidence) :
    review check_64ed5c446ae3_15 e = .supports ↔ e.scope check_64ed5c446ae3_15.lead = .yes ∧
      e.subject check_64ed5c446ae3_15.lead = .yes ∧ frameMatches check_64ed5c446ae3_15 e = .yes ∧ e.excepted = .no ∧
      found check_64ed5c446ae3_15 e true = true ∧ found check_64ed5c446ae3_15 e false = false :=
  support_iff check_64ed5c446ae3_15 e
example : tests check_64ed5c446ae3_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
