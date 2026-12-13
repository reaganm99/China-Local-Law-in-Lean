import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第十四条（节选）　村民委员会成员一次被评议为不称职的，应当向村民代表会议公开作出解释和说明，并提出改进措施；
明示并列义务同案核对
-/
def check_6e5d76538edc_14 : Rule :=
  ⟨"村民委员会成员一次被评议为不称职的，应当", "向村民代表会议公开作出解释和说明", "提出改进措施"⟩
theorem rule_6e5d76538edc_14 (e : Evidence) :
    review check_6e5d76538edc_14 e = .both ↔ e.scope = .yes ∧ e.record check_6e5d76538edc_14.first = .yes ∧
    e.record check_6e5d76538edc_14.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_6e5d76538edc_14 e
example : tests check_6e5d76538edc_14 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
