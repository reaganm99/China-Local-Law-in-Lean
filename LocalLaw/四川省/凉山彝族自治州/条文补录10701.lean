import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第八条（节选）　每年火把节当月为自治州民族团结进步宣传月，自治州各级人民政府每年应当确定主题，集中开展民族团结进步宣传教育活动。
主语或事项与履行记录
-/
def check_663943060dda_8 : Rule :=
  ⟨"每年火把节当月为自治州民族团结进步宣传月，自治州各级人民政府每年", .subject, "应当确定主题，集中开展民族团结进步宣传教育活动"⟩
theorem rule_663943060dda_8 (e : Evidence) :
    review check_663943060dda_8 e = .supports ↔ e.scope check_663943060dda_8.lead = .yes ∧
      e.subject check_663943060dda_8.lead = .yes ∧ frameMatches check_663943060dda_8 e = .yes ∧ e.excepted = .no ∧
      found check_663943060dda_8 e true = true ∧ found check_663943060dda_8 e false = false :=
  support_iff check_663943060dda_8 e
example : tests check_663943060dda_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第二十六条（节选）　自治州行政区域内的广播、影视、报刊、互联网等媒体，应当大力宣传报道民族团结进步工作，为全州民族团结进步事业营造良好舆论氛围。
主语或事项与履行记录
-/
def check_663943060dda_26 : Rule :=
  ⟨"自治州行政区域内的广播、影视、报刊、互联网等媒体，", .subject, "应当大力宣传报道民族团结进步工作，为全州民族团结进步事业营造良好舆论氛围"⟩
theorem rule_663943060dda_26 (e : Evidence) :
    review check_663943060dda_26 e = .supports ↔ e.scope check_663943060dda_26.lead = .yes ∧
      e.subject check_663943060dda_26.lead = .yes ∧ frameMatches check_663943060dda_26 e = .yes ∧ e.excepted = .no ∧
      found check_663943060dda_26 e true = true ∧ found check_663943060dda_26 e false = false :=
  support_iff check_663943060dda_26 e
example : tests check_663943060dda_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
