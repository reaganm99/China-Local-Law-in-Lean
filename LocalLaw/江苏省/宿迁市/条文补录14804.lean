import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第十二条（节选）　排放工业废水的企业事业单位和其他生产经营者，应当采取有效措施，收集和处理产生的全部废水，防止污染环境。
主语或事项与履行记录
-/
def check_5dc8c9ed18b2_12 : Rule :=
  ⟨"排放工业废水的企业事业单位和其他生产经营者，", .subject, "应当采取有效措施，收集和处理产生的全部废水，防止污染环境"⟩
theorem rule_5dc8c9ed18b2_12 (e : Evidence) :
    review check_5dc8c9ed18b2_12 e = .supports ↔ e.scope check_5dc8c9ed18b2_12.lead = .yes ∧
      e.subject check_5dc8c9ed18b2_12.lead = .yes ∧ frameMatches check_5dc8c9ed18b2_12 e = .yes ∧ e.excepted = .no ∧
      found check_5dc8c9ed18b2_12 e true = true ∧ found check_5dc8c9ed18b2_12 e false = false :=
  support_iff check_5dc8c9ed18b2_12 e
example : tests check_5dc8c9ed18b2_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
