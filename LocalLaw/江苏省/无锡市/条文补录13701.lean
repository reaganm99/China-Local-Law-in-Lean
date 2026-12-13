import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第三十二条（节选）　违反本条例第二十一条第一款规定的，责令改正，处违法生产、销售产品货值金额百分之十以上等值以下的罚款；有违法所得的，并处没收违法所得；情节严重的，吊销营业执照。
责令事项及前提核对
-/
def check_c211ec5f449d_32 : Rule :=
  ⟨"违反本条例第二十一条第一款规定的", "责令改正，处违法生产、销售产品货值金额百分之十以上等值以下的罚款", .rectify⟩
theorem rule_c211ec5f449d_32 (e : Evidence) :
    inspectCase check_c211ec5f449d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c211ec5f449d_32.situation = .yes ∧ e.responseScope check_c211ec5f449d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c211ec5f449d_32.branch e = .yes ∧
    e.record check_c211ec5f449d_32.branch check_c211ec5f449d_32.response = .yes :=
  documented_iff check_c211ec5f449d_32 e
example : tests check_c211ec5f449d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第三十三条（节选）　违反本条例第二十二条、第二十三条规定的，责令改正；逾期不改、情节严重的，责令停止销售，处违法销售产品货值金额百分之三十以下的罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_c211ec5f449d_33 : Rule :=
  ⟨"违反本条例第二十二条、第二十三条规定的", "责令改正", .rectify⟩
theorem rule_c211ec5f449d_33 (e : Evidence) :
    inspectCase check_c211ec5f449d_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c211ec5f449d_33.situation = .yes ∧ e.responseScope check_c211ec5f449d_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c211ec5f449d_33.branch e = .yes ∧
    e.record check_c211ec5f449d_33.branch check_c211ec5f449d_33.response = .yes :=
  documented_iff check_c211ec5f449d_33 e
example : tests check_c211ec5f449d_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第三十五条（节选）　违反本条例第二十八条第二款规定的，处该批产品货值金额等值以上三倍以下的罚款；有违法所得的，并处没收违法所得。
处罚条件及认定核对
-/
def check_c211ec5f449d_35 : Rule :=
  ⟨"违反本条例第二十八条第二款规定的", "处该批产品货值金额等值以上三倍以下的罚款", .impose⟩
theorem rule_c211ec5f449d_35 (e : Evidence) :
    inspectCase check_c211ec5f449d_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c211ec5f449d_35.situation = .yes ∧ e.responseScope check_c211ec5f449d_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c211ec5f449d_35.branch e = .yes ∧
    e.record check_c211ec5f449d_35.branch check_c211ec5f449d_35.response = .yes :=
  documented_iff check_c211ec5f449d_35 e
example : tests check_c211ec5f449d_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第三十六条（节选）　违反本条例第二十九条第二款规定的，责令改正，没收违法生产的标识，可以并处违法承印、制作、提供标识货值金额等值以上三倍以下的罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_c211ec5f449d_36 : Rule :=
  ⟨"违反本条例第二十九条第二款规定的", "责令改正，没收违法生产的标识，可以并处违法承印、制作、提供标识货值金额等值以上三倍以下的罚款", .rectify⟩
theorem rule_c211ec5f449d_36 (e : Evidence) :
    inspectCase check_c211ec5f449d_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c211ec5f449d_36.situation = .yes ∧ e.responseScope check_c211ec5f449d_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c211ec5f449d_36.branch e = .yes ∧
    e.record check_c211ec5f449d_36.branch check_c211ec5f449d_36.response = .yes :=
  documented_iff check_c211ec5f449d_36 e
example : tests check_c211ec5f449d_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第二十五条（节选）　违反本规定，有关法律法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_4d530027a2df_25 : Rule :=
  ⟨"违反本规定，有关法律法规有处罚规定的", "从其规定", .refer⟩
theorem rule_4d530027a2df_25 (e : Evidence) :
    inspectCase check_4d530027a2df_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d530027a2df_25.situation = .yes ∧ e.responseScope check_4d530027a2df_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d530027a2df_25.branch e = .yes ∧
    e.record check_4d530027a2df_25.branch check_4d530027a2df_25.response = .yes :=
  documented_iff check_4d530027a2df_25 e
example : tests check_4d530027a2df_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第二十二条（节选）　对违反《中华人民共和国集会游行示威法》和本办法的，依法追究集会、游行、示威负责人或者直接责任人的法律责任。
追责前提及认定核对
-/
def check_f5dd9a29fb18_22 : Rule :=
  ⟨"对违反《中华人民共和国集会游行示威法》和本办法的", "依法追究集会、游行、示威负责人或者直接责任人的法律责任", .liability⟩
theorem rule_f5dd9a29fb18_22 (e : Evidence) :
    inspectCase check_f5dd9a29fb18_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5dd9a29fb18_22.situation = .yes ∧ e.responseScope check_f5dd9a29fb18_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5dd9a29fb18_22.branch e = .yes ∧
    e.record check_f5dd9a29fb18_22.branch check_f5dd9a29fb18_22.response = .yes :=
  documented_iff check_f5dd9a29fb18_22 e
example : tests check_f5dd9a29fb18_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第二十五条（节选）　政府有关行政部门的工作人员违反本条例的规定，妨碍工会劳动法律监督工作的，由同级工会或者上级工会提请所在单位或者行政监察部门责令改正；情节严重的，给予行政处分。
责令事项及前提核对
-/
def check_1537a836cdbf_25 : Rule :=
  ⟨"政府有关行政部门的工作人员违反本条例的规定，妨碍工会劳动法律监督工作的", "由同级工会或者上级工会提请所在单位或者行政监察部门责令改正", .rectify⟩
theorem rule_1537a836cdbf_25 (e : Evidence) :
    inspectCase check_1537a836cdbf_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1537a836cdbf_25.situation = .yes ∧ e.responseScope check_1537a836cdbf_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1537a836cdbf_25.branch e = .yes ∧
    e.record check_1537a836cdbf_25.branch check_1537a836cdbf_25.response = .yes :=
  documented_iff check_1537a836cdbf_25 e
example : tests check_1537a836cdbf_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第四十九条（节选）　违反本条例第十一条第一款、第三十条规定，造成供水、排水、供电、供气、供热、通信、广播电视等地下管线损坏的，由市政园林部门或者其他有关行政主管部门按照有关法律、法规的规定处罚；造成的损失，应当予以赔偿。
处罚条件及认定核对
-/
def check_ba9e1a2068c9_49 : Rule :=
  ⟨"违反本条例第十一条第一款、第三十条规定，造成供水、排水、供电、供气、供热、通信、广播电视等地下管线损坏的", "由市政园林部门或者其他有关行政主管部门按照有关法律、法规的规定处罚", .impose⟩
theorem rule_ba9e1a2068c9_49 (e : Evidence) :
    inspectCase check_ba9e1a2068c9_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ba9e1a2068c9_49.situation = .yes ∧ e.responseScope check_ba9e1a2068c9_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ba9e1a2068c9_49.branch e = .yes ∧
    e.record check_ba9e1a2068c9_49.branch check_ba9e1a2068c9_49.response = .yes :=
  documented_iff check_ba9e1a2068c9_49 e
example : tests check_ba9e1a2068c9_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第二十二条（节选）　凡捏造事实、制造伪证，利用举报诬告陷害他人，构成犯罪的，应当依法追究其刑事责任；属违法违纪的，提出检察建议，移送有关机关处理。
追责前提及认定核对
-/
def check_814abf84965b_22 : Rule :=
  ⟨"凡捏造事实、制造伪证，利用举报诬告陷害他人，构成犯罪的", "应当依法追究其刑事责任", .liability⟩
theorem rule_814abf84965b_22 (e : Evidence) :
    inspectCase check_814abf84965b_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_814abf84965b_22.situation = .yes ∧ e.responseScope check_814abf84965b_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_814abf84965b_22.branch e = .yes ∧
    e.record check_814abf84965b_22.branch check_814abf84965b_22.response = .yes :=
  documented_iff check_814abf84965b_22 e
example : tests check_814abf84965b_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第二十五条（节选）　受理举报的工作人员滥用职权、徇私舞弊或者泄露国家机密，构成犯罪的，应当依法追究刑事责任。
追责前提及认定核对
-/
def check_814abf84965b_25 : Rule :=
  ⟨"受理举报的工作人员滥用职权、徇私舞弊或者泄露国家机密，构成犯罪的", "应当依法追究刑事责任", .liability⟩
theorem rule_814abf84965b_25 (e : Evidence) :
    inspectCase check_814abf84965b_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_814abf84965b_25.situation = .yes ∧ e.responseScope check_814abf84965b_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_814abf84965b_25.branch e = .yes ∧
    e.record check_814abf84965b_25.branch check_814abf84965b_25.response = .yes :=
  documented_iff check_814abf84965b_25 e
example : tests check_814abf84965b_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第六十五条（节选）　违反本条例第十一条第二款、第十六条第一款规定，未及时移交有关财物、档案资料、印章的，由街道办事处（镇人民政府）责令限期改正；造成严重后果的，依法追究相应的法律责任。
责令事项及前提核对
-/
def check_0ff0fc08b1af_65 : Rule :=
  ⟨"违反本条例第十一条第二款、第十六条第一款规定，未及时移交有关财物、档案资料、印章的", "由街道办事处（镇人民政府）责令限期改正", .rectify⟩
theorem rule_0ff0fc08b1af_65 (e : Evidence) :
    inspectCase check_0ff0fc08b1af_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ff0fc08b1af_65.situation = .yes ∧ e.responseScope check_0ff0fc08b1af_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ff0fc08b1af_65.branch e = .yes ∧
    e.record check_0ff0fc08b1af_65.branch check_0ff0fc08b1af_65.response = .yes :=
  documented_iff check_0ff0fc08b1af_65 e
example : tests check_0ff0fc08b1af_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第二十七条（节选）　司法、监察、审计等国家机关从事预防职务犯罪工作的人员违反本条例规定的，依照有关法律和规定由主管部门给予处分；滥用职权，玩忽职守，构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_5aa3f0165e47_27 : Rule :=
  ⟨"司法、监察、审计等国家机关从事预防职务犯罪工作的人员违反本条例规定的", "依照有关法律和规定由主管部门给予处分", .refer⟩
theorem rule_5aa3f0165e47_27 (e : Evidence) :
    inspectCase check_5aa3f0165e47_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5aa3f0165e47_27.situation = .yes ∧ e.responseScope check_5aa3f0165e47_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5aa3f0165e47_27.branch e = .yes ∧
    e.record check_5aa3f0165e47_27.branch check_5aa3f0165e47_27.response = .yes :=
  documented_iff check_5aa3f0165e47_27 e
example : tests check_5aa3f0165e47_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
