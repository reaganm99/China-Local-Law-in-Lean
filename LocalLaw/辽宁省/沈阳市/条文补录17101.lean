import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第四十一条（节选）　违反本条例规定，损害城市排水设施构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_e391dbe112de_41 : Rule :=
  ⟨"违反本条例规定，损害城市排水设施构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e391dbe112de_41 (e : Evidence) :
    inspectCase check_e391dbe112de_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e391dbe112de_41.situation = .yes ∧ e.responseScope check_e391dbe112de_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e391dbe112de_41.branch e = .yes ∧
    e.record check_e391dbe112de_41.branch check_e391dbe112de_41.response = .yes :=
  documented_iff check_e391dbe112de_41 e
example : tests check_e391dbe112de_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第四十三条（节选）　市政设施行政管理人员玩忽职守、滥用职权、徇私舞弊的，视其情节给予行政处分；
明列前提下的处分对象及认定核对
-/
def check_986a460e49dd_43 : Rule :=
  ⟨"市政设施行政管理人员玩忽职守、滥用职权、徇私舞弊的", "视其情节给予行政处分", .discipline⟩
theorem rule_986a460e49dd_43 (e : Evidence) :
    inspectCase check_986a460e49dd_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_986a460e49dd_43.situation = .yes ∧ e.responseScope check_986a460e49dd_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_986a460e49dd_43.branch e = .yes ∧
    e.record check_986a460e49dd_43.branch check_986a460e49dd_43.response = .yes :=
  documented_iff check_986a460e49dd_43 e
example : tests check_986a460e49dd_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第五十二条（节选）　违反本条例第二十三条第三款规定，生产经营单位委托不具备相应安全生产条件或者资质的单位、个人从事危险作业或者承揽作业的，责令限期改正。
明列前提下的责令事项及前提核对
-/
def check_0d54bd2d8dd6_52 : Rule :=
  ⟨"违反本条例第二十三条第三款规定，生产经营单位委托不具备相应安全生产条件或者资质的单位、个人从事危险作业或者承揽作业的", "责令限期改正", .rectify⟩
theorem rule_0d54bd2d8dd6_52 (e : Evidence) :
    inspectCase check_0d54bd2d8dd6_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d54bd2d8dd6_52.situation = .yes ∧ e.responseScope check_0d54bd2d8dd6_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d54bd2d8dd6_52.branch e = .yes ∧
    e.record check_0d54bd2d8dd6_52.branch check_0d54bd2d8dd6_52.response = .yes :=
  documented_iff check_0d54bd2d8dd6_52 e
example : tests check_0d54bd2d8dd6_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第二十七条（节选）　违反本条例第二十二条第二款规定，向林地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成林地污染的清淤底泥、尾矿、矿渣等的，依照《中华人民共和国生态环境法典》的有关规定处罚。
明列前提下的处理依据转引核对
-/
def check_ea5a2d1917e1_27 : Rule :=
  ⟨"违反本条例第二十二条第二款规定，向林地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成林地污染的清淤底泥、尾矿、矿渣等的", "依照《中华人民共和国生态环境法典》的有关规定处罚", .refer⟩
theorem rule_ea5a2d1917e1_27 (e : Evidence) :
    inspectCase check_ea5a2d1917e1_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea5a2d1917e1_27.situation = .yes ∧ e.responseScope check_ea5a2d1917e1_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea5a2d1917e1_27.branch e = .yes ∧
    e.record check_ea5a2d1917e1_27.branch check_ea5a2d1917e1_27.response = .yes :=
  documented_iff check_ea5a2d1917e1_27 e
example : tests check_ea5a2d1917e1_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第三十二条（节选）　档案行政执法人员徇私舞弊、玩忽职守，造成损失的，根据情节轻重给予行政处分。
明列前提下的处分对象及认定核对
-/
def check_f70145dd7620_32 : Rule :=
  ⟨"档案行政执法人员徇私舞弊、玩忽职守，造成损失的", "根据情节轻重给予行政处分", .discipline⟩
theorem rule_f70145dd7620_32 (e : Evidence) :
    inspectCase check_f70145dd7620_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f70145dd7620_32.situation = .yes ∧ e.responseScope check_f70145dd7620_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f70145dd7620_32.branch e = .yes ∧
    e.record check_f70145dd7620_32.branch check_f70145dd7620_32.response = .yes :=
  documented_iff check_f70145dd7620_32 e
example : tests check_f70145dd7620_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
