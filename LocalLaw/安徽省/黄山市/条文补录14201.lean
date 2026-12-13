import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第三十三条（节选）　市、县（区）人民政府和有关部门及其工作人员擅自增加或者变相增加办事环节、办事材料、办事时限，或者违法实施行政检查、行政处罚、行政强制等侵犯市场主体合法权益、损害营商环境行为的，依法追究责任。
追责前提及认定核对
-/
def check_8c9207a71c16_33 : Rule :=
  ⟨"市、县（区）人民政府和有关部门及其工作人员擅自增加或者变相增加办事环节、办事材料、办事时限，或者违法实施行政检查、行政处罚、行政强制等侵犯市场主体合法权益、损害营商环境行为的", "依法追究责任", .liability⟩
theorem rule_8c9207a71c16_33 (e : Evidence) :
    inspectCase check_8c9207a71c16_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c9207a71c16_33.situation = .yes ∧ e.responseScope check_8c9207a71c16_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c9207a71c16_33.branch e = .yes ∧
    e.record check_8c9207a71c16_33.branch check_8c9207a71c16_33.response = .yes :=
  documented_iff check_8c9207a71c16_33 e
example : tests check_8c9207a71c16_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
