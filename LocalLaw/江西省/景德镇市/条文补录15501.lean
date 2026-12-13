import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第二十八条（节选）　违反本条例第十七条第四项规定的，由公安机关交通管理部门处一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_25e421d70eb8_28 : Rule :=
  ⟨"违反本条例第十七条第四项规定的", "由公安机关交通管理部门处一百元罚款", .impose⟩
theorem rule_25e421d70eb8_28 (e : Evidence) :
    inspectCase check_25e421d70eb8_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25e421d70eb8_28.situation = .yes ∧ e.responseScope check_25e421d70eb8_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25e421d70eb8_28.branch e = .yes ∧
    e.record check_25e421d70eb8_28.branch check_25e421d70eb8_28.response = .yes :=
  documented_iff check_25e421d70eb8_28 e
example : tests check_25e421d70eb8_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第二十九条（节选）　违反本条例第十八条第一项、第二项规定的，由公安机关交通管理部门责令改正，并处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_25e421d70eb8_29 : Rule :=
  ⟨"违反本条例第十八条第一项、第二项规定的", "由公安机关交通管理部门责令改正，并处五十元罚款", .impose⟩
theorem rule_25e421d70eb8_29 (e : Evidence) :
    inspectCase check_25e421d70eb8_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25e421d70eb8_29.situation = .yes ∧ e.responseScope check_25e421d70eb8_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25e421d70eb8_29.branch e = .yes ∧
    e.record check_25e421d70eb8_29.branch check_25e421d70eb8_29.response = .yes :=
  documented_iff check_25e421d70eb8_29 e
example : tests check_25e421d70eb8_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第四十五条（节选）　违反本条例规定，在申请进入名录过程中弄虚作假的，由市、县（市、区）人民政府文化旅游主管部门予以警告；
明示条件分句·处罚条件及认定核对
-/
def check_1b8a3df69929_45 : Rule :=
  ⟨"违反本条例规定，在申请进入名录过程中弄虚作假的", "由市、县（市、区）人民政府文化旅游主管部门予以警告", .impose⟩
theorem rule_1b8a3df69929_45 (e : Evidence) :
    inspectCase check_1b8a3df69929_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b8a3df69929_45.situation = .yes ∧ e.responseScope check_1b8a3df69929_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b8a3df69929_45.branch e = .yes ∧
    e.record check_1b8a3df69929_45.branch check_1b8a3df69929_45.response = .yes :=
  documented_iff check_1b8a3df69929_45 e
example : tests check_1b8a3df69929_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
