import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第十九条（节选）　博斯腾湖周边区域生活污水及工业废水应当满足敏感流域排放要求达标排放，实现中水回用或者综合利用。
主语或事项与履行记录
-/
def check_a6f8fc744702_19 : Rule :=
  ⟨"博斯腾湖周边区域生活污水及工业废水", .subject, "应当满足敏感流域排放要求达标排放，实现中水回用或者综合利用"⟩
theorem rule_a6f8fc744702_19 (e : Evidence) :
    review check_a6f8fc744702_19 e = .supports ↔ e.scope check_a6f8fc744702_19.lead = .yes ∧
      e.subject check_a6f8fc744702_19.lead = .yes ∧ frameMatches check_a6f8fc744702_19 e = .yes ∧ e.excepted = .no ∧
      found check_a6f8fc744702_19 e true = true ∧ found check_a6f8fc744702_19 e false = false :=
  support_iff check_a6f8fc744702_19 e
example : tests check_a6f8fc744702_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
