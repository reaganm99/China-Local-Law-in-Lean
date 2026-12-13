import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第三十条（节选）　违反本条例第十七条第三项规定，未佩戴安全头盔驾驶电动自行车的，由公安机关交通管理部门责令改正，处警告或者五元以上三十元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9c7c73fd3ca0_30 : Rule :=
  ⟨"违反本条例第十七条第三项规定，未佩戴安全头盔驾驶电动自行车的", "由公安机关交通管理部门责令改正，处警告或者五元以上三十元以下罚款", .impose⟩
theorem rule_9c7c73fd3ca0_30 (e : Evidence) :
    inspectCase check_9c7c73fd3ca0_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c7c73fd3ca0_30.situation = .yes ∧ e.responseScope check_9c7c73fd3ca0_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c7c73fd3ca0_30.branch e = .yes ∧
    e.record check_9c7c73fd3ca0_30.branch check_9c7c73fd3ca0_30.response = .yes :=
  documented_iff check_9c7c73fd3ca0_30 e
example : tests check_9c7c73fd3ca0_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第二十八条（节选）　违反本条例规定实施违法建设的，查处机关除依法对违法建设进行处置以外，还应当按照国土空间规划有关法律、法规规定对违法建设当事人作出处罚。
明示条件分句·处罚条件及认定核对
-/
def check_dbf9364c4ded_28 : Rule :=
  ⟨"违反本条例规定实施违法建设的", "查处机关除依法对违法建设进行处置以外，还应当按照国土空间规划有关法律、法规规定对违法建设当事人作出处罚", .impose⟩
theorem rule_dbf9364c4ded_28 (e : Evidence) :
    inspectCase check_dbf9364c4ded_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dbf9364c4ded_28.situation = .yes ∧ e.responseScope check_dbf9364c4ded_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dbf9364c4ded_28.branch e = .yes ∧
    e.record check_dbf9364c4ded_28.branch check_dbf9364c4ded_28.response = .yes :=
  documented_iff check_dbf9364c4ded_28 e
example : tests check_dbf9364c4ded_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
