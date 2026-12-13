import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第二十八条（节选）　违反本条例规定，造成重大农业环境污染事故，导致公私财产重大损失或者人身伤亡等严重后果，构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_38c2bb4ab0e1_28 : Rule :=
  ⟨"违反本条例规定，造成重大农业环境污染事故，导致公私财产重大损失或者人身伤亡等严重后果，构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法追究刑事责任", .liability⟩
theorem rule_38c2bb4ab0e1_28 (e : Evidence) :
    inspectCase check_38c2bb4ab0e1_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38c2bb4ab0e1_28.situation = .yes ∧ e.responseScope check_38c2bb4ab0e1_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38c2bb4ab0e1_28.branch e = .yes ∧
    e.record check_38c2bb4ab0e1_28.branch check_38c2bb4ab0e1_28.response = .yes :=
  documented_iff check_38c2bb4ab0e1_28 e
example : tests check_38c2bb4ab0e1_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第二十六条（节选）　由于当事人一方的过错，造成合同不能履行或者不能完全履行的，由有过错的一方承担违约责任；
明列前提下的追责前提及认定核对
-/
def check_3b4bc875ad85_26 : Rule :=
  ⟨"由于当事人一方的过错，造成合同不能履行或者不能完全履行的", "由有过错的一方承担违约责任", .liability⟩
theorem rule_3b4bc875ad85_26 (e : Evidence) :
    inspectCase check_3b4bc875ad85_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b4bc875ad85_26.situation = .yes ∧ e.responseScope check_3b4bc875ad85_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b4bc875ad85_26.branch e = .yes ∧
    e.record check_3b4bc875ad85_26.branch check_3b4bc875ad85_26.response = .yes :=
  documented_iff check_3b4bc875ad85_26 e
example : tests check_3b4bc875ad85_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第六十一条（节选）　违反本条例第二十五条第二款规定，将城镇生活垃圾、工业废物、重金属或者其他有毒有害物质含量超标的污水和污泥直接用作肥料的，由县级以上人民政府农业农村主管部门责令改正；
明列前提下的责令事项及前提核对
-/
def check_47c7ed41ecfb_61 : Rule :=
  ⟨"违反本条例第二十五条第二款规定，将城镇生活垃圾、工业废物、重金属或者其他有毒有害物质含量超标的污水和污泥直接用作肥料的", "由县级以上人民政府农业农村主管部门责令改正", .rectify⟩
theorem rule_47c7ed41ecfb_61 (e : Evidence) :
    inspectCase check_47c7ed41ecfb_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47c7ed41ecfb_61.situation = .yes ∧ e.responseScope check_47c7ed41ecfb_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47c7ed41ecfb_61.branch e = .yes ∧
    e.record check_47c7ed41ecfb_61.branch check_47c7ed41ecfb_61.response = .yes :=
  documented_iff check_47c7ed41ecfb_61 e
example : tests check_47c7ed41ecfb_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第三十九条（节选）　在封山育林、封山护林区和封山育林、封山护林期内砍柴、采挖药材、挖取树蔸、移植树木、挖石、取土，致使林木受到毁坏的，责令违法责任人赔偿损失，补种毁林株数三倍以下的树木，可处以毁坏树木价值三倍以下罚款。
明列前提下的赔偿和致损归属核对
-/
def check_62b6d113b4d1_39 : Rule :=
  ⟨"在封山育林、封山护林区和封山育林、封山护林期内砍柴、采挖药材、挖取树蔸、移植树木、挖石、取土，致使林木受到毁坏的", "责令违法责任人赔偿损失，补种毁林株数三倍以下的树木，可处以毁坏树木价值三倍以下罚款", .compensate⟩
theorem rule_62b6d113b4d1_39 (e : Evidence) :
    inspectCase check_62b6d113b4d1_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62b6d113b4d1_39.situation = .yes ∧ e.responseScope check_62b6d113b4d1_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62b6d113b4d1_39.branch e = .yes ∧
    e.record check_62b6d113b4d1_39.branch check_62b6d113b4d1_39.response = .yes :=
  documented_iff check_62b6d113b4d1_39 e
example : tests check_62b6d113b4d1_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第四十七条（节选）　承运人知道或者应当知道是烟草专卖品而为无准运证、无有效供货发票的单位、个人运输烟草专卖品的，没收违法所得，可并处以违法运输的烟草专卖品总值10％以上20％以下的罚款。
明列前提下的处罚条件及认定核对
-/
def check_4d61dcf6cbba_47 : Rule :=
  ⟨"承运人知道或者应当知道是烟草专卖品而为无准运证、无有效供货发票的单位、个人运输烟草专卖品的", "没收违法所得，可并处以违法运输的烟草专卖品总值10％以上20％以下的罚款", .impose⟩
theorem rule_4d61dcf6cbba_47 (e : Evidence) :
    inspectCase check_4d61dcf6cbba_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d61dcf6cbba_47.situation = .yes ∧ e.responseScope check_4d61dcf6cbba_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d61dcf6cbba_47.branch e = .yes ∧
    e.record check_4d61dcf6cbba_47.branch check_4d61dcf6cbba_47.response = .yes :=
  documented_iff check_4d61dcf6cbba_47 e
example : tests check_4d61dcf6cbba_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第二十五条（节选）　违反本规定第十四条规定，购置超声诊断和染色体检测等具有鉴定胎儿性别功能的设备，不按照规定报送备案的，由县级以上人民政府卫生行政部门或者人口和计划生育行政部门依据职权责令限期改正；
明列前提下的责令事项及前提核对
-/
def check_ff5086ee6d4a_25 : Rule :=
  ⟨"违反本规定第十四条规定，购置超声诊断和染色体检测等具有鉴定胎儿性别功能的设备，不按照规定报送备案的", "由县级以上人民政府卫生行政部门或者人口和计划生育行政部门依据职权责令限期改正", .rectify⟩
theorem rule_ff5086ee6d4a_25 (e : Evidence) :
    inspectCase check_ff5086ee6d4a_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff5086ee6d4a_25.situation = .yes ∧ e.responseScope check_ff5086ee6d4a_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff5086ee6d4a_25.branch e = .yes ∧
    e.record check_ff5086ee6d4a_25.branch check_ff5086ee6d4a_25.response = .yes :=
  documented_iff check_ff5086ee6d4a_25 e
example : tests check_ff5086ee6d4a_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第六十八条（节选）　饮酒后驾驶机动车的，处1300元罚款。
明列前提下的处罚条件及认定核对
-/
def check_2ae4e0e4396f_68 : Rule :=
  ⟨"饮酒后驾驶机动车的", "处1300元罚款", .impose⟩
theorem rule_2ae4e0e4396f_68 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_68.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_68.branch e = .yes ∧
    e.record check_2ae4e0e4396f_68.branch check_2ae4e0e4396f_68.response = .yes :=
  documented_iff check_2ae4e0e4396f_68 e
example : tests check_2ae4e0e4396f_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第七十五条（节选）　驾驶拼装或者已达到报废标准的机动车上道路行驶，驾驶摩托车、拖拉机的，处500元罚款；
明列前提下的处罚条件及认定核对
-/
def check_2ae4e0e4396f_75 : Rule :=
  ⟨"驾驶拼装或者已达到报废标准的机动车上道路行驶，驾驶摩托车、拖拉机的", "处500元罚款", .impose⟩
theorem rule_2ae4e0e4396f_75 (e : Evidence) :
    inspectCase check_2ae4e0e4396f_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae4e0e4396f_75.situation = .yes ∧ e.responseScope check_2ae4e0e4396f_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae4e0e4396f_75.branch e = .yes ∧
    e.record check_2ae4e0e4396f_75.branch check_2ae4e0e4396f_75.response = .yes :=
  documented_iff check_2ae4e0e4396f_75 e
example : tests check_2ae4e0e4396f_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
