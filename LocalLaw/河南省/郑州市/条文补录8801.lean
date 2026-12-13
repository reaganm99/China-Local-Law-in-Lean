import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第三十八条（节选）　沿城乡规划道路、轨道交通、河道、沟渠、绿化带等公共用地安排的建设工程，建设单位应当按照规划要求一并办理相关公共用地手续。
明示并列义务同案核对
-/
def check_61601bbe5521_38 : Rule :=
  ⟨"沿城乡规划道路、轨道交通、河道、沟渠、绿化带等公共用地安排的建设工程，建设单位应当", "按照规划要求一", "办理相关公共用地手续"⟩
theorem rule_61601bbe5521_38 (e : Evidence) :
    review check_61601bbe5521_38 e = .both ↔ e.scope = .yes ∧ e.record check_61601bbe5521_38.first = .yes ∧
    e.record check_61601bbe5521_38.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_61601bbe5521_38 e
example : tests check_61601bbe5521_38 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
