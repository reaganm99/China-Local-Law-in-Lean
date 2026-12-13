import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第二十三条（节选）　违反本条例第十五条第二款规定，驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_d63706766b0d_23 : Rule :=
  ⟨"违反本条例第十五条第二款规定，驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_d63706766b0d_23 (e : Evidence) :
    inspectCase check_d63706766b0d_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d63706766b0d_23.situation = .yes ∧ e.responseScope check_d63706766b0d_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d63706766b0d_23.branch e = .yes ∧
    e.record check_d63706766b0d_23.branch check_d63706766b0d_23.response = .yes :=
  documented_iff check_d63706766b0d_23 e
example : tests check_d63706766b0d_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
