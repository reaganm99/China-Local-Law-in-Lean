import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第三十条（节选）　车站、主要景区的旅游设施，应当根据需要设置多种语言的标识标牌。
主语或事项与履行记录
-/
def check_14146639e4df_30 : Rule :=
  ⟨"车站、主要景区的旅游设施，", .subject, "应当根据需要设置多种语言的标识标牌"⟩
theorem rule_14146639e4df_30 (e : Evidence) :
    review check_14146639e4df_30 e = .supports ↔ e.scope check_14146639e4df_30.lead = .yes ∧
      e.subject check_14146639e4df_30.lead = .yes ∧ frameMatches check_14146639e4df_30 e = .yes ∧ e.excepted = .no ∧
      found check_14146639e4df_30 e true = true ∧ found check_14146639e4df_30 e false = false :=
  support_iff check_14146639e4df_30 e
example : tests check_14146639e4df_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
