import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第三十五条（节选）　对于本条例规定的不文明行为，有关法律、法规已有行政处罚规定的，由有关部门依法予以处罚。
处罚条件及认定核对
-/
def check_dddb7f1c173c_35 : Rule :=
  ⟨"对于本条例规定的不文明行为，有关法律、法规已有行政处罚规定的", "由有关部门依法予以处罚", .impose⟩
theorem rule_dddb7f1c173c_35 (e : Evidence) :
    inspectCase check_dddb7f1c173c_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dddb7f1c173c_35.situation = .yes ∧ e.responseScope check_dddb7f1c173c_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dddb7f1c173c_35.branch e = .yes ∧
    e.record check_dddb7f1c173c_35.branch check_dddb7f1c173c_35.response = .yes :=
  documented_iff check_dddb7f1c173c_35 e
example : tests check_dddb7f1c173c_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
