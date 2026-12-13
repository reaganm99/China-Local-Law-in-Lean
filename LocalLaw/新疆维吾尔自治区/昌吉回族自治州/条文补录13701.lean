import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第五十五条（节选）　违反本条例规定，应当予以处罚的其他行为，依照有关法律法规规定执行。
处罚条件及认定核对
-/
def check_da8b8b846083_55 : Rule :=
  ⟨"违反本条例规定", "应当予以处罚的其他行为，依照有关法律法规规定执行", .impose⟩
theorem rule_da8b8b846083_55 (e : Evidence) :
    inspectCase check_da8b8b846083_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da8b8b846083_55.situation = .yes ∧ e.responseScope check_da8b8b846083_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da8b8b846083_55.branch e = .yes ∧
    e.record check_da8b8b846083_55.branch check_da8b8b846083_55.response = .yes :=
  documented_iff check_da8b8b846083_55 e
example : tests check_da8b8b846083_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第二十八条（节选）　违反本条例规定，应当追究法律责任的其他行为，依照有关法律、法规规定执行。
追责前提及认定核对
-/
def check_0ca042374963_28 : Rule :=
  ⟨"违反本条例规定", "应当追究法律责任的其他行为，依照有关法律、法规规定执行", .liability⟩
theorem rule_0ca042374963_28 (e : Evidence) :
    inspectCase check_0ca042374963_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ca042374963_28.situation = .yes ∧ e.responseScope check_0ca042374963_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ca042374963_28.branch e = .yes ∧
    e.record check_0ca042374963_28.branch check_0ca042374963_28.response = .yes :=
  documented_iff check_0ca042374963_28 e
example : tests check_0ca042374963_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
