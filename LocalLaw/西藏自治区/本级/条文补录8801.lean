import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第六十一条（节选）　地震灾害发生后，灾区任何单位和个人应当积极配合，并服从当地抗震救灾指挥机构的统一指挥和调度，
明示并列义务同案核对
-/
def check_c8a4fd7ea7a5_61 : Rule :=
  ⟨"地震灾害发生后，灾区任何单位和个人应当", "积极配合", "服从当地抗震救灾指挥机构的统一指挥和调度"⟩
theorem rule_c8a4fd7ea7a5_61 (e : Evidence) :
    review check_c8a4fd7ea7a5_61 e = .both ↔ e.scope = .yes ∧ e.record check_c8a4fd7ea7a5_61.first = .yes ∧
    e.record check_c8a4fd7ea7a5_61.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_c8a4fd7ea7a5_61 e
example : tests check_c8a4fd7ea7a5_61 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
