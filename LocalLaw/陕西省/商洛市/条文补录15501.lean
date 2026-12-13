import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第六十二条（节选）　违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b5e6b62656eb_62 : Rule :=
  ⟨"违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_b5e6b62656eb_62 (e : Evidence) :
    inspectCase check_b5e6b62656eb_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5e6b62656eb_62.situation = .yes ∧ e.responseScope check_b5e6b62656eb_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5e6b62656eb_62.branch e = .yes ∧
    e.record check_b5e6b62656eb_62.branch check_b5e6b62656eb_62.response = .yes :=
  documented_iff check_b5e6b62656eb_62 e
example : tests check_b5e6b62656eb_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
