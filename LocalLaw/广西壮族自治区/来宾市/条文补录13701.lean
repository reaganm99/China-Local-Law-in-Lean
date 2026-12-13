import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第二十六条（节选）　公共文化体育设施管理人及其工作人员违反本条例规定，不履行管理职责的，由市、县（市、区）人民政府文化行政主管部门、体育行政主管部门依据各自职责责令限期改正；对依法委托管理负有管理责任的主管人员和其他直接责任人员，依法给予处分；对依据合同委托管理的管理人，依法追究其民事责任。
责令事项及前提核对
-/
def check_95eacf9f6f5d_26 : Rule :=
  ⟨"公共文化体育设施管理人及其工作人员违反本条例规定，不履行管理职责的", "由市、县（市、区）人民政府文化行政主管部门、体育行政主管部门依据各自职责责令限期改正", .rectify⟩
theorem rule_95eacf9f6f5d_26 (e : Evidence) :
    inspectCase check_95eacf9f6f5d_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_95eacf9f6f5d_26.situation = .yes ∧ e.responseScope check_95eacf9f6f5d_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_95eacf9f6f5d_26.branch e = .yes ∧
    e.record check_95eacf9f6f5d_26.branch check_95eacf9f6f5d_26.response = .yes :=
  documented_iff check_95eacf9f6f5d_26 e
example : tests check_95eacf9f6f5d_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
