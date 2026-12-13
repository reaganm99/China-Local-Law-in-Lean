import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第三十五条（节选）　建设单位或者个人申请规划许可，应当根据城乡规划主管部门公布的行政许可申请条件和要求提交相关材料，并保证材料的真实性，
明示并列义务同案核对
-/
def check_4a91a1a6dd0d_35 : Rule :=
  ⟨"建设单位或者个人申请规划许可，应当", "根据城乡规划主管部门公布的行政许可申请条件和要求提交相关材料", "保证材料的真实性"⟩
theorem rule_4a91a1a6dd0d_35 (e : Evidence) :
    review check_4a91a1a6dd0d_35 e = .both ↔ e.scope = .yes ∧ e.record check_4a91a1a6dd0d_35.first = .yes ∧
    e.record check_4a91a1a6dd0d_35.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_4a91a1a6dd0d_35 e
example : tests check_4a91a1a6dd0d_35 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第三十六条（节选）　道路保洁应当采用低尘作业道路机械化清扫、洒水、喷雾等措施，并根据道路扬尘控制实际情况，
明示并列义务同案核对
-/
def check_68710c08cc61_36 : Rule :=
  ⟨"道路保洁应当", "采用低尘作业道路机械化清扫、洒水、喷雾等措施", "根据道路扬尘控制实际情况"⟩
theorem rule_68710c08cc61_36 (e : Evidence) :
    review check_68710c08cc61_36 e = .both ↔ e.scope = .yes ∧ e.record check_68710c08cc61_36.first = .yes ∧
    e.record check_68710c08cc61_36.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_68710c08cc61_36 e
example : tests check_68710c08cc61_36 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
