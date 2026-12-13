import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第三条（节选）　企业技术改造应当以企业为主体，坚持市场主导、政府引导、数智融合、绿色低碳、创新发展，改造传统产业，发展壮大新兴产业，提升产业发展质量和效益。
主语或事项与履行记录
-/
def check_0d83127593f6_3 : Rule :=
  ⟨"企业技术改造", .subject, "应当以企业为主体，坚持市场主导、政府引导、数智融合、绿色低碳、创新发展，改造传统产业，发展壮大新兴产业，提升产业发展质量和效益"⟩
theorem rule_0d83127593f6_3 (e : Evidence) :
    review check_0d83127593f6_3 e = .supports ↔ e.scope check_0d83127593f6_3.lead = .yes ∧
      e.subject check_0d83127593f6_3.lead = .yes ∧ frameMatches check_0d83127593f6_3 e = .yes ∧ e.excepted = .no ∧
      found check_0d83127593f6_3 e true = true ∧ found check_0d83127593f6_3 e false = false :=
  support_iff check_0d83127593f6_3 e
example : tests check_0d83127593f6_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第三十五条（节选）　对符合本市产业发展规划的项目、企业，市、区（市）人民政府应当在人才、住房、员工落户、家属随迁、子女入学等方面提供政策支持。
主语或事项与履行记录
-/
def check_41a42e14d482_35 : Rule :=
  ⟨"对符合本市产业发展规划的项目、企业，市、区（市）人民政府", .subject, "应当在人才、住房、员工落户、家属随迁、子女入学等方面提供政策支持"⟩
theorem rule_41a42e14d482_35 (e : Evidence) :
    review check_41a42e14d482_35 e = .supports ↔ e.scope check_41a42e14d482_35.lead = .yes ∧
      e.subject check_41a42e14d482_35.lead = .yes ∧ frameMatches check_41a42e14d482_35 e = .yes ∧ e.excepted = .no ∧
      found check_41a42e14d482_35 e true = true ∧ found check_41a42e14d482_35 e false = false :=
  support_iff check_41a42e14d482_35 e
example : tests check_41a42e14d482_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第四十三条（节选）　针对同一检查对象的多个检查事项，应当尽可能合并或者纳入跨部门联合抽查范围，提高跨部门、跨领域联合执法效能。
主语或事项与履行记录
-/
def check_41a42e14d482_43 : Rule :=
  ⟨"针对同一检查对象的多个检查事项，", .subject, "应当尽可能合并或者纳入跨部门联合抽查范围，提高跨部门、跨领域联合执法效能"⟩
theorem rule_41a42e14d482_43 (e : Evidence) :
    review check_41a42e14d482_43 e = .supports ↔ e.scope check_41a42e14d482_43.lead = .yes ∧
      e.subject check_41a42e14d482_43.lead = .yes ∧ frameMatches check_41a42e14d482_43 e = .yes ∧ e.excepted = .no ∧
      found check_41a42e14d482_43 e true = true ∧ found check_41a42e14d482_43 e false = false :=
  support_iff check_41a42e14d482_43 e
example : tests check_41a42e14d482_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第三十九条（节选）　区（市）人民政府、枣庄高新区管委会应当对辖区内的山体分别建立保护档案，明确山体保护责任人。
主语或事项与履行记录
-/
def check_0970d1bafc92_39 : Rule :=
  ⟨"区（市）人民政府、枣庄高新区管委会", .subject, "应当对辖区内的山体分别建立保护档案，明确山体保护责任人"⟩
theorem rule_0970d1bafc92_39 (e : Evidence) :
    review check_0970d1bafc92_39 e = .supports ↔ e.scope check_0970d1bafc92_39.lead = .yes ∧
      e.subject check_0970d1bafc92_39.lead = .yes ∧ frameMatches check_0970d1bafc92_39 e = .yes ∧ e.excepted = .no ∧
      found check_0970d1bafc92_39 e true = true ∧ found check_0970d1bafc92_39 e false = false :=
  support_iff check_0970d1bafc92_39 e
example : tests check_0970d1bafc92_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第十条（节选）　在燃气专项规划确定的管道燃气覆盖范围内，新建住宅以及其他需要使用燃气的建设项目，应当配套建设相应的管道燃气设施。
主语或事项与履行记录
-/
def check_82a418a2be96_10 : Rule :=
  ⟨"在燃气专项规划确定的管道燃气覆盖范围内，新建住宅以及其他需要使用燃气的建设项目，", .subject, "应当配套建设相应的管道燃气设施"⟩
theorem rule_82a418a2be96_10 (e : Evidence) :
    review check_82a418a2be96_10 e = .supports ↔ e.scope check_82a418a2be96_10.lead = .yes ∧
      e.subject check_82a418a2be96_10.lead = .yes ∧ frameMatches check_82a418a2be96_10 e = .yes ∧ e.excepted = .no ∧
      found check_82a418a2be96_10 e true = true ∧ found check_82a418a2be96_10 e false = false :=
  support_iff check_82a418a2be96_10 e
example : tests check_82a418a2be96_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
