import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第五十九条（节选）　违反本条例规定，人力资源社会保障等有关部门及其工作人员滥用职权、玩忽职守、殉私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_b038cac912cf_59 : Rule :=
  ⟨"违反本条例规定，人力资源社会保障等有关部门及其工作人员滥用职权、玩忽职守、殉私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_b038cac912cf_59 (e : Evidence) :
    inspectCase check_b038cac912cf_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b038cac912cf_59.situation = .yes ∧ e.responseScope check_b038cac912cf_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b038cac912cf_59.branch e = .yes ∧
    e.record check_b038cac912cf_59.branch check_b038cac912cf_59.response = .yes :=
  documented_iff check_b038cac912cf_59 e
example : tests check_b038cac912cf_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第三十八条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_1c42001855f0_38 : Rule :=
  ⟨"违反本条例规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1c42001855f0_38 (e : Evidence) :
    inspectCase check_1c42001855f0_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c42001855f0_38.situation = .yes ∧ e.responseScope check_1c42001855f0_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c42001855f0_38.branch e = .yes ∧
    e.record check_1c42001855f0_38.branch check_1c42001855f0_38.response = .yes :=
  documented_iff check_1c42001855f0_38 e
example : tests check_1c42001855f0_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
