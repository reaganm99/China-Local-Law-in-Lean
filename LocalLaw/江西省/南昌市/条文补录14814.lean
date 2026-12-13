import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第六十二条（节选）　因政务信息未及时公开或者因公开的政务信息不完整、不准确，造成重大影响或者经济损失的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_f9422a839238_62 : Rule :=
  ⟨"因政务信息未及时公开或者因公开的政务信息不完整、不准确，造成重大影响或者经济损失的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_f9422a839238_62 (e : Evidence) :
    inspectCase check_f9422a839238_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9422a839238_62.situation = .yes ∧ e.responseScope check_f9422a839238_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9422a839238_62.branch e = .yes ∧
    e.record check_f9422a839238_62.branch check_f9422a839238_62.response = .yes :=
  documented_iff check_f9422a839238_62 e
example : tests check_f9422a839238_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第六十六条（节选）　违反本条例规定，擅自收费或者不按照法定项目和标准收费的，由其上级行政机关或者监察机关责令限期退还非法收取的费用，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_f9422a839238_66 : Rule :=
  ⟨"违反本条例规定，擅自收费或者不按照法定项目和标准收费的", "由其上级行政机关或者监察机关责令限期退还非法收取的费用，对直接负责的主管人员和其他直接责任人员依法给予行政处分", .rectify⟩
theorem rule_f9422a839238_66 (e : Evidence) :
    inspectCase check_f9422a839238_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9422a839238_66.situation = .yes ∧ e.responseScope check_f9422a839238_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9422a839238_66.branch e = .yes ∧
    e.record check_f9422a839238_66.branch check_f9422a839238_66.response = .yes :=
  documented_iff check_f9422a839238_66 e
example : tests check_f9422a839238_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第六十九条（节选）　行政机关、司法机关及其工作人员不依法履行监督职责或者监督不力、玩忽职守，造成严重后果的，由其上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_f9422a839238_69 : Rule :=
  ⟨"行政机关、司法机关及其工作人员不依法履行监督职责或者监督不力、玩忽职守，造成严重后果的", "由其上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分", .rectify⟩
theorem rule_f9422a839238_69 (e : Evidence) :
    inspectCase check_f9422a839238_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9422a839238_69.situation = .yes ∧ e.responseScope check_f9422a839238_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9422a839238_69.branch e = .yes ∧
    e.record check_f9422a839238_69.branch check_f9422a839238_69.response = .yes :=
  documented_iff check_f9422a839238_69 e
example : tests check_f9422a839238_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第七十一条（节选）　行政机关、司法机关及其工作人员履行职务时的违法行为，给当事人合法权益造成损害的，依法给予赔偿；构成犯罪的，依法追究刑事责任。
赔偿和致损归属核对
-/
def check_f9422a839238_71 : Rule :=
  ⟨"行政机关、司法机关及其工作人员履行职务时的违法行为，给当事人合法权益造成损害的", "依法给予赔偿", .compensate⟩
theorem rule_f9422a839238_71 (e : Evidence) :
    inspectCase check_f9422a839238_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9422a839238_71.situation = .yes ∧ e.responseScope check_f9422a839238_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9422a839238_71.branch e = .yes ∧
    e.record check_f9422a839238_71.branch check_f9422a839238_71.response = .yes :=
  documented_iff check_f9422a839238_71 e
example : tests check_f9422a839238_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第四十三条（节选）　违反本条例规定的其他行为，由有关行政管理部门依法处罚。
处罚条件及认定核对
-/
def check_abe2e8cb0423_43 : Rule :=
  ⟨"违反本条例规定的其他行为", "由有关行政管理部门依法处罚", .impose⟩
theorem rule_abe2e8cb0423_43 (e : Evidence) :
    inspectCase check_abe2e8cb0423_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abe2e8cb0423_43.situation = .yes ∧ e.responseScope check_abe2e8cb0423_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abe2e8cb0423_43.branch e = .yes ∧
    e.record check_abe2e8cb0423_43.branch check_abe2e8cb0423_43.response = .yes :=
  documented_iff check_abe2e8cb0423_43 e
example : tests check_abe2e8cb0423_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第四十四条（节选）　市交通运输主管部门和市客运管理机构的工作人员玩忽职守、滥用职权、索贿受贿、徇私舞弊的，由其所在单位或者上级机关给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_abe2e8cb0423_44 : Rule :=
  ⟨"市交通运输主管部门和市客运管理机构的工作人员玩忽职守、滥用职权、索贿受贿、徇私舞弊的", "由其所在单位或者上级机关给予行政处分", .discipline⟩
theorem rule_abe2e8cb0423_44 (e : Evidence) :
    inspectCase check_abe2e8cb0423_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abe2e8cb0423_44.situation = .yes ∧ e.responseScope check_abe2e8cb0423_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abe2e8cb0423_44.branch e = .yes ∧
    e.record check_abe2e8cb0423_44.branch check_abe2e8cb0423_44.response = .yes :=
  documented_iff check_abe2e8cb0423_44 e
example : tests check_abe2e8cb0423_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第四十一条（节选）　承租人擅自转租或者利用承租的车辆从事客运服务的，由市交通运输主管部门责令改正，没收违法所得，并处1000元以上2000元以下罚款。
责令事项及前提核对
-/
def check_0f9b0e745a36_41 : Rule :=
  ⟨"承租人擅自转租或者利用承租的车辆从事客运服务的", "由市交通运输主管部门责令改正，没收违法所得，并处1000元以上2000元以下罚款", .rectify⟩
theorem rule_0f9b0e745a36_41 (e : Evidence) :
    inspectCase check_0f9b0e745a36_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f9b0e745a36_41.situation = .yes ∧ e.responseScope check_0f9b0e745a36_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f9b0e745a36_41.branch e = .yes ∧
    e.record check_0f9b0e745a36_41.branch check_0f9b0e745a36_41.response = .yes :=
  documented_iff check_0f9b0e745a36_41 e
example : tests check_0f9b0e745a36_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第四十六条（节选）　客运管理人员滥用职权、徇私舞弊、索贿受贿、玩忽职守的，由其所在单位或者上级行政主管部门给予行政处分；构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_0f9b0e745a36_46 : Rule :=
  ⟨"客运管理人员滥用职权、徇私舞弊、索贿受贿、玩忽职守的", "由其所在单位或者上级行政主管部门给予行政处分", .discipline⟩
theorem rule_0f9b0e745a36_46 (e : Evidence) :
    inspectCase check_0f9b0e745a36_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f9b0e745a36_46.situation = .yes ∧ e.responseScope check_0f9b0e745a36_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f9b0e745a36_46.branch e = .yes ∧
    e.record check_0f9b0e745a36_46.branch check_0f9b0e745a36_46.response = .yes :=
  documented_iff check_0f9b0e745a36_46 e
example : tests check_0f9b0e745a36_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第四十六条（节选）　违反本条例规定的行为，属于其他有关部门管理职责范围的，由有关部门依法处罚。
处罚条件及认定核对
-/
def check_839286ba6fc9_46 : Rule :=
  ⟨"违反本条例规定的行为，属于其他有关部门管理职责范围的", "由有关部门依法处罚", .impose⟩
theorem rule_839286ba6fc9_46 (e : Evidence) :
    inspectCase check_839286ba6fc9_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_839286ba6fc9_46.situation = .yes ∧ e.responseScope check_839286ba6fc9_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_839286ba6fc9_46.branch e = .yes ∧
    e.record check_839286ba6fc9_46.branch check_839286ba6fc9_46.response = .yes :=
  documented_iff check_839286ba6fc9_46 e
example : tests check_839286ba6fc9_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第二十六条（节选）　违反本条例规定，破坏或者侵占水土保持设施的，由水行政主管部门责令停止违法行为，并恢复原状或者赔偿损失。
责令事项及前提核对
-/
def check_57e9a59c4355_26 : Rule :=
  ⟨"违反本条例规定，破坏或者侵占水土保持设施的", "由水行政主管部门责令停止违法行为，并恢复原状或者赔偿损失", .rectify⟩
theorem rule_57e9a59c4355_26 (e : Evidence) :
    inspectCase check_57e9a59c4355_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57e9a59c4355_26.situation = .yes ∧ e.responseScope check_57e9a59c4355_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57e9a59c4355_26.branch e = .yes ∧
    e.record check_57e9a59c4355_26.branch check_57e9a59c4355_26.response = .yes :=
  documented_iff check_57e9a59c4355_26 e
example : tests check_57e9a59c4355_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第三十条（节选）　违反本条例第二十条第一款规定，水行政主管部门未组织对水土流失进行治理或者治理不达标的，对直接负责的主管人员和其他直接责任人员由其所在单位或者上级主管机关给予行政处分。
处分对象及认定核对
-/
def check_57e9a59c4355_30 : Rule :=
  ⟨"违反本条例第二十条第一款规定，水行政主管部门未组织对水土流失进行治理或者治理不达标的", "对直接负责的主管人员和其他直接责任人员由其所在单位或者上级主管机关给予行政处分", .discipline⟩
theorem rule_57e9a59c4355_30 (e : Evidence) :
    inspectCase check_57e9a59c4355_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57e9a59c4355_30.situation = .yes ∧ e.responseScope check_57e9a59c4355_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57e9a59c4355_30.branch e = .yes ∧
    e.record check_57e9a59c4355_30.branch check_57e9a59c4355_30.response = .yes :=
  documented_iff check_57e9a59c4355_30 e
example : tests check_57e9a59c4355_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第三十一条（节选）　水土保持监督人员玩忽职守、滥用职权给公共财产、国家和人民利益造成损失的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_57e9a59c4355_31 : Rule :=
  ⟨"水土保持监督人员玩忽职守、滥用职权给公共财产、国家和人民利益造成损失的", "依法给予行政处分", .discipline⟩
theorem rule_57e9a59c4355_31 (e : Evidence) :
    inspectCase check_57e9a59c4355_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57e9a59c4355_31.situation = .yes ∧ e.responseScope check_57e9a59c4355_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57e9a59c4355_31.branch e = .yes ∧
    e.record check_57e9a59c4355_31.branch check_57e9a59c4355_31.response = .yes :=
  documented_iff check_57e9a59c4355_31 e
example : tests check_57e9a59c4355_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第四十条（节选）　绿化工程设计、施工单位违反本规定，擅自超越资质级别或者范围承担城市绿化工程设计、施工的，由市城市绿化主管部门责令改正，没收违法所得，并可以处1万元以上10万元以下罚款；并视情节轻重，责令停业整顿，或者由资质颁发部门降低资质等级，情节严重的，吊销资质证书。
责令事项及前提核对
-/
def check_a6ecceefda9d_40 : Rule :=
  ⟨"绿化工程设计、施工单位违反本规定，擅自超越资质级别或者范围承担城市绿化工程设计、施工的", "由市城市绿化主管部门责令改正，没收违法所得，并可以处1万元以上10万元以下罚款", .rectify⟩
theorem rule_a6ecceefda9d_40 (e : Evidence) :
    inspectCase check_a6ecceefda9d_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a6ecceefda9d_40.situation = .yes ∧ e.responseScope check_a6ecceefda9d_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a6ecceefda9d_40.branch e = .yes ∧
    e.record check_a6ecceefda9d_40.branch check_a6ecceefda9d_40.response = .yes :=
  documented_iff check_a6ecceefda9d_40 e
example : tests check_a6ecceefda9d_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第四十二条（节选）　违反本规定第十一条和第三十一条规定的，由市城乡规划主管部门依法处罚。
处罚条件及认定核对
-/
def check_a6ecceefda9d_42 : Rule :=
  ⟨"违反本规定第十一条和第三十一条规定的", "由市城乡规划主管部门依法处罚", .impose⟩
theorem rule_a6ecceefda9d_42 (e : Evidence) :
    inspectCase check_a6ecceefda9d_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a6ecceefda9d_42.situation = .yes ∧ e.responseScope check_a6ecceefda9d_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a6ecceefda9d_42.branch e = .yes ∧
    e.record check_a6ecceefda9d_42.branch check_a6ecceefda9d_42.response = .yes :=
  documented_iff check_a6ecceefda9d_42 e
example : tests check_a6ecceefda9d_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第四十九条（节选）　违反本条例规定，擅自填堵原有河道沟汊、湖塘洼淀、或者废除原有防洪圩堤的，由水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；其中，因城市建设造成的，由市或者区人民政府责令停止违法行为，限期恢复原状或者采取其他补救措施。
责令事项及前提核对
-/
def check_0baf3510cd0c_49 : Rule :=
  ⟨"违反本条例规定，擅自填堵原有河道沟汊、湖塘洼淀、或者废除原有防洪圩堤的", "由水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_0baf3510cd0c_49 (e : Evidence) :
    inspectCase check_0baf3510cd0c_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0baf3510cd0c_49.situation = .yes ∧ e.responseScope check_0baf3510cd0c_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0baf3510cd0c_49.branch e = .yes ∧
    e.record check_0baf3510cd0c_49.branch check_0baf3510cd0c_49.response = .yes :=
  documented_iff check_0baf3510cd0c_49 e
example : tests check_0baf3510cd0c_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第五十五条（节选）　截留、挤占、挪用防洪、救灾资金和物资构成犯罪的，依法追究刑事责任；尚未构成犯罪的，由有关主管机关或者所在单位给予行政处分。
追责前提及认定核对
-/
def check_0baf3510cd0c_55 : Rule :=
  ⟨"截留、挤占、挪用防洪、救灾资金和物资构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0baf3510cd0c_55 (e : Evidence) :
    inspectCase check_0baf3510cd0c_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0baf3510cd0c_55.situation = .yes ∧ e.responseScope check_0baf3510cd0c_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0baf3510cd0c_55.branch e = .yes ∧
    e.record check_0baf3510cd0c_55.branch check_0baf3510cd0c_55.response = .yes :=
  documented_iff check_0baf3510cd0c_55 e
example : tests check_0baf3510cd0c_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第三十九条（节选）　违反本条例第十六条规定，生产经营单位未按照规定设置安全生产管理机构或者配备安全生产管理人员的，责令限期改正；逾期未改正的，责令停产停业整顿，可以并处5000元以上2万元以下罚款。
责令事项及前提核对
-/
def check_4731334622b0_39 : Rule :=
  ⟨"违反本条例第十六条规定，生产经营单位未按照规定设置安全生产管理机构或者配备安全生产管理人员的", "责令限期改正", .rectify⟩
theorem rule_4731334622b0_39 (e : Evidence) :
    inspectCase check_4731334622b0_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4731334622b0_39.situation = .yes ∧ e.responseScope check_4731334622b0_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4731334622b0_39.branch e = .yes ∧
    e.record check_4731334622b0_39.branch check_4731334622b0_39.response = .yes :=
  documented_iff check_4731334622b0_39 e
example : tests check_4731334622b0_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第四十五条（节选）　市政行政管理部门和市政管理机构的工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_626236e74fa5_45 : Rule :=
  ⟨"市政行政管理部门和市政管理机构的工作人员滥用职权、玩忽职守、徇私舞弊的", "依法给予行政处分", .discipline⟩
theorem rule_626236e74fa5_45 (e : Evidence) :
    inspectCase check_626236e74fa5_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_626236e74fa5_45.situation = .yes ∧ e.responseScope check_626236e74fa5_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_626236e74fa5_45.branch e = .yes ∧
    e.record check_626236e74fa5_45.branch check_626236e74fa5_45.response = .yes :=
  documented_iff check_626236e74fa5_45 e
example : tests check_626236e74fa5_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第二十五条（节选）　违反本条例规定的其他行为，由有关管理部门依法给予处罚。
处罚条件及认定核对
-/
def check_edc15a268f3c_25 : Rule :=
  ⟨"违反本条例规定的其他行为", "由有关管理部门依法给予处罚", .impose⟩
theorem rule_edc15a268f3c_25 (e : Evidence) :
    inspectCase check_edc15a268f3c_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edc15a268f3c_25.situation = .yes ∧ e.responseScope check_edc15a268f3c_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edc15a268f3c_25.branch e = .yes ∧
    e.record check_edc15a268f3c_25.branch check_edc15a268f3c_25.response = .yes :=
  documented_iff check_edc15a268f3c_25 e
example : tests check_edc15a268f3c_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第二十六条（节选）　林业行政主管部门和其他行政管理部门的工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_edc15a268f3c_26 : Rule :=
  ⟨"林业行政主管部门和其他行政管理部门的工作人员滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_edc15a268f3c_26 (e : Evidence) :
    inspectCase check_edc15a268f3c_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edc15a268f3c_26.situation = .yes ∧ e.responseScope check_edc15a268f3c_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edc15a268f3c_26.branch e = .yes ∧
    e.record check_edc15a268f3c_26.branch check_edc15a268f3c_26.response = .yes :=
  documented_iff check_edc15a268f3c_26 e
example : tests check_edc15a268f3c_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第三十六条（节选）　违反本条例第十条规定，非殡葬单位车辆经营性接运遗体的，由民政主管部门责令改正，并处3000元罚款。
责令事项及前提核对
-/
def check_0929beb286f5_36 : Rule :=
  ⟨"违反本条例第十条规定，非殡葬单位车辆经营性接运遗体的", "由民政主管部门责令改正，并处3000元罚款", .rectify⟩
theorem rule_0929beb286f5_36 (e : Evidence) :
    inspectCase check_0929beb286f5_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0929beb286f5_36.situation = .yes ∧ e.responseScope check_0929beb286f5_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0929beb286f5_36.branch e = .yes ∧
    e.record check_0929beb286f5_36.branch check_0929beb286f5_36.response = .yes :=
  documented_iff check_0929beb286f5_36 e
example : tests check_0929beb286f5_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第三十九条（节选）　违反本条例规定，擅自建造公墓或者设置公益性墓地的，由民政主管部门会同城乡规划主管部门、国土资源主管部门予以取缔，责令恢复原状，没收违法所得，可以并处违法所得1倍以上3倍以下罚款。
责令事项及前提核对
-/
def check_0929beb286f5_39 : Rule :=
  ⟨"违反本条例规定，擅自建造公墓或者设置公益性墓地的", "由民政主管部门会同城乡规划主管部门、国土资源主管部门予以取缔，责令恢复原状，没收违法所得，可以并处违法所得1倍以上3倍以下罚款", .rectify⟩
theorem rule_0929beb286f5_39 (e : Evidence) :
    inspectCase check_0929beb286f5_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0929beb286f5_39.situation = .yes ∧ e.responseScope check_0929beb286f5_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0929beb286f5_39.branch e = .yes ∧
    e.record check_0929beb286f5_39.branch check_0929beb286f5_39.response = .yes :=
  documented_iff check_0929beb286f5_39 e
example : tests check_0929beb286f5_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第四十一条（节选）　违反本条例规定，转让、买卖或者以其他方式提供墓地、墓穴的，由民政主管部门责令立即改正；违反土地管理法律、法规的，由国土资源主管部门依法处罚。
责令事项及前提核对
-/
def check_0929beb286f5_41 : Rule :=
  ⟨"违反本条例规定，转让、买卖或者以其他方式提供墓地、墓穴的", "由民政主管部门责令立即改正", .rectify⟩
theorem rule_0929beb286f5_41 (e : Evidence) :
    inspectCase check_0929beb286f5_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0929beb286f5_41.situation = .yes ∧ e.responseScope check_0929beb286f5_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0929beb286f5_41.branch e = .yes ∧
    e.record check_0929beb286f5_41.branch check_0929beb286f5_41.response = .yes :=
  documented_iff check_0929beb286f5_41 e
example : tests check_0929beb286f5_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第四十二条（节选）　违反本条例规定，公墓墓穴占地面积超过规定标准或者办理预留墓地手续的，由民政主管部门责令公墓管理单位限期改正，没收违法所得，并处违法所得1倍以上3倍以下罚款。
处罚条件及认定核对
-/
def check_0929beb286f5_42 : Rule :=
  ⟨"违反本条例规定，公墓墓穴占地面积超过规定标准或者办理预留墓地手续的", "由民政主管部门责令公墓管理单位限期改正，没收违法所得，并处违法所得1倍以上3倍以下罚款", .impose⟩
theorem rule_0929beb286f5_42 (e : Evidence) :
    inspectCase check_0929beb286f5_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0929beb286f5_42.situation = .yes ∧ e.responseScope check_0929beb286f5_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0929beb286f5_42.branch e = .yes ∧
    e.record check_0929beb286f5_42.branch check_0929beb286f5_42.response = .yes :=
  documented_iff check_0929beb286f5_42 e
example : tests check_0929beb286f5_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第四十三条（节选）　违反本条例规定，用喝彩、强行为坟墓培土等手段敲诈勒索的，由民政主管部门责令立即改正，没收违法所得，并处违法所得3倍罚款；没有违法所得的，处每人100元罚款。
责令事项及前提核对
-/
def check_0929beb286f5_43 : Rule :=
  ⟨"违反本条例规定，用喝彩、强行为坟墓培土等手段敲诈勒索的", "由民政主管部门责令立即改正，没收违法所得，并处违法所得3倍罚款", .rectify⟩
theorem rule_0929beb286f5_43 (e : Evidence) :
    inspectCase check_0929beb286f5_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0929beb286f5_43.situation = .yes ∧ e.responseScope check_0929beb286f5_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0929beb286f5_43.branch e = .yes ∧
    e.record check_0929beb286f5_43.branch check_0929beb286f5_43.response = .yes :=
  documented_iff check_0929beb286f5_43 e
example : tests check_0929beb286f5_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第四十四条（节选）　违反本条例规定，殡葬服务单位未在规定时间内接运遗体的，由民政主管部门责令立即接运，并处300元罚款；殡葬服务人员刁难丧主或者向丧主索取财物的，由民政主管部门责令改正，并处500元以上1000元以下罚款。
责令事项及前提核对
-/
def check_0929beb286f5_44 : Rule :=
  ⟨"违反本条例规定，殡葬服务单位未在规定时间内接运遗体的", "由民政主管部门责令立即接运，并处300元罚款", .rectify⟩
theorem rule_0929beb286f5_44 (e : Evidence) :
    inspectCase check_0929beb286f5_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0929beb286f5_44.situation = .yes ∧ e.responseScope check_0929beb286f5_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0929beb286f5_44.branch e = .yes ∧
    e.record check_0929beb286f5_44.branch check_0929beb286f5_44.response = .yes :=
  documented_iff check_0929beb286f5_44 e
example : tests check_0929beb286f5_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第四十七条（节选）　民政主管部门、殡葬管理机构工作人员玩忽职守、滥用职权、徇私舞弊、敲诈勒索的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任；给当事人造成损失的，应当依法承担赔偿责任。
处分对象及认定核对
-/
def check_0929beb286f5_47 : Rule :=
  ⟨"民政主管部门、殡葬管理机构工作人员玩忽职守、滥用职权、徇私舞弊、敲诈勒索的", "由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_0929beb286f5_47 (e : Evidence) :
    inspectCase check_0929beb286f5_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0929beb286f5_47.situation = .yes ∧ e.responseScope check_0929beb286f5_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0929beb286f5_47.branch e = .yes ∧
    e.record check_0929beb286f5_47.branch check_0929beb286f5_47.response = .yes :=
  documented_iff check_0929beb286f5_47 e
example : tests check_0929beb286f5_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第十九条（节选）　违反本条例规定，属于规划、土地、公用事业、园林、环境保护、水利、工商行政管理、文化、交通、市容卫生管理等部门管理职责的，由该有关部门依法处罚。
处罚条件及认定核对
-/
def check_93f65d7999e0_19 : Rule :=
  ⟨"违反本条例规定，属于规划、土地、公用事业、园林、环境保护、水利、工商行政管理、文化、交通、市容卫生管理等部门管理职责的", "由该有关部门依法处罚", .impose⟩
theorem rule_93f65d7999e0_19 (e : Evidence) :
    inspectCase check_93f65d7999e0_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_93f65d7999e0_19.situation = .yes ∧ e.responseScope check_93f65d7999e0_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_93f65d7999e0_19.branch e = .yes ∧
    e.record check_93f65d7999e0_19.branch check_93f65d7999e0_19.response = .yes :=
  documented_iff check_93f65d7999e0_19 e
example : tests check_93f65d7999e0_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第二十一条（节选）　履行滕王阁名胜区保护职责的工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；不构成犯罪的，由其所在单位或者上级主管机关给予行政处分。
追责前提及认定核对
-/
def check_93f65d7999e0_21 : Rule :=
  ⟨"履行滕王阁名胜区保护职责的工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_93f65d7999e0_21 (e : Evidence) :
    inspectCase check_93f65d7999e0_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_93f65d7999e0_21.situation = .yes ∧ e.responseScope check_93f65d7999e0_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_93f65d7999e0_21.branch e = .yes ∧
    e.record check_93f65d7999e0_21.branch check_93f65d7999e0_21.response = .yes :=
  documented_iff check_93f65d7999e0_21 e
example : tests check_93f65d7999e0_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第三十二条（节选）　虚构见义勇为事实，骗取见义勇为荣誉称号和奖金的，由县级以上人民政府撤销其荣誉称号，追回奖金，收缴见义勇为证书，责令其返还已经发放和支付的各项费用；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_9d688e19a9fb_32 : Rule :=
  ⟨"虚构见义勇为事实，骗取见义勇为荣誉称号和奖金的", "由县级以上人民政府撤销其荣誉称号，追回奖金，收缴见义勇为证书，责令其返还已经发放和支付的各项费用", .rectify⟩
theorem rule_9d688e19a9fb_32 (e : Evidence) :
    inspectCase check_9d688e19a9fb_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d688e19a9fb_32.situation = .yes ∧ e.responseScope check_9d688e19a9fb_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d688e19a9fb_32.branch e = .yes ∧
    e.record check_9d688e19a9fb_32.branch check_9d688e19a9fb_32.response = .yes :=
  documented_iff check_9d688e19a9fb_32 e
example : tests check_9d688e19a9fb_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第三十三条（节选）　负有奖励和保护见义勇为人员职责的部门及其工作人员在工作中弄虚作假、徇私舞弊、玩忽职守、滥用职权的，由主管部门对责任人员给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9d688e19a9fb_33 : Rule :=
  ⟨"负有奖励和保护见义勇为人员职责的部门及其工作人员在工作中弄虚作假、徇私舞弊、玩忽职守、滥用职权的", "由主管部门对责任人员给予行政处分", .discipline⟩
theorem rule_9d688e19a9fb_33 (e : Evidence) :
    inspectCase check_9d688e19a9fb_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d688e19a9fb_33.situation = .yes ∧ e.responseScope check_9d688e19a9fb_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d688e19a9fb_33.branch e = .yes ∧
    e.record check_9d688e19a9fb_33.branch check_9d688e19a9fb_33.response = .yes :=
  documented_iff check_9d688e19a9fb_33 e
example : tests check_9d688e19a9fb_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第五十二条（节选）　违反本条例规定的行为，有关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_28c96519ed73_52 : Rule :=
  ⟨"违反本条例规定的行为，有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_28c96519ed73_52 (e : Evidence) :
    inspectCase check_28c96519ed73_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_28c96519ed73_52.situation = .yes ∧ e.responseScope check_28c96519ed73_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_28c96519ed73_52.branch e = .yes ∧
    e.record check_28c96519ed73_52.branch check_28c96519ed73_52.response = .yes :=
  documented_iff check_28c96519ed73_52 e
example : tests check_28c96519ed73_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第十九条（节选）　违反本条例第八条第一款规定，在青山湖保护区内填湖造地的，由市城市管理主管部门责令改正，恢复原状，市国土资源主管部门可以处5万元以上10万元以下罚款。
责令事项及前提核对
-/
def check_69694ad9599f_19 : Rule :=
  ⟨"违反本条例第八条第一款规定，在青山湖保护区内填湖造地的", "由市城市管理主管部门责令改正，恢复原状，市国土资源主管部门可以处5万元以上10万元以下罚款", .rectify⟩
theorem rule_69694ad9599f_19 (e : Evidence) :
    inspectCase check_69694ad9599f_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_69694ad9599f_19.situation = .yes ∧ e.responseScope check_69694ad9599f_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_69694ad9599f_19.branch e = .yes ∧
    e.record check_69694ad9599f_19.branch check_69694ad9599f_19.response = .yes :=
  documented_iff check_69694ad9599f_19 e
example : tests check_69694ad9599f_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第二十一条（节选）　违反本条例规定，给青山湖资源造成损害的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_69694ad9599f_21 : Rule :=
  ⟨"违反本条例规定，给青山湖资源造成损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_69694ad9599f_21 (e : Evidence) :
    inspectCase check_69694ad9599f_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_69694ad9599f_21.situation = .yes ∧ e.responseScope check_69694ad9599f_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_69694ad9599f_21.branch e = .yes ∧
    e.record check_69694ad9599f_21.branch check_69694ad9599f_21.response = .yes :=
  documented_iff check_69694ad9599f_21 e
example : tests check_69694ad9599f_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第二十四条（节选）　市城市管理主管部门及其管理机构的工作人员滥用职权、玩忽职守、徇私舞弊的，由其上级主管部门或者本单位给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_69694ad9599f_24 : Rule :=
  ⟨"市城市管理主管部门及其管理机构的工作人员滥用职权、玩忽职守、徇私舞弊的", "由其上级主管部门或者本单位给予行政处分", .discipline⟩
theorem rule_69694ad9599f_24 (e : Evidence) :
    inspectCase check_69694ad9599f_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_69694ad9599f_24.situation = .yes ∧ e.responseScope check_69694ad9599f_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_69694ad9599f_24.branch e = .yes ∧
    e.record check_69694ad9599f_24.branch check_69694ad9599f_24.response = .yes :=
  documented_iff check_69694ad9599f_24 e
example : tests check_69694ad9599f_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第五十三条（节选）　违反本条例的行为，法律、法规已有规定的，依照其规定追究责任；法律、法规没有规定的，依照本条例规定追究责任。
处理依据转引核对
-/
def check_047e107cf487_53 : Rule :=
  ⟨"违反本条例的行为，法律、法规已有规定的", "依照其规定追究责任", .refer⟩
theorem rule_047e107cf487_53 (e : Evidence) :
    inspectCase check_047e107cf487_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_047e107cf487_53.situation = .yes ∧ e.responseScope check_047e107cf487_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_047e107cf487_53.branch e = .yes ∧
    e.record check_047e107cf487_53.branch check_047e107cf487_53.response = .yes :=
  documented_iff check_047e107cf487_53 e
example : tests check_047e107cf487_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
