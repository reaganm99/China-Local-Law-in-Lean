import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第四十八条（节选）　违反本条例第十九条第三款规定，责令限期清理；拒不清理的，对单位处每处二百元罚款，罚款最高不超过一万元。
责令事项及前提核对
-/
def check_9c84fe52b9f0_48 : Rule :=
  ⟨"违反本条例第十九条第三款规定", "责令限期清理", .rectify⟩
theorem rule_9c84fe52b9f0_48 (e : Evidence) :
    inspectCase check_9c84fe52b9f0_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c84fe52b9f0_48.situation = .yes ∧ e.responseScope check_9c84fe52b9f0_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c84fe52b9f0_48.branch e = .yes ∧
    e.record check_9c84fe52b9f0_48.branch check_9c84fe52b9f0_48.response = .yes :=
  documented_iff check_9c84fe52b9f0_48 e
example : tests check_9c84fe52b9f0_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第四十五条（节选）　被请求协助的行政管理部门无正当理由不履行协助义务造成严重后果的，由任免机关或者监察机关对其直接负责的主管人员和其他直接责任人员依法追究行政责任。
追责前提及认定核对
-/
def check_075d1a84ec31_45 : Rule :=
  ⟨"被请求协助的行政管理部门无正当理由不履行协助义务造成严重后果的", "由任免机关或者监察机关对其直接负责的主管人员和其他直接责任人员依法追究行政责任", .liability⟩
theorem rule_075d1a84ec31_45 (e : Evidence) :
    inspectCase check_075d1a84ec31_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_075d1a84ec31_45.situation = .yes ∧ e.responseScope check_075d1a84ec31_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_075d1a84ec31_45.branch e = .yes ∧
    e.record check_075d1a84ec31_45.branch check_075d1a84ec31_45.response = .yes :=
  documented_iff check_075d1a84ec31_45 e
example : tests check_075d1a84ec31_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
