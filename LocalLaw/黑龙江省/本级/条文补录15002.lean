import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第四条（节选）　各片区应当根据功能定位，在市场准入、要素流动、制度型开放等方面先行先试，强化创新驱动，因地制宜发展新质生产力。
主语或事项与履行记录
-/
def check_113d7b3ae463_4 : Rule :=
  ⟨"各片区", .subject, "应当根据功能定位，在市场准入、要素流动、制度型开放等方面先行先试，强化创新驱动，因地制宜发展新质生产力"⟩
theorem rule_113d7b3ae463_4 (e : Evidence) :
    review check_113d7b3ae463_4 e = .supports ↔ e.scope check_113d7b3ae463_4.lead = .yes ∧
      e.subject check_113d7b3ae463_4.lead = .yes ∧ frameMatches check_113d7b3ae463_4 e = .yes ∧ e.excepted = .no ∧
      found check_113d7b3ae463_4 e true = true ∧ found check_113d7b3ae463_4 e false = false :=
  support_iff check_113d7b3ae463_4 e
example : tests check_113d7b3ae463_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第二十八条（节选）　以植树造林为主要措施的沙化土地治理，应当鼓励和支持营造经济树种，发展生态经济型林业。
主语或事项与履行记录
-/
def check_f772b2d3d01d_28 : Rule :=
  ⟨"以植树造林为主要措施的沙化土地治理，", .subject, "应当鼓励和支持营造经济树种，发展生态经济型林业"⟩
theorem rule_f772b2d3d01d_28 (e : Evidence) :
    review check_f772b2d3d01d_28 e = .supports ↔ e.scope check_f772b2d3d01d_28.lead = .yes ∧
      e.subject check_f772b2d3d01d_28.lead = .yes ∧ frameMatches check_f772b2d3d01d_28 e = .yes ∧ e.excepted = .no ∧
      found check_f772b2d3d01d_28 e true = true ∧ found check_f772b2d3d01d_28 e false = false :=
  support_iff check_f772b2d3d01d_28 e
example : tests check_f772b2d3d01d_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
