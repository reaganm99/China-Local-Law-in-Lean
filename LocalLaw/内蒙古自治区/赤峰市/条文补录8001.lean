import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第三条（节选）　有关部门涉及取用地下水事项的工作，应当征求有管辖权限的水行政主管部门意见，未征求有管辖权限的水行政主管部门意见或者有管辖权限的水行政主管部门提出不同意见的，不得对涉及取用地下水的事项作出决定，但法律法规另有规定的除外。
另有规定例外核对
-/
def check_793c0398bb33_3 : Rule :=
  ⟨"有关部门涉及取用地下水事项的工作，应当征求有管辖权限的水行政主管部门意见，未征求有管辖权限的水行政主管部门意见或者有管辖权限的水行政主管部门提出不同意见的，不得对涉及取用地下水的事项作出决定，但", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_793c0398bb33_3 (e : Evidence) :
    review check_793c0398bb33_3 e = branch check_793c0398bb33_3 ↔ matched check_793c0398bb33_3 e :=
  branch_iff check_793c0398bb33_3 e
example : tests check_793c0398bb33_3 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第九条（节选）　直接取用地下水的单位和个人，应当依法申请取水许可证，并严格按照取水许可批复的地点和含水层取水，但法律法规另有规定的除外。
另有规定例外核对
-/
def check_793c0398bb33_9 : Rule :=
  ⟨"直接取用地下水的单位和个人，应当依法申请取水许可证，并严格按照取水许可批复的地点和含水层取水，但", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_793c0398bb33_9 (e : Evidence) :
    review check_793c0398bb33_9 e = branch check_793c0398bb33_9 ↔ matched check_793c0398bb33_9 e :=
  branch_iff check_793c0398bb33_9 e
example : tests check_793c0398bb33_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
