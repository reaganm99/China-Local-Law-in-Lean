import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第四十三条（节选）　对违反本条例的单位和个人给予处罚时，依照《中华人民共和国行政处罚法》等法律、法规的规定进行处罚。
处理依据转引核对
-/
def check_8307063fe04e_43 : Rule :=
  ⟨"对违反本条例的单位和个人给予处罚时", "依照《中华人民共和国行政处罚法》等法律、法规的规定进行处罚", .refer⟩
theorem rule_8307063fe04e_43 (e : Evidence) :
    inspectCase check_8307063fe04e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8307063fe04e_43.situation = .yes ∧ e.responseScope check_8307063fe04e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8307063fe04e_43.branch e = .yes ∧
    e.record check_8307063fe04e_43.branch check_8307063fe04e_43.response = .yes :=
  documented_iff check_8307063fe04e_43 e
example : tests check_8307063fe04e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
