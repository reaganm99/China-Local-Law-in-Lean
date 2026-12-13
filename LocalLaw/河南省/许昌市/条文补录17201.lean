import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第十一条（节选）　对在履职过程中知悉的国家秘密、商业秘密、个人隐私等数据信息应当依法予以保密。
明确要求的主语或事项与履行记录
-/
def check_c8ebe208d210_11 : Rule :=
  ⟨"对在履职过程中知悉的国家秘密、商业秘密、个人隐私等数据信息", .subject, "应当依法予以保密"⟩
theorem rule_c8ebe208d210_11 (e : Evidence) :
    review check_c8ebe208d210_11 e = .supports ↔ e.scope check_c8ebe208d210_11.lead = .yes ∧
      e.subject check_c8ebe208d210_11.lead = .yes ∧ frameMatches check_c8ebe208d210_11 e = .yes ∧ e.excepted = .no ∧
      found check_c8ebe208d210_11 e true = true ∧ found check_c8ebe208d210_11 e false = false :=
  support_iff check_c8ebe208d210_11 e
example : tests check_c8ebe208d210_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
