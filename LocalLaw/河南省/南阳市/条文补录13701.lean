import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第三十九条（节选）　被请求协助的行政主管部门无正当理由不履行协助义务情节严重的，对直接负责的主管人员和直接责任人员依法追究责任。
追责前提及认定核对
-/
def check_510eb21a9bfa_39 : Rule :=
  ⟨"被请求协助的行政主管部门无正当理由不履行协助义务情节严重的", "对直接负责的主管人员和直接责任人员依法追究责任", .liability⟩
theorem rule_510eb21a9bfa_39 (e : Evidence) :
    inspectCase check_510eb21a9bfa_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_510eb21a9bfa_39.situation = .yes ∧ e.responseScope check_510eb21a9bfa_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_510eb21a9bfa_39.branch e = .yes ∧
    e.record check_510eb21a9bfa_39.branch check_510eb21a9bfa_39.response = .yes :=
  documented_iff check_510eb21a9bfa_39 e
example : tests check_510eb21a9bfa_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
