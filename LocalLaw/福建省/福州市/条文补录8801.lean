import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第四十三条（节选）　候选人的提名人应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_89354d4785b3_43 : Rule :=
  ⟨"候选人的提名人应当", "向会议介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_89354d4785b3_43 (e : Evidence) :
    review check_89354d4785b3_43 e = .both ↔ e.scope = .yes ∧ e.record check_89354d4785b3_43.first = .yes ∧
    e.record check_89354d4785b3_43.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_89354d4785b3_43 e
example : tests check_89354d4785b3_43 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第九条（节选）　在财政预算内应当保障用于农业技术推广的资金，并应当使该资金逐年增长。
重复规范词并列义务核对
-/
def check_10ebe3a58610_9 : Rule :=
  ⟨"在财政预算内应当", "保障用于农业技术推广的资金", "使该资金逐年增长"⟩
theorem rule_10ebe3a58610_9 (e : Evidence) :
    review check_10ebe3a58610_9 e = .both ↔ e.scope = .yes ∧ e.record check_10ebe3a58610_9.first = .yes ∧
    e.record check_10ebe3a58610_9.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_10ebe3a58610_9 e
example : tests check_10ebe3a58610_9 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
