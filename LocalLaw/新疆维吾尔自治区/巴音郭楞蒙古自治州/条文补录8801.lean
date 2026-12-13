import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第四十条（节选）　自治州人民代表大会会议选举前，候选人的提名人或者推荐人，应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_ff1f610a09ca_40 : Rule :=
  ⟨"自治州人民代表大会会议选举前，候选人的提名人或者推荐人，应当", "向会议介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_ff1f610a09ca_40 (e : Evidence) :
    review check_ff1f610a09ca_40 e = .both ↔ e.scope = .yes ∧ e.record check_ff1f610a09ca_40.first = .yes ∧
    e.record check_ff1f610a09ca_40.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_ff1f610a09ca_40 e
example : tests check_ff1f610a09ca_40 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
