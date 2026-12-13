import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第二十八条（节选）　违反本条例规定，造成温汤地热水污染的，由明月山管委会环境保护主管部门依法予以处罚。
处罚条件及认定核对
-/
def check_5d64c4002b64_28 : Rule :=
  ⟨"违反本条例规定，造成温汤地热水污染的", "由明月山管委会环境保护主管部门依法予以处罚", .impose⟩
theorem rule_5d64c4002b64_28 (e : Evidence) :
    inspectCase check_5d64c4002b64_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d64c4002b64_28.situation = .yes ∧ e.responseScope check_5d64c4002b64_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d64c4002b64_28.branch e = .yes ∧
    e.record check_5d64c4002b64_28.branch check_5d64c4002b64_28.response = .yes :=
  documented_iff check_5d64c4002b64_28 e
example : tests check_5d64c4002b64_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
