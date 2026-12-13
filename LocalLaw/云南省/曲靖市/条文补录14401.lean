import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第三十七条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_0fee583408cd_37 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_0fee583408cd_37 (e : Evidence) :
    inspectCase check_0fee583408cd_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0fee583408cd_37.situation = .yes ∧ e.responseScope check_0fee583408cd_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0fee583408cd_37.branch e = .yes ∧
    e.record check_0fee583408cd_37.branch check_0fee583408cd_37.response = .yes :=
  documented_iff check_0fee583408cd_37 e
example : tests check_0fee583408cd_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第三十四条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_d9f392250866_34 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_d9f392250866_34 (e : Evidence) :
    inspectCase check_d9f392250866_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d9f392250866_34.situation = .yes ∧ e.responseScope check_d9f392250866_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d9f392250866_34.branch e = .yes ∧
    e.record check_d9f392250866_34.branch check_d9f392250866_34.response = .yes :=
  documented_iff check_d9f392250866_34 e
example : tests check_d9f392250866_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
