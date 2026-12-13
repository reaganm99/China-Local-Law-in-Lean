import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第二十条（节选）　破坏、损坏山体能够查明责任人的，自然资源和规划主管部门责令其承担修复治理责任。
责令事项及前提核对
-/
def check_a770aac2e55d_20 : Rule :=
  ⟨"破坏、损坏山体能够查明责任人的", "自然资源和规划主管部门责令其承担修复治理责任", .rectify⟩
theorem rule_a770aac2e55d_20 (e : Evidence) :
    inspectCase check_a770aac2e55d_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a770aac2e55d_20.situation = .yes ∧ e.responseScope check_a770aac2e55d_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a770aac2e55d_20.branch e = .yes ∧
    e.record check_a770aac2e55d_20.branch check_a770aac2e55d_20.response = .yes :=
  documented_iff check_a770aac2e55d_20 e
example : tests check_a770aac2e55d_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第二十八条（节选）　违反本条例第十三条第一款规定，在城市道路设置临时停车泊位的，责令限期改正；拒不改正的，按每个停车位二百元处罚款；有违法所得的，同时没收违法所得。
责令事项及前提核对
-/
def check_be2d2b58c510_28 : Rule :=
  ⟨"违反本条例第十三条第一款规定，在城市道路设置临时停车泊位的", "责令限期改正", .rectify⟩
theorem rule_be2d2b58c510_28 (e : Evidence) :
    inspectCase check_be2d2b58c510_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_be2d2b58c510_28.situation = .yes ∧ e.responseScope check_be2d2b58c510_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_be2d2b58c510_28.branch e = .yes ∧
    e.record check_be2d2b58c510_28.branch check_be2d2b58c510_28.response = .yes :=
  documented_iff check_be2d2b58c510_28 e
example : tests check_be2d2b58c510_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
