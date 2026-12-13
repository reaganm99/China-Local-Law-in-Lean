import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，提高议事质量和效率。
主语或事项与履行记录
-/
def check_f49b044c4245_5 : Rule :=
  ⟨"常务委员会举行会议，", .subject, "应当合理安排会期、议程和日程，提高议事质量和效率"⟩
theorem rule_f49b044c4245_5 (e : Evidence) :
    review check_f49b044c4245_5 e = .supports ↔ e.scope check_f49b044c4245_5.lead = .yes ∧
      e.subject check_f49b044c4245_5.lead = .yes ∧ frameMatches check_f49b044c4245_5 e = .yes ∧ e.excepted = .no ∧
      found check_f49b044c4245_5 e true = true ∧ found check_f49b044c4245_5 e false = false :=
  support_iff check_f49b044c4245_5 e
example : tests check_f49b044c4245_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第二十二条（节选）　向常务委员会提出的议案，应当在常务委员会会议举行的二十日前送交常务委员会办事机构。
主语或事项与履行记录
-/
def check_f49b044c4245_22 : Rule :=
  ⟨"向常务委员会提出的议案，", .subject, "应当在常务委员会会议举行的二十日前送交常务委员会办事机构"⟩
theorem rule_f49b044c4245_22 (e : Evidence) :
    review check_f49b044c4245_22 e = .supports ↔ e.scope check_f49b044c4245_22.lead = .yes ∧
      e.subject check_f49b044c4245_22.lead = .yes ∧ frameMatches check_f49b044c4245_22 e = .yes ∧ e.excepted = .no ∧
      found check_f49b044c4245_22 e true = true ∧ found check_f49b044c4245_22 e false = false :=
  support_iff check_f49b044c4245_22 e
example : tests check_f49b044c4245_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第二十五条（节选）　鼓励依托古城遗址举办体现中华文化、民族团结进步、民俗风情的文旅活动，活动举办者应当遵守文物保护有关法律法规，依法办理手续。
主语或事项与履行记录
-/
def check_3c7bcf4807aa_25 : Rule :=
  ⟨"鼓励依托古城遗址举办体现中华文化、民族团结进步、民俗风情的文旅活动，活动举办者", .subject, "应当遵守文物保护有关法律法规，依法办理手续"⟩
theorem rule_3c7bcf4807aa_25 (e : Evidence) :
    review check_3c7bcf4807aa_25 e = .supports ↔ e.scope check_3c7bcf4807aa_25.lead = .yes ∧
      e.subject check_3c7bcf4807aa_25.lead = .yes ∧ frameMatches check_3c7bcf4807aa_25 e = .yes ∧ e.excepted = .no ∧
      found check_3c7bcf4807aa_25 e true = true ∧ found check_3c7bcf4807aa_25 e false = false :=
  support_iff check_3c7bcf4807aa_25 e
example : tests check_3c7bcf4807aa_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
