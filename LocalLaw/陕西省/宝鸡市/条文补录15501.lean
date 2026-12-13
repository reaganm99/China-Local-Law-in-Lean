import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第五十八条（节选）　违反本条例第二十九条第一款规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_0af3265117b0_58 : Rule :=
  ⟨"违反本条例第二十九条第一款规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_0af3265117b0_58 (e : Evidence) :
    inspectCase check_0af3265117b0_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0af3265117b0_58.situation = .yes ∧ e.responseScope check_0af3265117b0_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0af3265117b0_58.branch e = .yes ∧
    e.record check_0af3265117b0_58.branch check_0af3265117b0_58.response = .yes :=
  documented_iff check_0af3265117b0_58 e
example : tests check_0af3265117b0_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第六十六条（节选）　违反本条例第五十条第二款规定，擅自向社会发布重污染天气预报预警信息，构成违反治安管理行为的，由公安机关依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_0af3265117b0_66 : Rule :=
  ⟨"违反本条例第五十条第二款规定，擅自向社会发布重污染天气预报预警信息，构成违反治安管理行为的", "由公安机关依法予以处罚", .impose⟩
theorem rule_0af3265117b0_66 (e : Evidence) :
    inspectCase check_0af3265117b0_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0af3265117b0_66.situation = .yes ∧ e.responseScope check_0af3265117b0_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0af3265117b0_66.branch e = .yes ∧
    e.record check_0af3265117b0_66.branch check_0af3265117b0_66.response = .yes :=
  documented_iff check_0af3265117b0_66 e
example : tests check_0af3265117b0_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
