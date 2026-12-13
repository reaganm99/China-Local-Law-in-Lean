import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第六十条（节选）　乘客违反本条例第二十四条规定，构成违反治安管理行为的，由公安机关依法给予治安处罚；
明示条件分句·处罚条件及认定核对
-/
def check_27b225a0a9f6_60 : Rule :=
  ⟨"乘客违反本条例第二十四条规定，构成违反治安管理行为的", "由公安机关依法给予治安处罚", .impose⟩
theorem rule_27b225a0a9f6_60 (e : Evidence) :
    inspectCase check_27b225a0a9f6_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27b225a0a9f6_60.situation = .yes ∧ e.responseScope check_27b225a0a9f6_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27b225a0a9f6_60.branch e = .yes ∧
    e.record check_27b225a0a9f6_60.branch check_27b225a0a9f6_60.response = .yes :=
  documented_iff check_27b225a0a9f6_60 e
example : tests check_27b225a0a9f6_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第三十八条（节选）　对见义勇为人员及其亲属进行打击报复，损害见义勇为人员名誉、荣誉或者造成人身伤害、财产损失，构成违反治安管理行为的，由公安机关依法予以治安管理处罚；
明示条件分句·处罚条件及认定核对
-/
def check_4c1e339b97ca_38 : Rule :=
  ⟨"对见义勇为人员及其亲属进行打击报复，损害见义勇为人员名誉、荣誉或者造成人身伤害、财产损失，构成违反治安管理行为的", "由公安机关依法予以治安管理处罚", .impose⟩
theorem rule_4c1e339b97ca_38 (e : Evidence) :
    inspectCase check_4c1e339b97ca_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c1e339b97ca_38.situation = .yes ∧ e.responseScope check_4c1e339b97ca_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c1e339b97ca_38.branch e = .yes ∧
    e.record check_4c1e339b97ca_38.branch check_4c1e339b97ca_38.response = .yes :=
  documented_iff check_4c1e339b97ca_38 e
example : tests check_4c1e339b97ca_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
