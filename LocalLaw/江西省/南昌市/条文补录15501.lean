import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第四十二条（节选）　违反本条例第十四条第一款规定，单位逾期不缴或者少缴住房公积金的，由管理中心责令限期缴存；
明示条件分句·责令事项及前提核对
-/
def check_f9e05c0efb2a_42 : Rule :=
  ⟨"违反本条例第十四条第一款规定，单位逾期不缴或者少缴住房公积金的", "由管理中心责令限期缴存", .rectify⟩
theorem rule_f9e05c0efb2a_42 (e : Evidence) :
    inspectCase check_f9e05c0efb2a_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9e05c0efb2a_42.situation = .yes ∧ e.responseScope check_f9e05c0efb2a_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9e05c0efb2a_42.branch e = .yes ∧
    e.record check_f9e05c0efb2a_42.branch check_f9e05c0efb2a_42.response = .yes :=
  documented_iff check_f9e05c0efb2a_42 e
example : tests check_f9e05c0efb2a_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第三十条（节选）　违反本条例规定的其他行为，依法应当处罚的，由有关行政主管部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_448c2ac7e967_30 : Rule :=
  ⟨"违反本条例规定的其他行为，依法应当处罚的", "由有关行政主管部门依法处罚", .impose⟩
theorem rule_448c2ac7e967_30 (e : Evidence) :
    inspectCase check_448c2ac7e967_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_448c2ac7e967_30.situation = .yes ∧ e.responseScope check_448c2ac7e967_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_448c2ac7e967_30.branch e = .yes ∧
    e.record check_448c2ac7e967_30.branch check_448c2ac7e967_30.response = .yes :=
  documented_iff check_448c2ac7e967_30 e
example : tests check_448c2ac7e967_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第四十三条（节选）　违反本条例规定的行为，依照法律、法规应当由公安、工商行政、物价、税务、技术监督等行政管理部门予以处罚的，由有关行政管理部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_0f9b0e745a36_43 : Rule :=
  ⟨"违反本条例规定的行为，依照法律、法规应当由公安、工商行政、物价、税务、技术监督等行政管理部门予以处罚的", "由有关行政管理部门依法处罚", .impose⟩
theorem rule_0f9b0e745a36_43 (e : Evidence) :
    inspectCase check_0f9b0e745a36_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f9b0e745a36_43.situation = .yes ∧ e.responseScope check_0f9b0e745a36_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f9b0e745a36_43.branch e = .yes ∧
    e.record check_0f9b0e745a36_43.branch check_0f9b0e745a36_43.response = .yes :=
  documented_iff check_0f9b0e745a36_43 e
example : tests check_0f9b0e745a36_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第六十三条（节选）　违反本条例规定，进入查封的施工现场继续施工，不听城市管理行政执法部门工作人员劝阻的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_9618c25b6bd6_63 : Rule :=
  ⟨"违反本条例规定，进入查封的施工现场继续施工，不听城市管理行政执法部门工作人员劝阻的", "由公安机关依照《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_9618c25b6bd6_63 (e : Evidence) :
    inspectCase check_9618c25b6bd6_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9618c25b6bd6_63.situation = .yes ∧ e.responseScope check_9618c25b6bd6_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9618c25b6bd6_63.branch e = .yes ∧
    e.record check_9618c25b6bd6_63.branch check_9618c25b6bd6_63.response = .yes :=
  documented_iff check_9618c25b6bd6_63 e
example : tests check_9618c25b6bd6_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第二十八条（节选）　承担安全评价、认证、检测、检验和安全培训的安全生产中介服务机构，应当依照国家规定取得相应的资质证书，按照资质证书规定的业务范围从事安全生产中介服务活动，为委托方保守商业秘密，并对其中介服务活动负责，给生产经营单位造成损失的，应当依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_4731334622b0_28 : Rule :=
  ⟨"承担安全评价、认证、检测、检验和安全培训的安全生产中介服务机构，应当依照国家规定取得相应的资质证书，按照资质证书规定的业务范围从事安全生产中介服务活动，为委托方保守商业秘密，并对其中介服务活动负责，给生产经营单位造成损失的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_4731334622b0_28 (e : Evidence) :
    inspectCase check_4731334622b0_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4731334622b0_28.situation = .yes ∧ e.responseScope check_4731334622b0_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4731334622b0_28.branch e = .yes ∧
    e.record check_4731334622b0_28.branch check_4731334622b0_28.response = .yes :=
  documented_iff check_4731334622b0_28 e
example : tests check_4731334622b0_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第四十三条（节选）　违反本条例第二十五条规定，生产经营单位对已存在的生产安全事故隐患不及时采取措施整改消除的，责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_4731334622b0_43 : Rule :=
  ⟨"违反本条例第二十五条规定，生产经营单位对已存在的生产安全事故隐患不及时采取措施整改消除的", "责令限期改正", .rectify⟩
theorem rule_4731334622b0_43 (e : Evidence) :
    inspectCase check_4731334622b0_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4731334622b0_43.situation = .yes ∧ e.responseScope check_4731334622b0_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4731334622b0_43.branch e = .yes ∧
    e.record check_4731334622b0_43.branch check_4731334622b0_43.response = .yes :=
  documented_iff check_4731334622b0_43 e
example : tests check_4731334622b0_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第二十一条（节选）　举行集会、游行、示威，违反本规定应当追究法律责任的，依照《中华人民共和国集会游行示威法》的相应条款处理。
明示条件分句·处理依据转引核对
-/
def check_372f3d8903c5_21 : Rule :=
  ⟨"举行集会、游行、示威，违反本规定应当追究法律责任的", "依照《中华人民共和国集会游行示威法》的相应条款处理", .refer⟩
theorem rule_372f3d8903c5_21 (e : Evidence) :
    inspectCase check_372f3d8903c5_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_372f3d8903c5_21.situation = .yes ∧ e.responseScope check_372f3d8903c5_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_372f3d8903c5_21.branch e = .yes ∧
    e.record check_372f3d8903c5_21.branch check_372f3d8903c5_21.response = .yes :=
  documented_iff check_372f3d8903c5_21 e
example : tests check_372f3d8903c5_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第四十三条（节选）　偷盗、损坏市政设施的，由公安机关依照《中华人民共和国治安管理处罚法》处罚；
明示条件分句·处罚条件及认定核对
-/
def check_626236e74fa5_43 : Rule :=
  ⟨"偷盗、损坏市政设施的", "由公安机关依照《中华人民共和国治安管理处罚法》处罚", .impose⟩
theorem rule_626236e74fa5_43 (e : Evidence) :
    inspectCase check_626236e74fa5_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_626236e74fa5_43.situation = .yes ∧ e.responseScope check_626236e74fa5_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_626236e74fa5_43.branch e = .yes ∧
    e.record check_626236e74fa5_43.branch check_626236e74fa5_43.response = .yes :=
  documented_iff check_626236e74fa5_43 e
example : tests check_626236e74fa5_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第二十三条（节选）　违反森林公园总体规划兴建服务、文化娱乐设施和人造景点景物，或者在森林公园内建设破坏自然景观、地质遗址、古生物遗址和妨碍旅游、污染环境的工程设施的，由林业行政主管部门责令停止兴建，恢复原状，并处5000元以上5万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_edc15a268f3c_23 : Rule :=
  ⟨"违反森林公园总体规划兴建服务、文化娱乐设施和人造景点景物，或者在森林公园内建设破坏自然景观、地质遗址、古生物遗址和妨碍旅游、污染环境的工程设施的", "由林业行政主管部门责令停止兴建，恢复原状，并处5000元以上5万元以下罚款", .impose⟩
theorem rule_edc15a268f3c_23 (e : Evidence) :
    inspectCase check_edc15a268f3c_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edc15a268f3c_23.situation = .yes ∧ e.responseScope check_edc15a268f3c_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edc15a268f3c_23.branch e = .yes ∧
    e.record check_edc15a268f3c_23.branch check_edc15a268f3c_23.response = .yes :=
  documented_iff check_edc15a268f3c_23 e
example : tests check_edc15a268f3c_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第三十五条（节选）　违反本条例规定，将应当火葬的遗体土葬，或者将骨灰装入棺材安葬，或者在公墓和农村公益性墓地以外建造坟墓的，由民政主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_0929beb286f5_35 : Rule :=
  ⟨"违反本条例规定，将应当火葬的遗体土葬，或者将骨灰装入棺材安葬，或者在公墓和农村公益性墓地以外建造坟墓的", "由民政主管部门责令限期改正", .rectify⟩
theorem rule_0929beb286f5_35 (e : Evidence) :
    inspectCase check_0929beb286f5_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0929beb286f5_35.situation = .yes ∧ e.responseScope check_0929beb286f5_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0929beb286f5_35.branch e = .yes ∧
    e.record check_0929beb286f5_35.branch check_0929beb286f5_35.response = .yes :=
  documented_iff check_0929beb286f5_35 e
example : tests check_0929beb286f5_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第四十六条（节选）　妨碍民政主管部门或者殡葬管理机构工作人员执行公务，违反《中华人民共和国治安管理处罚法》的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_0929beb286f5_46 : Rule :=
  ⟨"妨碍民政主管部门或者殡葬管理机构工作人员执行公务，违反《中华人民共和国治安管理处罚法》的", "由公安机关依照《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_0929beb286f5_46 (e : Evidence) :
    inspectCase check_0929beb286f5_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0929beb286f5_46.situation = .yes ∧ e.responseScope check_0929beb286f5_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0929beb286f5_46.branch e = .yes ∧
    e.record check_0929beb286f5_46.branch check_0929beb286f5_46.response = .yes :=
  documented_iff check_0929beb286f5_46 e
example : tests check_0929beb286f5_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第十九条（节选）　违反本条例规定，未经市国家安全机关审查擅自建设或者未按照审查决定建设的，由市国家安全机关给予警告，责令限期改正，并将有关情况告知市城乡规划部门依法处理。
明示条件分句·处罚条件及认定核对
-/
def check_34ea27415a29_19 : Rule :=
  ⟨"违反本条例规定，未经市国家安全机关审查擅自建设或者未按照审查决定建设的", "由市国家安全机关给予警告，责令限期改正，并将有关情况告知市城乡规划部门依法处理", .impose⟩
theorem rule_34ea27415a29_19 (e : Evidence) :
    inspectCase check_34ea27415a29_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34ea27415a29_19.situation = .yes ∧ e.responseScope check_34ea27415a29_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34ea27415a29_19.branch e = .yes ∧
    e.record check_34ea27415a29_19.branch check_34ea27415a29_19.response = .yes :=
  documented_iff check_34ea27415a29_19 e
example : tests check_34ea27415a29_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第四十一条（节选）　违反本条例第十五条第一款规定，不按照规定安装电动自行车号牌或者实施故意遮挡、污损、折翻号牌等影响号牌识别的行为的，由公安机关交通管理部门责令改正，处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_fc47150c1b83_41 : Rule :=
  ⟨"违反本条例第十五条第一款规定，不按照规定安装电动自行车号牌或者实施故意遮挡、污损、折翻号牌等影响号牌识别的行为的", "由公安机关交通管理部门责令改正，处二十元罚款", .impose⟩
theorem rule_fc47150c1b83_41 (e : Evidence) :
    inspectCase check_fc47150c1b83_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc47150c1b83_41.situation = .yes ∧ e.responseScope check_fc47150c1b83_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc47150c1b83_41.branch e = .yes ∧
    e.record check_fc47150c1b83_41.branch check_fc47150c1b83_41.response = .yes :=
  documented_iff check_fc47150c1b83_41 e
example : tests check_fc47150c1b83_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第四十二条（节选）　违反本条例第二十一条规定，驾驶未办理登记的电动自行车的，由公安机关交通管理部门责令补办登记手续，处三十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_fc47150c1b83_42 : Rule :=
  ⟨"违反本条例第二十一条规定，驾驶未办理登记的电动自行车的", "由公安机关交通管理部门责令补办登记手续，处三十元罚款", .impose⟩
theorem rule_fc47150c1b83_42 (e : Evidence) :
    inspectCase check_fc47150c1b83_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc47150c1b83_42.situation = .yes ∧ e.responseScope check_fc47150c1b83_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc47150c1b83_42.branch e = .yes ∧
    e.record check_fc47150c1b83_42.branch check_fc47150c1b83_42.response = .yes :=
  documented_iff check_fc47150c1b83_42 e
example : tests check_fc47150c1b83_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第四十三条（节选）　违反本条例第二十三条规定，驾驶电动自行车在机动车道、人行道内行驶的，由公安机关交通管理部门处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_fc47150c1b83_43 : Rule :=
  ⟨"违反本条例第二十三条规定，驾驶电动自行车在机动车道、人行道内行驶的", "由公安机关交通管理部门处五十元罚款", .impose⟩
theorem rule_fc47150c1b83_43 (e : Evidence) :
    inspectCase check_fc47150c1b83_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc47150c1b83_43.situation = .yes ∧ e.responseScope check_fc47150c1b83_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc47150c1b83_43.branch e = .yes ∧
    e.record check_fc47150c1b83_43.branch check_fc47150c1b83_43.response = .yes :=
  documented_iff check_fc47150c1b83_43 e
example : tests check_fc47150c1b83_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第四十四条（节选）　违反本条例第二十四条第二项规定，驾驶电动自行车不按照交通信号指示通行的，由公安机关交通管理部门处三十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_fc47150c1b83_44 : Rule :=
  ⟨"违反本条例第二十四条第二项规定，驾驶电动自行车不按照交通信号指示通行的", "由公安机关交通管理部门处三十元罚款", .impose⟩
theorem rule_fc47150c1b83_44 (e : Evidence) :
    inspectCase check_fc47150c1b83_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc47150c1b83_44.situation = .yes ∧ e.responseScope check_fc47150c1b83_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc47150c1b83_44.branch e = .yes ∧
    e.record check_fc47150c1b83_44.branch check_fc47150c1b83_44.response = .yes :=
  documented_iff check_fc47150c1b83_44 e
example : tests check_fc47150c1b83_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第四十五条（节选）　违反本条例第二十五条规定，驾驶、乘坐电动自行车不佩戴安全头盔的，由公安机关交通管理部门责令改正，处警告或者二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_fc47150c1b83_45 : Rule :=
  ⟨"违反本条例第二十五条规定，驾驶、乘坐电动自行车不佩戴安全头盔的", "由公安机关交通管理部门责令改正，处警告或者二十元罚款", .impose⟩
theorem rule_fc47150c1b83_45 (e : Evidence) :
    inspectCase check_fc47150c1b83_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc47150c1b83_45.situation = .yes ∧ e.responseScope check_fc47150c1b83_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc47150c1b83_45.branch e = .yes ∧
    e.record check_fc47150c1b83_45.branch check_fc47150c1b83_45.response = .yes :=
  documented_iff check_fc47150c1b83_45 e
example : tests check_fc47150c1b83_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281955d75a2c
原文节选
第十五条（节选）　违反本规定，企业被处罚的，处罚记录录入企业信用信息公示系统。
明示条件分句·处罚条件及认定核对
-/
def check_615cfa1435e9_15 : Rule :=
  ⟨"违反本规定，企业被处罚的", "处罚记录录入企业信用信息公示系统", .impose⟩
theorem rule_615cfa1435e9_15 (e : Evidence) :
    inspectCase check_615cfa1435e9_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_615cfa1435e9_15.situation = .yes ∧ e.responseScope check_615cfa1435e9_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_615cfa1435e9_15.branch e = .yes ∧
    e.record check_615cfa1435e9_15.branch check_615cfa1435e9_15.response = .yes :=
  documented_iff check_615cfa1435e9_15 e
example : tests check_615cfa1435e9_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第三十一条（节选）　违反本条例规定，推诿、拒绝或者拖延抢救见义勇为负伤人员的，由其所在单位或者上级主管部门对责任人员给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_9d688e19a9fb_31 : Rule :=
  ⟨"违反本条例规定，推诿、拒绝或者拖延抢救见义勇为负伤人员的", "由其所在单位或者上级主管部门对责任人员给予行政处分", .discipline⟩
theorem rule_9d688e19a9fb_31 (e : Evidence) :
    inspectCase check_9d688e19a9fb_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d688e19a9fb_31.situation = .yes ∧ e.responseScope check_9d688e19a9fb_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d688e19a9fb_31.branch e = .yes ∧
    e.record check_9d688e19a9fb_31.branch check_9d688e19a9fb_31.response = .yes :=
  documented_iff check_9d688e19a9fb_31 e
example : tests check_9d688e19a9fb_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第二十二条（节选）　违反本条例规定，依照有关法律、法规应当由城乡规划、国土资源、水务、环境保护、园林绿化、民政、工商等行政管理部门处罚的，由有关行政管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_69694ad9599f_22 : Rule :=
  ⟨"违反本条例规定，依照有关法律、法规应当由城乡规划、国土资源、水务、环境保护、园林绿化、民政、工商等行政管理部门处罚的", "由有关行政管理部门依法予以处罚", .impose⟩
theorem rule_69694ad9599f_22 (e : Evidence) :
    inspectCase check_69694ad9599f_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_69694ad9599f_22.situation = .yes ∧ e.responseScope check_69694ad9599f_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_69694ad9599f_22.branch e = .yes ∧
    e.record check_69694ad9599f_22.branch check_69694ad9599f_22.response = .yes :=
  documented_iff check_69694ad9599f_22 e
example : tests check_69694ad9599f_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第二十三条（节选）　阻碍市城市管理主管部门及其管理机构的工作人员依法执行职务，违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_69694ad9599f_23 : Rule :=
  ⟨"阻碍市城市管理主管部门及其管理机构的工作人员依法执行职务，违反《中华人民共和国治安管理处罚法》的", "由公安机关依法予以处罚", .impose⟩
theorem rule_69694ad9599f_23 (e : Evidence) :
    inspectCase check_69694ad9599f_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_69694ad9599f_23.situation = .yes ∧ e.responseScope check_69694ad9599f_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_69694ad9599f_23.branch e = .yes ∧
    e.record check_69694ad9599f_23.branch check_69694ad9599f_23.response = .yes :=
  documented_iff check_69694ad9599f_23 e
example : tests check_69694ad9599f_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
