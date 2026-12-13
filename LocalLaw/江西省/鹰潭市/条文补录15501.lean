import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第二十八条（节选）　对劝阻不文明行为的公民进行侮辱、威胁或者殴打，构成违反治安管理行为的，由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_5847a1d72e0f_28 : Rule :=
  ⟨"对劝阻不文明行为的公民进行侮辱、威胁或者殴打，构成违反治安管理行为的", "由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处罚", .impose⟩
theorem rule_5847a1d72e0f_28 (e : Evidence) :
    inspectCase check_5847a1d72e0f_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5847a1d72e0f_28.situation = .yes ∧ e.responseScope check_5847a1d72e0f_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5847a1d72e0f_28.branch e = .yes ∧
    e.record check_5847a1d72e0f_28.branch check_5847a1d72e0f_28.response = .yes :=
  documented_iff check_5847a1d72e0f_28 e
example : tests check_5847a1d72e0f_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
