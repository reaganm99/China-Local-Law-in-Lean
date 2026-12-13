import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第十九条（节选）　各级人民政府及其有关部门、相关组织在“井冈山”农产品区域公用品牌的建设、保护和发展工作中，不履行或者不正确履行职责的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象及认定核对
-/
def check_f1694e5fcd24_19 : Rule :=
  ⟨"各级人民政府及其有关部门、相关组织在“井冈山”农产品区域公用品牌的建设、保护和发展工作中，不履行或者不正确履行职责的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_f1694e5fcd24_19 (e : Evidence) :
    inspectCase check_f1694e5fcd24_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1694e5fcd24_19.situation = .yes ∧ e.responseScope check_f1694e5fcd24_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1694e5fcd24_19.branch e = .yes ∧
    e.record check_f1694e5fcd24_19.branch check_f1694e5fcd24_19.response = .yes :=
  documented_iff check_f1694e5fcd24_19 e
example : tests check_f1694e5fcd24_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
