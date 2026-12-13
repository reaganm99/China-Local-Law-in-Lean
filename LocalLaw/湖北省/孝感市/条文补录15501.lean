import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第二十八条（节选）　违反本条例第十七条第二款规定，伪造、变造或者使用伪造、变造的电动自行车号牌的，由公安机关交通管理部门处二百元罚款，并收缴号牌；
明示条件分句·处罚条件及认定核对
-/
def check_7637e0731276_28 : Rule :=
  ⟨"违反本条例第十七条第二款规定，伪造、变造或者使用伪造、变造的电动自行车号牌的", "由公安机关交通管理部门处二百元罚款，并收缴号牌", .impose⟩
theorem rule_7637e0731276_28 (e : Evidence) :
    inspectCase check_7637e0731276_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7637e0731276_28.situation = .yes ∧ e.responseScope check_7637e0731276_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7637e0731276_28.branch e = .yes ∧
    e.record check_7637e0731276_28.branch check_7637e0731276_28.response = .yes :=
  documented_iff check_7637e0731276_28 e
example : tests check_7637e0731276_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第二十九条（节选）　违反本条例第二十二条第二款规定，停放电动自行车妨碍其他车辆、行人通行的，由城市管理部门处警告或者二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_7637e0731276_29 : Rule :=
  ⟨"违反本条例第二十二条第二款规定，停放电动自行车妨碍其他车辆、行人通行的", "由城市管理部门处警告或者二十元罚款", .impose⟩
theorem rule_7637e0731276_29 (e : Evidence) :
    inspectCase check_7637e0731276_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7637e0731276_29.situation = .yes ∧ e.responseScope check_7637e0731276_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7637e0731276_29.branch e = .yes ∧
    e.record check_7637e0731276_29.branch check_7637e0731276_29.response = .yes :=
  documented_iff check_7637e0731276_29 e
example : tests check_7637e0731276_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第三十条（节选）　违反本条例第二十三条规定，危害消防安全的，由消防救援机构依照《中华人民共和国消防法》等有关法律、法规规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_7637e0731276_30 : Rule :=
  ⟨"违反本条例第二十三条规定，危害消防安全的", "由消防救援机构依照《中华人民共和国消防法》等有关法律、法规规定处罚", .impose⟩
theorem rule_7637e0731276_30 (e : Evidence) :
    inspectCase check_7637e0731276_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7637e0731276_30.situation = .yes ∧ e.responseScope check_7637e0731276_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7637e0731276_30.branch e = .yes ∧
    e.record check_7637e0731276_30.branch check_7637e0731276_30.response = .yes :=
  documented_iff check_7637e0731276_30 e
example : tests check_7637e0731276_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
