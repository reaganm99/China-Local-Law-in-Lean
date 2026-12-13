import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第四十五条（节选）　违反本条例第三十一条第二款规定，利用全民健身活动从事宣扬封建迷信、违背社会公德、扰乱公共秩序、损害公民身心健康的活动的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_213cdfb1590b_45 : Rule :=
  ⟨"违反本条例第三十一条第二款规定，利用全民健身活动从事宣扬封建迷信、违背社会公德、扰乱公共秩序、损害公民身心健康的活动的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_213cdfb1590b_45 (e : Evidence) :
    inspectCase check_213cdfb1590b_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_213cdfb1590b_45.situation = .yes ∧ e.responseScope check_213cdfb1590b_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_213cdfb1590b_45.branch e = .yes ∧
    e.record check_213cdfb1590b_45.branch check_213cdfb1590b_45.response = .yes :=
  documented_iff check_213cdfb1590b_45 e
example : tests check_213cdfb1590b_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文节选
第十四条（节选）　违反本条例第八条第一款规定，行人进入城市快速路的，由市公安机关交通管理部门处警告或者二十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_1dec30e61c4c_14 : Rule :=
  ⟨"违反本条例第八条第一款规定，行人进入城市快速路的", "由市公安机关交通管理部门处警告或者二十元罚款", .impose⟩
theorem rule_1dec30e61c4c_14 (e : Evidence) :
    inspectCase check_1dec30e61c4c_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1dec30e61c4c_14.situation = .yes ∧ e.responseScope check_1dec30e61c4c_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1dec30e61c4c_14.branch e = .yes ∧
    e.record check_1dec30e61c4c_14.branch check_1dec30e61c4c_14.response = .yes :=
  documented_iff check_1dec30e61c4c_14 e
example : tests check_1dec30e61c4c_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第五十一条（节选）　采取威胁、侮辱、殴打等方式打击报复劝阻人、举报人、投诉人，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d81e3b84bb66_51 : Rule :=
  ⟨"采取威胁、侮辱、殴打等方式打击报复劝阻人、举报人、投诉人，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_d81e3b84bb66_51 (e : Evidence) :
    inspectCase check_d81e3b84bb66_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d81e3b84bb66_51.situation = .yes ∧ e.responseScope check_d81e3b84bb66_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d81e3b84bb66_51.branch e = .yes ∧
    e.record check_d81e3b84bb66_51.branch check_d81e3b84bb66_51.response = .yes :=
  documented_iff check_d81e3b84bb66_51 e
example : tests check_d81e3b84bb66_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
