import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第七条（节选）　广播、电视、报刊、网络媒体等传播媒介应当刊播公益广告，传播文明行为，讲好文明故事，加强对不文明行为的舆论监督，营造全社会鼓励和促进文明行为的氛围。
主语或事项与履行记录
-/
def check_a3288ac936e8_7 : Rule :=
  ⟨"广播、电视、报刊、网络媒体等传播媒介", .subject, "应当刊播公益广告，传播文明行为，讲好文明故事，加强对不文明行为的舆论监督，营造全社会鼓励和促进文明行为的氛围"⟩
theorem rule_a3288ac936e8_7 (e : Evidence) :
    review check_a3288ac936e8_7 e = .supports ↔ e.scope check_a3288ac936e8_7.lead = .yes ∧
      e.subject check_a3288ac936e8_7.lead = .yes ∧ frameMatches check_a3288ac936e8_7 e = .yes ∧ e.excepted = .no ∧
      found check_a3288ac936e8_7 e true = true ∧ found check_a3288ac936e8_7 e false = false :=
  support_iff check_a3288ac936e8_7 e
example : tests check_a3288ac936e8_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
