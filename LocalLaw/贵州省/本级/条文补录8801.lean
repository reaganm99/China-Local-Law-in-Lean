import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第五十条（节选）　主席团或者提名人应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_98c09cfc92aa_50 : Rule :=
  ⟨"主席团或者提名人应当", "向会议介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_98c09cfc92aa_50 (e : Evidence) :
    review check_98c09cfc92aa_50 e = .both ↔ e.scope = .yes ∧ e.record check_98c09cfc92aa_50.first = .yes ∧
    e.record check_98c09cfc92aa_50.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_98c09cfc92aa_50 e
example : tests check_98c09cfc92aa_50 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第十八条（节选）　建设项目中的园林绿化工程，必须与主体工程同时设计并应当在主体工程建成后的第一个绿化季节前完成。
重复规范词并列义务核对
-/
def check_e9f8a6ff89a5_18 : Rule :=
  ⟨"建设项目中的园林绿化工程，必须", "与主体工程同时设计", "在主体工程建成后的第一个绿化季节前完成"⟩
theorem rule_e9f8a6ff89a5_18 (e : Evidence) :
    review check_e9f8a6ff89a5_18 e = .both ↔ e.scope = .yes ∧ e.record check_e9f8a6ff89a5_18.first = .yes ∧
    e.record check_e9f8a6ff89a5_18.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_e9f8a6ff89a5_18 e
example : tests check_e9f8a6ff89a5_18 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
