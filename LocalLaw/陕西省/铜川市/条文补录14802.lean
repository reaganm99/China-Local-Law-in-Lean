import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第三十一条（节选）　有关行政主管部门及其工作人员在二次供水管理工作中玩忽职守、滥用职权、徇私舞弊的，对有关责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_08fe3243240e_31 : Rule :=
  ⟨"有关行政主管部门及其工作人员在二次供水管理工作中玩忽职守、滥用职权、徇私舞弊的", "对有关责任人员依法给予处分", .discipline⟩
theorem rule_08fe3243240e_31 (e : Evidence) :
    inspectCase check_08fe3243240e_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08fe3243240e_31.situation = .yes ∧ e.responseScope check_08fe3243240e_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08fe3243240e_31.branch e = .yes ∧
    e.record check_08fe3243240e_31.branch check_08fe3243240e_31.response = .yes :=
  documented_iff check_08fe3243240e_31 e
example : tests check_08fe3243240e_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第四十一条（节选）　行政执法部门及其工作人员在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级机关、监察机关对直接负责的主管人员和其他直接责任人员依法予以处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_f20c5e627f87_41 : Rule :=
  ⟨"行政执法部门及其工作人员在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者上级机关、监察机关对直接负责的主管人员和其他直接责任人员依法予以处分", .discipline⟩
theorem rule_f20c5e627f87_41 (e : Evidence) :
    inspectCase check_f20c5e627f87_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f20c5e627f87_41.situation = .yes ∧ e.responseScope check_f20c5e627f87_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f20c5e627f87_41.branch e = .yes ∧
    e.record check_f20c5e627f87_41.branch check_f20c5e627f87_41.response = .yes :=
  documented_iff check_f20c5e627f87_41 e
example : tests check_f20c5e627f87_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
