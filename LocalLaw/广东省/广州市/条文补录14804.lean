import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第五十四条（节选）　未经依法登记，擅自以博物馆名义进行活动，或者被撤销登记的博物馆继续以博物馆名义进行活动的，由登记管理机关依照有关社会组织登记管理或者事业单位登记管理等法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_a7d4bffbd845_54 : Rule :=
  ⟨"未经依法登记，擅自以博物馆名义进行活动，或者被撤销登记的博物馆继续以博物馆名义进行活动的", "由登记管理机关依照有关社会组织登记管理或者事业单位登记管理等法律、法规的规定予以处罚", .impose⟩
theorem rule_a7d4bffbd845_54 (e : Evidence) :
    inspectCase check_a7d4bffbd845_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a7d4bffbd845_54.situation = .yes ∧ e.responseScope check_a7d4bffbd845_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a7d4bffbd845_54.branch e = .yes ∧
    e.record check_a7d4bffbd845_54.branch check_a7d4bffbd845_54.response = .yes :=
  documented_iff check_a7d4bffbd845_54 e
example : tests check_a7d4bffbd845_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第五十九条（节选）　有关部门及其工作人员违反本条例规定，不依法履行职责的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_a15888d3b283_59 : Rule :=
  ⟨"有关部门及其工作人员违反本条例规定，不依法履行职责的", "由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分", .rectify⟩
theorem rule_a15888d3b283_59 (e : Evidence) :
    inspectCase check_a15888d3b283_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a15888d3b283_59.situation = .yes ∧ e.responseScope check_a15888d3b283_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a15888d3b283_59.branch e = .yes ∧
    e.record check_a15888d3b283_59.branch check_a15888d3b283_59.response = .yes :=
  documented_iff check_a15888d3b283_59 e
example : tests check_a15888d3b283_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
