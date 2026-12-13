import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第五十六条（节选）　违反本条例规定，中药材种植养殖过程中使用剧毒、高毒农药或者超范围、超剂量使用农药、化肥等农业投入品的，由农业农村主管部门依据《中华人民共和国农产品质量安全法》、国务院《农药管理条例》等法律、行政法规的规定予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_67c369af68a3_56 : Rule :=
  ⟨"违反本条例规定，中药材种植养殖过程中使用剧毒、高毒农药或者超范围、超剂量使用农药、化肥等农业投入品的", "由农业农村主管部门依据《中华人民共和国农产品质量安全法》、国务院《农药管理条例》等法律、行政法规的规定予以处罚", .impose⟩
theorem rule_67c369af68a3_56 (e : Evidence) :
    inspectCase check_67c369af68a3_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67c369af68a3_56.situation = .yes ∧ e.responseScope check_67c369af68a3_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67c369af68a3_56.branch e = .yes ∧
    e.record check_67c369af68a3_56.branch check_67c369af68a3_56.response = .yes :=
  documented_iff check_67c369af68a3_56 e
example : tests check_67c369af68a3_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第四十四条（节选）　法律、法规对有吸毒行为记录的人员驾驶机动车、船舶、火车、轨道交通工具、航空器以及从事其他职业有限制规定的，依照其规定执行。
明列前提下的处理依据转引核对
-/
def check_1856cfe5cbc9_44 : Rule :=
  ⟨"法律、法规对有吸毒行为记录的人员驾驶机动车、船舶、火车、轨道交通工具、航空器以及从事其他职业有限制规定的", "依照其规定执行", .refer⟩
theorem rule_1856cfe5cbc9_44 (e : Evidence) :
    inspectCase check_1856cfe5cbc9_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1856cfe5cbc9_44.situation = .yes ∧ e.responseScope check_1856cfe5cbc9_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1856cfe5cbc9_44.branch e = .yes ∧
    e.record check_1856cfe5cbc9_44.branch check_1856cfe5cbc9_44.response = .yes :=
  documented_iff check_1856cfe5cbc9_44 e
example : tests check_1856cfe5cbc9_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第二十七条（节选）　违反本条例规定，造成自然保护区重大污染或者破坏事故，导致公私财产重大损失或者人身伤亡的严重后果，构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_a20a495ffee9_27 : Rule :=
  ⟨"违反本条例规定，造成自然保护区重大污染或者破坏事故，导致公私财产重大损失或者人身伤亡的严重后果，构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法追究刑事责任", .liability⟩
theorem rule_a20a495ffee9_27 (e : Evidence) :
    inspectCase check_a20a495ffee9_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a20a495ffee9_27.situation = .yes ∧ e.responseScope check_a20a495ffee9_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a20a495ffee9_27.branch e = .yes ∧
    e.record check_a20a495ffee9_27.branch check_a20a495ffee9_27.response = .yes :=
  documented_iff check_a20a495ffee9_27 e
example : tests check_a20a495ffee9_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
