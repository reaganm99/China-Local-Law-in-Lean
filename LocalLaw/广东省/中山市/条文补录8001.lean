import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第十八条（节选）　纳入清单的政务服务事项，市场主体申请办理时，申请材料齐全、符合法定形式的，从提出申请到收到办理结果，只需到实体服务大厅办理一次，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_29b4573f3cc0_18 : Rule :=
  ⟨"纳入清单的政务服务事项，市场主体申请办理时，申请材料齐全、符合法定形式的，从提出申请到收到办理结果，只需到实体服务大厅办理一次，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_29b4573f3cc0_18 (e : Evidence) :
    review check_29b4573f3cc0_18 e = branch check_29b4573f3cc0_18 ↔ matched check_29b4573f3cc0_18 e :=
  branch_iff check_29b4573f3cc0_18 e
example : tests check_29b4573f3cc0_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第四十六条（节选）　除法律、法规另有规定外，不得采取要求公共服务单位停止供水、供电、供气等方式促使市场主体履行相关行政决定。
另有规定例外核对
-/
def check_29b4573f3cc0_46 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，不得采取要求公共服务单位停止供水、供电、供气等方式促使市场主体履行相关行政决定", .law, [.regulation], false⟩
theorem rule_29b4573f3cc0_46 (e : Evidence) :
    review check_29b4573f3cc0_46 e = branch check_29b4573f3cc0_46 ↔ matched check_29b4573f3cc0_46 e :=
  branch_iff check_29b4573f3cc0_46 e
example : tests check_29b4573f3cc0_46 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
