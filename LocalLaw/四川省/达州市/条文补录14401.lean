import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第四十一条（节选）　违反本条例第三十三条第三款规定，擅自将已建成的车位（库）停止使用或者改作他用的，由县级人民政府城市管理主管部门或者县级人民政府依法确定的监督管理部门责令限期改正；逾期不改正的，自责令改正之日起，按照停止使用或者改作他用的面积，处每月每平方米五十元罚款，没收违法所得。
责令事项及前提核对
-/
def check_098003c0081d_41 : Rule :=
  ⟨"违反本条例第三十三条第三款规定，擅自将已建成的车位（库）停止使用或者改作他用的", "由县级人民政府城市管理主管部门或者县级人民政府依法确定的监督管理部门责令限期改正", .rectify⟩
theorem rule_098003c0081d_41 (e : Evidence) :
    inspectCase check_098003c0081d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_098003c0081d_41.situation = .yes ∧ e.responseScope check_098003c0081d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_098003c0081d_41.branch e = .yes ∧
    e.record check_098003c0081d_41.branch check_098003c0081d_41.response = .yes :=
  documented_iff check_098003c0081d_41 e
example : tests check_098003c0081d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
