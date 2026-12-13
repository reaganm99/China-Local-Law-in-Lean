import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第十二条（节选）　经营高危险性的体育项目，应当配备必要的体育技术人员、应急救护人员和救护设施。
明确要求的主语或事项与履行记录
-/
def check_70f79fc066e5_12 : Rule :=
  ⟨"经营高危险性的体育项目，", .subject, "应当配备必要的体育技术人员、应急救护人员和救护设施"⟩
theorem rule_70f79fc066e5_12 (e : Evidence) :
    review check_70f79fc066e5_12 e = .supports ↔ e.scope check_70f79fc066e5_12.lead = .yes ∧
      e.subject check_70f79fc066e5_12.lead = .yes ∧ frameMatches check_70f79fc066e5_12 e = .yes ∧ e.excepted = .no ∧
      found check_70f79fc066e5_12 e true = true ∧ found check_70f79fc066e5_12 e false = false :=
  support_iff check_70f79fc066e5_12 e
example : tests check_70f79fc066e5_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第十四条（节选）　城市排水管网覆盖范围以外达到规模要求的用水排水户应当自建污水处理设施。
明确要求的主语或事项与履行记录
-/
def check_c71cad8116bb_14 : Rule :=
  ⟨"城市排水管网覆盖范围以外达到规模要求的用水排水户", .subject, "应当自建污水处理设施"⟩
theorem rule_c71cad8116bb_14 (e : Evidence) :
    review check_c71cad8116bb_14 e = .supports ↔ e.scope check_c71cad8116bb_14.lead = .yes ∧
      e.subject check_c71cad8116bb_14.lead = .yes ∧ frameMatches check_c71cad8116bb_14 e = .yes ∧ e.excepted = .no ∧
      found check_c71cad8116bb_14 e true = true ∧ found check_c71cad8116bb_14 e false = false :=
  support_iff check_c71cad8116bb_14 e
example : tests check_c71cad8116bb_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第十一条（节选）　对于地质灾害易发地区、水土流失严重的山地丘陵地区、人畜用水严重短缺地区等不适宜人居地方的村庄和农户，应当选择交通方便、自然环境适宜居住、有利于生产生活的地方，按照规划的要求，有计划地实施搬迁，集中建设新村或者迁入其他村庄。
明确要求的主语或事项与履行记录
-/
def check_d93acc19c5bc_11 : Rule :=
  ⟨"对于地质灾害易发地区、水土流失严重的山地丘陵地区、人畜用水严重短缺地区等不适宜人居地方的村庄和农户，", .subject, "应当选择交通方便、自然环境适宜居住、有利于生产生活的地方，按照规划的要求，有计划地实施搬迁，集中建设新村或者迁入其他村庄"⟩
theorem rule_d93acc19c5bc_11 (e : Evidence) :
    review check_d93acc19c5bc_11 e = .supports ↔ e.scope check_d93acc19c5bc_11.lead = .yes ∧
      e.subject check_d93acc19c5bc_11.lead = .yes ∧ frameMatches check_d93acc19c5bc_11 e = .yes ∧ e.excepted = .no ∧
      found check_d93acc19c5bc_11 e true = true ∧ found check_d93acc19c5bc_11 e false = false :=
  support_iff check_d93acc19c5bc_11 e
example : tests check_d93acc19c5bc_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
