import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第二十七条（节选）　携犬外出不遵守相关法律、法规规定，导致犬只伤亡的，由养犬人自行承担责任。
明示条件分句·追责前提及认定核对
-/
def check_989a2c6474d8_27 : Rule :=
  ⟨"携犬外出不遵守相关法律、法规规定，导致犬只伤亡的", "由养犬人自行承担责任", .liability⟩
theorem rule_989a2c6474d8_27 (e : Evidence) :
    inspectCase check_989a2c6474d8_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_989a2c6474d8_27.situation = .yes ∧ e.responseScope check_989a2c6474d8_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_989a2c6474d8_27.branch e = .yes ∧
    e.record check_989a2c6474d8_27.branch check_989a2c6474d8_27.response = .yes :=
  documented_iff check_989a2c6474d8_27 e
example : tests check_989a2c6474d8_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第三十条（节选）　违反本条例第十五条规定的，由公安机关责令限期改正，处200元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_989a2c6474d8_30 : Rule :=
  ⟨"违反本条例第十五条规定的", "由公安机关责令限期改正，处200元罚款", .impose⟩
theorem rule_989a2c6474d8_30 (e : Evidence) :
    inspectCase check_989a2c6474d8_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_989a2c6474d8_30.situation = .yes ∧ e.responseScope check_989a2c6474d8_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_989a2c6474d8_30.branch e = .yes ∧
    e.record check_989a2c6474d8_30.branch check_989a2c6474d8_30.response = .yes :=
  documented_iff check_989a2c6474d8_30 e
example : tests check_989a2c6474d8_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第三十一条（节选）　违反本条例第十六条规定的，由公安机关责令改正，处200元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_989a2c6474d8_31 : Rule :=
  ⟨"违反本条例第十六条规定的", "由公安机关责令改正，处200元罚款", .impose⟩
theorem rule_989a2c6474d8_31 (e : Evidence) :
    inspectCase check_989a2c6474d8_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_989a2c6474d8_31.situation = .yes ∧ e.responseScope check_989a2c6474d8_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_989a2c6474d8_31.branch e = .yes ∧
    e.record check_989a2c6474d8_31.branch check_989a2c6474d8_31.response = .yes :=
  documented_iff check_989a2c6474d8_31 e
example : tests check_989a2c6474d8_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第三十二条（节选）　违反本条例第十七条第一款规定的，由公安机关责令限期改正，处100元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_989a2c6474d8_32 : Rule :=
  ⟨"违反本条例第十七条第一款规定的", "由公安机关责令限期改正，处100元罚款", .impose⟩
theorem rule_989a2c6474d8_32 (e : Evidence) :
    inspectCase check_989a2c6474d8_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_989a2c6474d8_32.situation = .yes ∧ e.responseScope check_989a2c6474d8_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_989a2c6474d8_32.branch e = .yes ∧
    e.record check_989a2c6474d8_32.branch check_989a2c6474d8_32.response = .yes :=
  documented_iff check_989a2c6474d8_32 e
example : tests check_989a2c6474d8_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第三十六条（节选）　违反本条例第二十三条规定的，由公安机关给予警告，责令其改正；
明示条件分句·处罚条件及认定核对
-/
def check_989a2c6474d8_36 : Rule :=
  ⟨"违反本条例第二十三条规定的", "由公安机关给予警告，责令其改正", .impose⟩
theorem rule_989a2c6474d8_36 (e : Evidence) :
    inspectCase check_989a2c6474d8_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_989a2c6474d8_36.situation = .yes ∧ e.responseScope check_989a2c6474d8_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_989a2c6474d8_36.branch e = .yes ∧
    e.record check_989a2c6474d8_36.branch check_989a2c6474d8_36.response = .yes :=
  documented_iff check_989a2c6474d8_36 e
example : tests check_989a2c6474d8_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第十八条（节选）　因未履行或者未完全履行维修义务造成他人人身伤害、财产损失的，依法承担责任。
明示条件分句·追责前提及认定核对
-/
def check_683f3652a228_18 : Rule :=
  ⟨"因未履行或者未完全履行维修义务造成他人人身伤害、财产损失的", "依法承担责任", .liability⟩
theorem rule_683f3652a228_18 (e : Evidence) :
    inspectCase check_683f3652a228_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_683f3652a228_18.situation = .yes ∧ e.responseScope check_683f3652a228_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_683f3652a228_18.branch e = .yes ∧
    e.record check_683f3652a228_18.branch check_683f3652a228_18.response = .yes :=
  documented_iff check_683f3652a228_18 e
example : tests check_683f3652a228_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第五十二条（节选）　违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_2de1d706e95b_52 : Rule :=
  ⟨"违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_2de1d706e95b_52 (e : Evidence) :
    inspectCase check_2de1d706e95b_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2de1d706e95b_52.situation = .yes ∧ e.responseScope check_2de1d706e95b_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2de1d706e95b_52.branch e = .yes ∧
    e.record check_2de1d706e95b_52.branch check_2de1d706e95b_52.response = .yes :=
  documented_iff check_2de1d706e95b_52 e
example : tests check_2de1d706e95b_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第三十四条（节选）　违反本条例第十一条、第十二条、第二十五条、第三十一条的，由县级以上文物行政主管部门依照《中华人民共和国文物保护法》的有关规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_1205c19a06f3_34 : Rule :=
  ⟨"违反本条例第十一条、第十二条、第二十五条、第三十一条的", "由县级以上文物行政主管部门依照《中华人民共和国文物保护法》的有关规定进行处罚", .impose⟩
theorem rule_1205c19a06f3_34 (e : Evidence) :
    inspectCase check_1205c19a06f3_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1205c19a06f3_34.situation = .yes ∧ e.responseScope check_1205c19a06f3_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1205c19a06f3_34.branch e = .yes ∧
    e.record check_1205c19a06f3_34.branch check_1205c19a06f3_34.response = .yes :=
  documented_iff check_1205c19a06f3_34 e
example : tests check_1205c19a06f3_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第五十三条（节选）　违反本条例的规定，挪用住宅专项维修资金的，由县级以上住房城乡建设部门追回挪用的住宅专项维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_d9b6de488bcc_53 : Rule :=
  ⟨"违反本条例的规定，挪用住宅专项维修资金的", "由县级以上住房城乡建设部门追回挪用的住宅专项维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款", .impose⟩
theorem rule_d9b6de488bcc_53 (e : Evidence) :
    inspectCase check_d9b6de488bcc_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d9b6de488bcc_53.situation = .yes ∧ e.responseScope check_d9b6de488bcc_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d9b6de488bcc_53.branch e = .yes ∧
    e.record check_d9b6de488bcc_53.branch check_d9b6de488bcc_53.response = .yes :=
  documented_iff check_d9b6de488bcc_53 e
example : tests check_d9b6de488bcc_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第七条（节选）　鼓励单位和个人对道路交通违法及交通肇事行为进行举报，公安机关交通管理部门对社会公众提供的视听资料等证据材料进行调查核实后，可对违法车辆的所有人或者管理人依法予以行政处罚，能够确定驾驶人的，对驾驶人依法予以行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_fbea430a187b_7 : Rule :=
  ⟨"鼓励单位和个人对道路交通违法及交通肇事行为进行举报，公安机关交通管理部门对社会公众提供的视听资料等证据材料进行调查核实后，可对违法车辆的所有人或者管理人依法予以行政处罚，能够确定驾驶人的", "对驾驶人依法予以行政处罚", .impose⟩
theorem rule_fbea430a187b_7 (e : Evidence) :
    inspectCase check_fbea430a187b_7 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbea430a187b_7.situation = .yes ∧ e.responseScope check_fbea430a187b_7.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbea430a187b_7.branch e = .yes ∧
    e.record check_fbea430a187b_7.branch check_fbea430a187b_7.response = .yes :=
  documented_iff check_fbea430a187b_7 e
example : tests check_fbea430a187b_7 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
