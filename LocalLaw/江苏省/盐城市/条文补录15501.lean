import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第四十一条（节选）　违反本条例第十五条第一款规定，擅自设置、停用、撤除道路停车泊位，或者设置障碍影响机动车在道路停车泊位内停车的，由公安机关交通管理部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_03b784ddc9c4_41 : Rule :=
  ⟨"违反本条例第十五条第一款规定，擅自设置、停用、撤除道路停车泊位，或者设置障碍影响机动车在道路停车泊位内停车的", "由公安机关交通管理部门责令限期改正", .rectify⟩
theorem rule_03b784ddc9c4_41 (e : Evidence) :
    inspectCase check_03b784ddc9c4_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03b784ddc9c4_41.situation = .yes ∧ e.responseScope check_03b784ddc9c4_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03b784ddc9c4_41.branch e = .yes ∧
    e.record check_03b784ddc9c4_41.branch check_03b784ddc9c4_41.response = .yes :=
  documented_iff check_03b784ddc9c4_41 e
example : tests check_03b784ddc9c4_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第五十五条（节选）　违反本条例第二十九条规定，用人单位未缴纳残疾人就业保障金的，由税务机关提交同级财政部门，由财政部门予以警告，责令限期缴纳；
明示条件分句·处罚条件及认定核对
-/
def check_2b8fd40a3316_55 : Rule :=
  ⟨"违反本条例第二十九条规定，用人单位未缴纳残疾人就业保障金的", "由税务机关提交同级财政部门，由财政部门予以警告，责令限期缴纳", .impose⟩
theorem rule_2b8fd40a3316_55 (e : Evidence) :
    inspectCase check_2b8fd40a3316_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b8fd40a3316_55.situation = .yes ∧ e.responseScope check_2b8fd40a3316_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b8fd40a3316_55.branch e = .yes ∧
    e.record check_2b8fd40a3316_55.branch check_2b8fd40a3316_55.response = .yes :=
  documented_iff check_2b8fd40a3316_55 e
example : tests check_2b8fd40a3316_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第六十条（节选）　违反本条例第四十九条第一款规定，给他人造成损害的，依法承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_f185a5f37f86_60 : Rule :=
  ⟨"违反本条例第四十九条第一款规定，给他人造成损害的", "依法承担民事责任", .liability⟩
theorem rule_f185a5f37f86_60 (e : Evidence) :
    inspectCase check_f185a5f37f86_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f185a5f37f86_60.situation = .yes ∧ e.responseScope check_f185a5f37f86_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f185a5f37f86_60.branch e = .yes ∧
    e.record check_f185a5f37f86_60.branch check_f185a5f37f86_60.response = .yes :=
  documented_iff check_f185a5f37f86_60 e
example : tests check_f185a5f37f86_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第三十六条（节选）　违反本条例第十九条第一项规定，在革命遗址和纪念设施保护范围内，从事有损环境和氛围的娱乐、健身活动以及商业活动的，由文物主管部门或者烈士褒扬主管部门给予批评教育，责令改正；
明示条件分句·责令事项及前提核对
-/
def check_5af94f86c7f5_36 : Rule :=
  ⟨"违反本条例第十九条第一项规定，在革命遗址和纪念设施保护范围内，从事有损环境和氛围的娱乐、健身活动以及商业活动的", "由文物主管部门或者烈士褒扬主管部门给予批评教育，责令改正", .rectify⟩
theorem rule_5af94f86c7f5_36 (e : Evidence) :
    inspectCase check_5af94f86c7f5_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5af94f86c7f5_36.situation = .yes ∧ e.responseScope check_5af94f86c7f5_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5af94f86c7f5_36.branch e = .yes ∧
    e.record check_5af94f86c7f5_36.branch check_5af94f86c7f5_36.response = .yes :=
  documented_iff check_5af94f86c7f5_36 e
example : tests check_5af94f86c7f5_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
