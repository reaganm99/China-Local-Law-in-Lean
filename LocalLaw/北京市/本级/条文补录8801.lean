import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第四十二条（节选）　候选人的提名人应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_0c0e9e376f6f_42 : Rule :=
  ⟨"候选人的提名人应当", "向会议介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_0c0e9e376f6f_42 (e : Evidence) :
    review check_0c0e9e376f6f_42 e = .both ↔ e.scope = .yes ∧ e.record check_0c0e9e376f6f_42.first = .yes ∧
    e.record check_0c0e9e376f6f_42.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_0c0e9e376f6f_42 e
example : tests check_0c0e9e376f6f_42 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第五十三条（节选）　开箱计票时，应当将投票人数和票数加以核对，并作出记录，
明示并列义务同案核对
-/
def check_ca5e1d356da0_53 : Rule :=
  ⟨"开箱计票时，应当", "将投票人数和票数加以核对", "作出记录"⟩
theorem rule_ca5e1d356da0_53 (e : Evidence) :
    review check_ca5e1d356da0_53 e = .both ↔ e.scope = .yes ∧ e.record check_ca5e1d356da0_53.first = .yes ∧
    e.record check_ca5e1d356da0_53.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_ca5e1d356da0_53 e
example : tests check_ca5e1d356da0_53 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
