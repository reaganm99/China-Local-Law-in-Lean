import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百四十六条（节选）　行政机关作出行政裁决，应当制作行政裁决书。
主语或事项与履行记录
-/
def check_9058c6e11002_146 : Rule :=
  ⟨"行政机关作出行政裁决，", .subject, "应当制作行政裁决书"⟩
theorem rule_9058c6e11002_146 (e : Evidence) :
    review check_9058c6e11002_146 e = .supports ↔ e.scope check_9058c6e11002_146.lead = .yes ∧
      e.subject check_9058c6e11002_146.lead = .yes ∧ frameMatches check_9058c6e11002_146 e = .yes ∧ e.excepted = .no ∧
      found check_9058c6e11002_146 e true = true ∧ found check_9058c6e11002_146 e false = false :=
  support_iff check_9058c6e11002_146 e
example : tests check_9058c6e11002_146 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
