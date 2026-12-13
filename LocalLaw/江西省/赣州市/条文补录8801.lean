import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第四十六条（节选）　候选人的提名人或者推荐人，应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_f0f6c9e5c15a_46 : Rule :=
  ⟨"候选人的提名人或者推荐人，应当", "向会议介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_f0f6c9e5c15a_46 (e : Evidence) :
    review check_f0f6c9e5c15a_46 e = .both ↔ e.scope = .yes ∧ e.record check_f0f6c9e5c15a_46.first = .yes ∧
    e.record check_f0f6c9e5c15a_46.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_f0f6c9e5c15a_46 e
example : tests check_f0f6c9e5c15a_46 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
