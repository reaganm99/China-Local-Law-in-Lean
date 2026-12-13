import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第四十一条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_830dcdfbbb1d_41 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_830dcdfbbb1d_41 (e : Evidence) :
    inspectCase check_830dcdfbbb1d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_830dcdfbbb1d_41.situation = .yes ∧ e.responseScope check_830dcdfbbb1d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_830dcdfbbb1d_41.branch e = .yes ∧
    e.record check_830dcdfbbb1d_41.branch check_830dcdfbbb1d_41.response = .yes :=
  documented_iff check_830dcdfbbb1d_41 e
example : tests check_830dcdfbbb1d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第二十五条（节选）　违反本条例第十九条规定，未经区（县）级以上人民政府林业主管部门审核同意，擅自改变林地用途的，由区（县）级以上人民政府林业主管部门责令限期恢复原状，并处非法改变用途林地每平方米十元至三十元的罚款。
责令事项及前提核对
-/
def check_25ff0a544b86_25 : Rule :=
  ⟨"违反本条例第十九条规定，未经区（县）级以上人民政府林业主管部门审核同意，擅自改变林地用途的", "由区（县）级以上人民政府林业主管部门责令限期恢复原状，并处非法改变用途林地每平方米十元至三十元的罚款", .rectify⟩
theorem rule_25ff0a544b86_25 (e : Evidence) :
    inspectCase check_25ff0a544b86_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25ff0a544b86_25.situation = .yes ∧ e.responseScope check_25ff0a544b86_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25ff0a544b86_25.branch e = .yes ∧
    e.record check_25ff0a544b86_25.branch check_25ff0a544b86_25.response = .yes :=
  documented_iff check_25ff0a544b86_25 e
example : tests check_25ff0a544b86_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
