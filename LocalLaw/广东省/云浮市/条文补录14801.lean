import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第二十四条（节选）　报刊、广播、电视、网络平台等大众传播媒介，应当积极宣传文明行为和文明行为促进工作，刊播公益广告，宣传先进典型，倡导文明理念，引领社会风尚，营造全社会鼓励和促进文明行为的氛围。
主语或事项与履行记录
-/
def check_d797307f3cdf_24 : Rule :=
  ⟨"报刊、广播、电视、网络平台等大众传播媒介，", .subject, "应当积极宣传文明行为和文明行为促进工作，刊播公益广告，宣传先进典型，倡导文明理念，引领社会风尚，营造全社会鼓励和促进文明行为的氛围"⟩
theorem rule_d797307f3cdf_24 (e : Evidence) :
    review check_d797307f3cdf_24 e = .supports ↔ e.scope check_d797307f3cdf_24.lead = .yes ∧
      e.subject check_d797307f3cdf_24.lead = .yes ∧ frameMatches check_d797307f3cdf_24 e = .yes ∧ e.excepted = .no ∧
      found check_d797307f3cdf_24 e true = true ∧ found check_d797307f3cdf_24 e false = false :=
  support_iff check_d797307f3cdf_24 e
example : tests check_d797307f3cdf_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
