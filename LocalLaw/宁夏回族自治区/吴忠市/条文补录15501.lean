import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第三十九条（节选）　违反本条例，有关法律、法规已有处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_04fb399c6b68_39 : Rule :=
  ⟨"违反本条例，有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_04fb399c6b68_39 (e : Evidence) :
    inspectCase check_04fb399c6b68_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_04fb399c6b68_39.situation = .yes ∧ e.responseScope check_04fb399c6b68_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_04fb399c6b68_39.branch e = .yes ∧
    e.record check_04fb399c6b68_39.branch check_04fb399c6b68_39.response = .yes :=
  documented_iff check_04fb399c6b68_39 e
example : tests check_04fb399c6b68_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第四十二条（节选）　违反本条例第十四条第三项、第十五条第二项规定，驾驶机动车未礼让行人的，处警告或者一百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_04fb399c6b68_42 : Rule :=
  ⟨"违反本条例第十四条第三项、第十五条第二项规定，驾驶机动车未礼让行人的", "处警告或者一百元罚款", .impose⟩
theorem rule_04fb399c6b68_42 (e : Evidence) :
    inspectCase check_04fb399c6b68_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_04fb399c6b68_42.situation = .yes ∧ e.responseScope check_04fb399c6b68_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_04fb399c6b68_42.branch e = .yes ∧
    e.record check_04fb399c6b68_42.branch check_04fb399c6b68_42.response = .yes :=
  documented_iff check_04fb399c6b68_42 e
example : tests check_04fb399c6b68_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第四十四条（节选）　违反本条例第十五条第三项、第十六条第二项规定，非机动车或者行人闯红灯的，处警告或者三十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_04fb399c6b68_44 : Rule :=
  ⟨"违反本条例第十五条第三项、第十六条第二项规定，非机动车或者行人闯红灯的", "处警告或者三十元罚款", .impose⟩
theorem rule_04fb399c6b68_44 (e : Evidence) :
    inspectCase check_04fb399c6b68_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_04fb399c6b68_44.situation = .yes ∧ e.responseScope check_04fb399c6b68_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_04fb399c6b68_44.branch e = .yes ∧
    e.record check_04fb399c6b68_44.branch check_04fb399c6b68_44.response = .yes :=
  documented_iff check_04fb399c6b68_44 e
example : tests check_04fb399c6b68_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第四十七条（节选）　违反本条例规定，构成违反治安管理行为的，由公安机关依法给予处罚；
明示条件分句·处罚条件及认定核对
-/
def check_04fb399c6b68_47 : Rule :=
  ⟨"违反本条例规定，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_04fb399c6b68_47 (e : Evidence) :
    inspectCase check_04fb399c6b68_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_04fb399c6b68_47.situation = .yes ∧ e.responseScope check_04fb399c6b68_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_04fb399c6b68_47.branch e = .yes ∧
    e.record check_04fb399c6b68_47.branch check_04fb399c6b68_47.response = .yes :=
  documented_iff check_04fb399c6b68_47 e
example : tests check_04fb399c6b68_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
