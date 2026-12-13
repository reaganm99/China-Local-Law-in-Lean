import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第四十条（节选）　违反本条例规定，对可能危及消费者人身安全的体育经营项目，经营者未向消费者作出明确警示和真实说明，或者未采取防范措施防止危险发生的，由县级以上人民政府体育行政部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_bd907d978046_40 : Rule :=
  ⟨"违反本条例规定，对可能危及消费者人身安全的体育经营项目，经营者未向消费者作出明确警示和真实说明，或者未采取防范措施防止危险发生的", "由县级以上人民政府体育行政部门责令改正", .rectify⟩
theorem rule_bd907d978046_40 (e : Evidence) :
    inspectCase check_bd907d978046_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd907d978046_40.situation = .yes ∧ e.responseScope check_bd907d978046_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd907d978046_40.branch e = .yes ∧
    e.record check_bd907d978046_40.branch check_bd907d978046_40.response = .yes :=
  documented_iff check_bd907d978046_40 e
example : tests check_bd907d978046_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第四十三条（节选）　勘察、设计单位违反本条例第十五条、第十六条规定的，由县级以上人民政府交通运输主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_296239ff5565_43 : Rule :=
  ⟨"勘察、设计单位违反本条例第十五条、第十六条规定的", "由县级以上人民政府交通运输主管部门责令限期改正", .rectify⟩
theorem rule_296239ff5565_43 (e : Evidence) :
    inspectCase check_296239ff5565_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_296239ff5565_43.situation = .yes ∧ e.responseScope check_296239ff5565_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_296239ff5565_43.branch e = .yes ∧
    e.record check_296239ff5565_43.branch check_296239ff5565_43.response = .yes :=
  documented_iff check_296239ff5565_43 e
example : tests check_296239ff5565_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第二十八条（节选）　违反本条例第八条、第十三条规定，未动员、组织和督促适龄学生入学，或者未采取措施防止适龄学生辍学的，由其上一级人民政府责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_b0c8c12349de_28 : Rule :=
  ⟨"违反本条例第八条、第十三条规定，未动员、组织和督促适龄学生入学，或者未采取措施防止适龄学生辍学的", "由其上一级人民政府责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_b0c8c12349de_28 (e : Evidence) :
    inspectCase check_b0c8c12349de_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b0c8c12349de_28.situation = .yes ∧ e.responseScope check_b0c8c12349de_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b0c8c12349de_28.branch e = .yes ∧
    e.record check_b0c8c12349de_28.branch check_b0c8c12349de_28.response = .yes :=
  documented_iff check_b0c8c12349de_28 e
example : tests check_b0c8c12349de_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第四十四条（节选）　负责发展规划论证、评估的单位或者个人在论证、评估中弄虚作假的，由上级主管部门或者行业管理部门责令改正，并给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_5d7268523e8a_44 : Rule :=
  ⟨"负责发展规划论证、评估的单位或者个人在论证、评估中弄虚作假的", "由上级主管部门或者行业管理部门责令改正，并给予警告", .impose⟩
theorem rule_5d7268523e8a_44 (e : Evidence) :
    inspectCase check_5d7268523e8a_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d7268523e8a_44.situation = .yes ∧ e.responseScope check_5d7268523e8a_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d7268523e8a_44.branch e = .yes ∧
    e.record check_5d7268523e8a_44.branch check_5d7268523e8a_44.response = .yes :=
  documented_iff check_5d7268523e8a_44 e
example : tests check_5d7268523e8a_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第三十三条（节选）　违反本条例第十六条规定，侵占、损毁、损坏地质灾害监测设施、治理工程设施或者擅自移动、损毁、损坏地质灾害危险区警示标志的，由县级人民政府自然资源主管部门责令停止违法行为、限期恢复原状或者采取补救措施，可以处五百元以上五千元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_0f91cdb3f4e2_33 : Rule :=
  ⟨"违反本条例第十六条规定，侵占、损毁、损坏地质灾害监测设施、治理工程设施或者擅自移动、损毁、损坏地质灾害危险区警示标志的", "由县级人民政府自然资源主管部门责令停止违法行为、限期恢复原状或者采取补救措施，可以处五百元以上五千元以下罚款", .impose⟩
theorem rule_0f91cdb3f4e2_33 (e : Evidence) :
    inspectCase check_0f91cdb3f4e2_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f91cdb3f4e2_33.situation = .yes ∧ e.responseScope check_0f91cdb3f4e2_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f91cdb3f4e2_33.branch e = .yes ∧
    e.record check_0f91cdb3f4e2_33.branch check_0f91cdb3f4e2_33.response = .yes :=
  documented_iff check_0f91cdb3f4e2_33 e
example : tests check_0f91cdb3f4e2_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第六十一条（节选）　违反本条例规定，以隐瞒、欺骗等不正当手段获取房屋权属证书、登记证明的，由市、县（市）房产管理部门注销原登记，收回房屋权属证书、登记证明或者公告作废，没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_9305dbd0e8f0_61 : Rule :=
  ⟨"违反本条例规定，以隐瞒、欺骗等不正当手段获取房屋权属证书、登记证明的", "由市、县（市）房产管理部门注销原登记，收回房屋权属证书、登记证明或者公告作废，没收违法所得", .impose⟩
theorem rule_9305dbd0e8f0_61 (e : Evidence) :
    inspectCase check_9305dbd0e8f0_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9305dbd0e8f0_61.situation = .yes ∧ e.responseScope check_9305dbd0e8f0_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9305dbd0e8f0_61.branch e = .yes ∧
    e.record check_9305dbd0e8f0_61.branch check_9305dbd0e8f0_61.response = .yes :=
  documented_iff check_9305dbd0e8f0_61 e
example : tests check_9305dbd0e8f0_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第六十四条（节选）　违反本条例规定，向大气排放恶臭气体的排污单位、垃圾处置场、污水处理厂，未设置防护距离、安装净化装置或者采取其他措施有效防止恶臭气体排放的，由县级以上人民政府生态环境主管部门或者其他负有监督管理职责的部门按照职责责令改正，处一万元以上十万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_651d17aa03ad_64 : Rule :=
  ⟨"违反本条例规定，向大气排放恶臭气体的排污单位、垃圾处置场、污水处理厂，未设置防护距离、安装净化装置或者采取其他措施有效防止恶臭气体排放的", "由县级以上人民政府生态环境主管部门或者其他负有监督管理职责的部门按照职责责令改正，处一万元以上十万元以下罚款", .impose⟩
theorem rule_651d17aa03ad_64 (e : Evidence) :
    inspectCase check_651d17aa03ad_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_651d17aa03ad_64.situation = .yes ∧ e.responseScope check_651d17aa03ad_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_651d17aa03ad_64.branch e = .yes ∧
    e.record check_651d17aa03ad_64.branch check_651d17aa03ad_64.response = .yes :=
  documented_iff check_651d17aa03ad_64 e
example : tests check_651d17aa03ad_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第二十九条（节选）　违反本条例规定，在天山自然遗产地内进行砍伐、狩猎、开荒、修坟立碑等破坏景观、植被和地形地貌，改变、影响山川水系等自然状态的活动的，由天山自然遗产管理机构责令停止违法行为、恢复原状或者采取其他补救措施，没收违法所得和非法财物，可以并处一千元以上一万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9ad033b7f82c_29 : Rule :=
  ⟨"违反本条例规定，在天山自然遗产地内进行砍伐、狩猎、开荒、修坟立碑等破坏景观、植被和地形地貌，改变、影响山川水系等自然状态的活动的", "由天山自然遗产管理机构责令停止违法行为、恢复原状或者采取其他补救措施，没收违法所得和非法财物，可以并处一千元以上一万元以下罚款", .impose⟩
theorem rule_9ad033b7f82c_29 (e : Evidence) :
    inspectCase check_9ad033b7f82c_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ad033b7f82c_29.situation = .yes ∧ e.responseScope check_9ad033b7f82c_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ad033b7f82c_29.branch e = .yes ∧
    e.record check_9ad033b7f82c_29.branch check_9ad033b7f82c_29.response = .yes :=
  documented_iff check_9ad033b7f82c_29 e
example : tests check_9ad033b7f82c_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第三十条（节选）　违反本条例规定，施工单位在施工过程中，对周围景物、水体、林草植被、野生动物资源和地形地貌造成破坏的，由天山自然遗产管理机构责令停止违法行为、恢复原状或者采取其他补救措施，可以并处二万元以上十万元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9ad033b7f82c_30 : Rule :=
  ⟨"违反本条例规定，施工单位在施工过程中，对周围景物、水体、林草植被、野生动物资源和地形地貌造成破坏的", "由天山自然遗产管理机构责令停止违法行为、恢复原状或者采取其他补救措施，可以并处二万元以上十万元以下的罚款", .impose⟩
theorem rule_9ad033b7f82c_30 (e : Evidence) :
    inspectCase check_9ad033b7f82c_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ad033b7f82c_30.situation = .yes ∧ e.responseScope check_9ad033b7f82c_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ad033b7f82c_30.branch e = .yes ∧
    e.record check_9ad033b7f82c_30.branch check_9ad033b7f82c_30.response = .yes :=
  documented_iff check_9ad033b7f82c_30 e
example : tests check_9ad033b7f82c_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第六十条（节选）　违反本条例第三条规定的，由县级以上人民政府宗教事务部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_bffa01816302_60 : Rule :=
  ⟨"违反本条例第三条规定的", "由县级以上人民政府宗教事务部门责令改正", .rectify⟩
theorem rule_bffa01816302_60 (e : Evidence) :
    inspectCase check_bffa01816302_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bffa01816302_60.situation = .yes ∧ e.responseScope check_bffa01816302_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bffa01816302_60.branch e = .yes ∧
    e.record check_bffa01816302_60.branch check_bffa01816302_60.response = .yes :=
  documented_iff check_bffa01816302_60 e
example : tests check_bffa01816302_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第六十六条（节选）　违反本条例第三十一条规定，发生重大事故、重大事件未及时报告，造成严重后果的，由县级以上人民政府宗教事务部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_bffa01816302_66 : Rule :=
  ⟨"违反本条例第三十一条规定，发生重大事故、重大事件未及时报告，造成严重后果的", "由县级以上人民政府宗教事务部门责令改正", .rectify⟩
theorem rule_bffa01816302_66 (e : Evidence) :
    inspectCase check_bffa01816302_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bffa01816302_66.situation = .yes ∧ e.responseScope check_bffa01816302_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bffa01816302_66.branch e = .yes ∧
    e.record check_bffa01816302_66.branch check_bffa01816302_66.response = .yes :=
  documented_iff check_bffa01816302_66 e
example : tests check_bffa01816302_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第三十九条（节选）　违反本办法第三十一条规定，未对病死动物和病害动物产品进行无害化处理或者擅自弃置病死动物和病害动物产品的，由农业农村主管部门责令进行无害化处理，所需处理费用由行为人承担，处三千元以上三万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_63e1be03f22c_39 : Rule :=
  ⟨"违反本办法第三十一条规定，未对病死动物和病害动物产品进行无害化处理或者擅自弃置病死动物和病害动物产品的", "由农业农村主管部门责令进行无害化处理，所需处理费用由行为人承担，处三千元以上三万元以下罚款", .impose⟩
theorem rule_63e1be03f22c_39 (e : Evidence) :
    inspectCase check_63e1be03f22c_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63e1be03f22c_39.situation = .yes ∧ e.responseScope check_63e1be03f22c_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63e1be03f22c_39.branch e = .yes ∧
    e.record check_63e1be03f22c_39.branch check_63e1be03f22c_39.response = .yes :=
  documented_iff check_63e1be03f22c_39 e
example : tests check_63e1be03f22c_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第四十条（节选）　违反本办法第三十二条规定，未经执业兽医备案从事动物诊疗等经营活动的，由农业农村主管部门责令停止动物诊疗活动，没收违法所得，并处三千元以上三万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_63e1be03f22c_40 : Rule :=
  ⟨"违反本办法第三十二条规定，未经执业兽医备案从事动物诊疗等经营活动的", "由农业农村主管部门责令停止动物诊疗活动，没收违法所得，并处三千元以上三万元以下罚款", .impose⟩
theorem rule_63e1be03f22c_40 (e : Evidence) :
    inspectCase check_63e1be03f22c_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63e1be03f22c_40.situation = .yes ∧ e.responseScope check_63e1be03f22c_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63e1be03f22c_40.branch e = .yes ∧
    e.record check_63e1be03f22c_40.branch check_63e1be03f22c_40.response = .yes :=
  documented_iff check_63e1be03f22c_40 e
example : tests check_63e1be03f22c_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第三十五条（节选）　学校、幼儿园、医疗机构、村民委员会、居民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员，违反本办法第十三条规定，未向公安机关报案，造成严重后果的，由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_52977c5b15ff_35 : Rule :=
  ⟨"学校、幼儿园、医疗机构、村民委员会、居民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员，违反本办法第十三条规定，未向公安机关报案，造成严重后果的", "由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_52977c5b15ff_35 (e : Evidence) :
    inspectCase check_52977c5b15ff_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_52977c5b15ff_35.situation = .yes ∧ e.responseScope check_52977c5b15ff_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_52977c5b15ff_35.branch e = .yes ∧
    e.record check_52977c5b15ff_35.branch check_52977c5b15ff_35.response = .yes :=
  documented_iff check_52977c5b15ff_35 e
example : tests check_52977c5b15ff_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第三十七条（节选）　任何个人和组织违反本办法，不履行维护国家安全义务或者从事危害国家安全活动的，依法追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_3eae60db6476_37 : Rule :=
  ⟨"任何个人和组织违反本办法，不履行维护国家安全义务或者从事危害国家安全活动的", "依法追究法律责任", .liability⟩
theorem rule_3eae60db6476_37 (e : Evidence) :
    inspectCase check_3eae60db6476_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3eae60db6476_37.situation = .yes ∧ e.responseScope check_3eae60db6476_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3eae60db6476_37.branch e = .yes ∧
    e.record check_3eae60db6476_37.branch check_3eae60db6476_37.response = .yes :=
  documented_iff check_3eae60db6476_37 e
example : tests check_3eae60db6476_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第三十五条（节选）　违反本办法规定，拒不缴纳水土保持补偿费的，由县级以上人民政府水行政主管部门责令限期缴纳；
明示条件分句·责令事项及前提核对
-/
def check_8e3612cdba1d_35 : Rule :=
  ⟨"违反本办法规定，拒不缴纳水土保持补偿费的", "由县级以上人民政府水行政主管部门责令限期缴纳", .rectify⟩
theorem rule_8e3612cdba1d_35 (e : Evidence) :
    inspectCase check_8e3612cdba1d_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e3612cdba1d_35.situation = .yes ∧ e.responseScope check_8e3612cdba1d_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e3612cdba1d_35.branch e = .yes ∧
    e.record check_8e3612cdba1d_35.branch check_8e3612cdba1d_35.response = .yes :=
  documented_iff check_8e3612cdba1d_35 e
example : tests check_8e3612cdba1d_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第二十四条（节选）　违反本办法规定，擅自向天然水域投放水生动植物新物种，或者擅自捕捞有重要经济价值的水生动物苗种和怀卵亲体，造成渔业资源破坏的，由县级以上人民政府渔业行政主管部门或者渔政监督管理机构责令改正，并处以1万元以上5万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_671a464ead47_24 : Rule :=
  ⟨"违反本办法规定，擅自向天然水域投放水生动植物新物种，或者擅自捕捞有重要经济价值的水生动物苗种和怀卵亲体，造成渔业资源破坏的", "由县级以上人民政府渔业行政主管部门或者渔政监督管理机构责令改正，并处以1万元以上5万元以下罚款", .impose⟩
theorem rule_671a464ead47_24 (e : Evidence) :
    inspectCase check_671a464ead47_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_671a464ead47_24.situation = .yes ∧ e.responseScope check_671a464ead47_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_671a464ead47_24.branch e = .yes ∧
    e.record check_671a464ead47_24.branch check_671a464ead47_24.response = .yes :=
  documented_iff check_671a464ead47_24 e
example : tests check_671a464ead47_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第四十三条（节选）　违反本办法规定，未按照规定保存所生产经营的种子样品的，由县级以上人民政府农业农村、林业草原主管部门责令改正，处二千元以上二万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_4d2536d2ddb1_43 : Rule :=
  ⟨"违反本办法规定，未按照规定保存所生产经营的种子样品的", "由县级以上人民政府农业农村、林业草原主管部门责令改正，处二千元以上二万元以下罚款", .impose⟩
theorem rule_4d2536d2ddb1_43 (e : Evidence) :
    inspectCase check_4d2536d2ddb1_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d2536d2ddb1_43.situation = .yes ∧ e.responseScope check_4d2536d2ddb1_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d2536d2ddb1_43.branch e = .yes ∧
    e.record check_4d2536d2ddb1_43.branch check_4d2536d2ddb1_43.response = .yes :=
  documented_iff check_4d2536d2ddb1_43 e
example : tests check_4d2536d2ddb1_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第八十三条（节选）　其他客车违反规定载货或者超过核定人数载人的，处100元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_bed1f4886268_83 : Rule :=
  ⟨"其他客车违反规定载货或者超过核定人数载人的", "处100元罚款", .impose⟩
theorem rule_bed1f4886268_83 (e : Evidence) :
    inspectCase check_bed1f4886268_83 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bed1f4886268_83.situation = .yes ∧ e.responseScope check_bed1f4886268_83.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bed1f4886268_83.branch e = .yes ∧
    e.record check_bed1f4886268_83.branch check_bed1f4886268_83.response = .yes :=
  documented_iff check_bed1f4886268_83 e
example : tests check_bed1f4886268_83 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第三十条（节选）　未成年人的父母或者其他监护人不履行或者不正确履行家庭教育责任的，其所在单位、未成年人就读学校、乡镇人民政府、街道办事处以及居民委员会、村民委员会等相关单位和组织应当予以批评教育、劝诫制止，必要时督促其接受家庭教育指导。
明示条件分句·处罚条件及认定核对
-/
def check_fc88c3d63b66_30 : Rule :=
  ⟨"未成年人的父母或者其他监护人不履行或者不正确履行家庭教育责任的", "其所在单位、未成年人就读学校、乡镇人民政府、街道办事处以及居民委员会、村民委员会等相关单位和组织应当予以批评教育、劝诫制止，必要时督促其接受家庭教育指导", .impose⟩
theorem rule_fc88c3d63b66_30 (e : Evidence) :
    inspectCase check_fc88c3d63b66_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc88c3d63b66_30.situation = .yes ∧ e.responseScope check_fc88c3d63b66_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc88c3d63b66_30.branch e = .yes ∧
    e.record check_fc88c3d63b66_30.branch check_fc88c3d63b66_30.response = .yes :=
  documented_iff check_fc88c3d63b66_30 e
example : tests check_fc88c3d63b66_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第三十条（节选）　棉花生产经营者收购棉花，未真实、完整记录收购检验数据，未按照类别、采收方式、品种、等级分别置放的，由县级以上人民政府市场监督管理部门责令改正，可以处三万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f236b964ad48_30 : Rule :=
  ⟨"棉花生产经营者收购棉花，未真实、完整记录收购检验数据，未按照类别、采收方式、品种、等级分别置放的", "由县级以上人民政府市场监督管理部门责令改正，可以处三万元以下罚款", .impose⟩
theorem rule_f236b964ad48_30 (e : Evidence) :
    inspectCase check_f236b964ad48_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f236b964ad48_30.situation = .yes ∧ e.responseScope check_f236b964ad48_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f236b964ad48_30.branch e = .yes ∧
    e.record check_f236b964ad48_30.branch check_f236b964ad48_30.response = .yes :=
  documented_iff check_f236b964ad48_30 e
example : tests check_f236b964ad48_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第七十一条（节选）　违反本条例规定，用于出租的房屋不符合消防安全要求的，责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_a2e0db76f97d_71 : Rule :=
  ⟨"违反本条例规定，用于出租的房屋不符合消防安全要求的", "责令限期改正", .rectify⟩
theorem rule_a2e0db76f97d_71 (e : Evidence) :
    inspectCase check_a2e0db76f97d_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2e0db76f97d_71.situation = .yes ∧ e.responseScope check_a2e0db76f97d_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2e0db76f97d_71.branch e = .yes ∧
    e.record check_a2e0db76f97d_71.branch check_a2e0db76f97d_71.response = .yes :=
  documented_iff check_a2e0db76f97d_71 e
example : tests check_a2e0db76f97d_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第七十四条（节选）　违反本条例规定，违规充电、停放电动自行车的，责令改正，处警告或者五百元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_a2e0db76f97d_74 : Rule :=
  ⟨"违反本条例规定，违规充电、停放电动自行车的", "责令改正，处警告或者五百元以下罚款", .impose⟩
theorem rule_a2e0db76f97d_74 (e : Evidence) :
    inspectCase check_a2e0db76f97d_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2e0db76f97d_74.situation = .yes ∧ e.responseScope check_a2e0db76f97d_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2e0db76f97d_74.branch e = .yes ∧
    e.record check_a2e0db76f97d_74.branch check_a2e0db76f97d_74.response = .yes :=
  documented_iff check_a2e0db76f97d_74 e
example : tests check_a2e0db76f97d_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第四十一条（节选）　违反本条例第三十三条规定，单位拒不开展病媒生物预防控制工作的，由县级以上人民政府卫生健康主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_a50b22545b23_41 : Rule :=
  ⟨"违反本条例第三十三条规定，单位拒不开展病媒生物预防控制工作的", "由县级以上人民政府卫生健康主管部门责令限期改正", .rectify⟩
theorem rule_a50b22545b23_41 (e : Evidence) :
    inspectCase check_a50b22545b23_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a50b22545b23_41.situation = .yes ∧ e.responseScope check_a50b22545b23_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a50b22545b23_41.branch e = .yes ∧
    e.record check_a50b22545b23_41.branch check_a50b22545b23_41.response = .yes :=
  documented_iff check_a50b22545b23_41 e
example : tests check_a50b22545b23_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第五十八条（节选）　违反本条例第三十五条第二款规定，在风景名胜区、自然保护区的核心区和缓冲区、城镇居民区、文化教育科学研究区等人口集中区域以及法律、法规规定的其他禁止养殖区域建设畜禽养殖场、养殖小区的，由县级以上人民政府环境保护主管部门责令停止违法行为；
明示条件分句·责令事项及前提核对
-/
def check_b58c4cce1097_58 : Rule :=
  ⟨"违反本条例第三十五条第二款规定，在风景名胜区、自然保护区的核心区和缓冲区、城镇居民区、文化教育科学研究区等人口集中区域以及法律、法规规定的其他禁止养殖区域建设畜禽养殖场、养殖小区的", "由县级以上人民政府环境保护主管部门责令停止违法行为", .rectify⟩
theorem rule_b58c4cce1097_58 (e : Evidence) :
    inspectCase check_b58c4cce1097_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b58c4cce1097_58.situation = .yes ∧ e.responseScope check_b58c4cce1097_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b58c4cce1097_58.branch e = .yes ∧
    e.record check_b58c4cce1097_58.branch check_b58c4cce1097_58.response = .yes :=
  documented_iff check_b58c4cce1097_58 e
example : tests check_b58c4cce1097_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第六十二条（节选）　违反本条例第四十九条规定，夜间在城市居民区、医院等区域进行产生噪声污染的施工作业，或者中考、高考期间在居民区和考点周围从事产生噪声污染的活动的，由县级以上人民政府环境保护主管部门责令改正，处五万元以上二十万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_b58c4cce1097_62 : Rule :=
  ⟨"违反本条例第四十九条规定，夜间在城市居民区、医院等区域进行产生噪声污染的施工作业，或者中考、高考期间在居民区和考点周围从事产生噪声污染的活动的", "由县级以上人民政府环境保护主管部门责令改正，处五万元以上二十万元以下罚款", .impose⟩
theorem rule_b58c4cce1097_62 (e : Evidence) :
    inspectCase check_b58c4cce1097_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b58c4cce1097_62.situation = .yes ∧ e.responseScope check_b58c4cce1097_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b58c4cce1097_62.branch e = .yes ∧
    e.record check_b58c4cce1097_62.branch check_b58c4cce1097_62.response = .yes :=
  documented_iff check_b58c4cce1097_62 e
example : tests check_b58c4cce1097_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第四十九条（节选）　药品零售者违反本条例规定，发现第二类精神药品等有相关限制规定的药品超过正常医疗需求，被大量、多次购买，未按照规定报告的，由市场监督管理部门予以警告。
明示条件分句·处罚条件及认定核对
-/
def check_2931ddd6b3a4_49 : Rule :=
  ⟨"药品零售者违反本条例规定，发现第二类精神药品等有相关限制规定的药品超过正常医疗需求，被大量、多次购买，未按照规定报告的", "由市场监督管理部门予以警告", .impose⟩
theorem rule_2931ddd6b3a4_49 (e : Evidence) :
    inspectCase check_2931ddd6b3a4_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2931ddd6b3a4_49.situation = .yes ∧ e.responseScope check_2931ddd6b3a4_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2931ddd6b3a4_49.branch e = .yes ∧
    e.record check_2931ddd6b3a4_49.branch check_2931ddd6b3a4_49.response = .yes :=
  documented_iff check_2931ddd6b3a4_49 e
example : tests check_2931ddd6b3a4_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第二十二条（节选）　统计调查对象中的企业、事业组织、个体工商户虚报、瞒报、伪造、篡改或者拒报、屡次迟报统计资料的，由县级以上人民政府统计机构予以警告，并可处以２０００元以上３万元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_411e0661be46_22 : Rule :=
  ⟨"统计调查对象中的企业、事业组织、个体工商户虚报、瞒报、伪造、篡改或者拒报、屡次迟报统计资料的", "由县级以上人民政府统计机构予以警告，并可处以２０００元以上３万元以下的罚款", .impose⟩
theorem rule_411e0661be46_22 (e : Evidence) :
    inspectCase check_411e0661be46_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_411e0661be46_22.situation = .yes ∧ e.responseScope check_411e0661be46_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_411e0661be46_22.branch e = .yes ∧
    e.record check_411e0661be46_22.branch check_411e0661be46_22.response = .yes :=
  documented_iff check_411e0661be46_22 e
example : tests check_411e0661be46_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第三十一条（节选）　违反本条例第二十三条、第二十四条规定的，由网信部门、公安机关依据职责责令改正；
明示条件分句·责令事项及前提核对
-/
def check_d5b18d4c8fee_31 : Rule :=
  ⟨"违反本条例第二十三条、第二十四条规定的", "由网信部门、公安机关依据职责责令改正", .rectify⟩
theorem rule_d5b18d4c8fee_31 (e : Evidence) :
    inspectCase check_d5b18d4c8fee_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5b18d4c8fee_31.situation = .yes ∧ e.responseScope check_d5b18d4c8fee_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5b18d4c8fee_31.branch e = .yes ∧
    e.record check_d5b18d4c8fee_31.branch check_d5b18d4c8fee_31.response = .yes :=
  documented_iff check_d5b18d4c8fee_31 e
example : tests check_d5b18d4c8fee_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第三十二条（节选）　违反本条例第十五条第一项、第二项、第三项、第四项、第十六条及第三十条的，由有关部门依照《中华人民共和国陆地国界法》《中华人民共和国治安管理处罚法》有关规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a83d2f297a4a_32 : Rule :=
  ⟨"违反本条例第十五条第一项、第二项、第三项、第四项、第十六条及第三十条的", "由有关部门依照《中华人民共和国陆地国界法》《中华人民共和国治安管理处罚法》有关规定处罚", .impose⟩
theorem rule_a83d2f297a4a_32 (e : Evidence) :
    inspectCase check_a83d2f297a4a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a83d2f297a4a_32.situation = .yes ∧ e.responseScope check_a83d2f297a4a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a83d2f297a4a_32.branch e = .yes ∧
    e.record check_a83d2f297a4a_32.branch check_a83d2f297a4a_32.response = .yes :=
  documented_iff check_a83d2f297a4a_32 e
example : tests check_a83d2f297a4a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第四十一条（节选）　违反本条例第三十条规定的，由公安机关责令改正，处五百元以上二千元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_4dbc59060259_41 : Rule :=
  ⟨"违反本条例第三十条规定的", "由公安机关责令改正，处五百元以上二千元以下的罚款", .impose⟩
theorem rule_4dbc59060259_41 (e : Evidence) :
    inspectCase check_4dbc59060259_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4dbc59060259_41.situation = .yes ∧ e.responseScope check_4dbc59060259_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4dbc59060259_41.branch e = .yes ∧
    e.record check_4dbc59060259_41.branch check_4dbc59060259_41.response = .yes :=
  documented_iff check_4dbc59060259_41 e
example : tests check_4dbc59060259_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第四十五条（节选）　实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的，公安机关、人民检察院、人民法院应当予以训诫，并可以责令其接受家庭教育指导，督促其履行监护职责。
明示条件分句·责令事项及前提核对
-/
def check_6ebf0ceac28a_45 : Rule :=
  ⟨"实施严重不良行为的未成年人的父母或者其他监护人不依法履行监护职责的", "公安机关、人民检察院、人民法院应当予以训诫，并可以责令其接受家庭教育指导，督促其履行监护职责", .rectify⟩
theorem rule_6ebf0ceac28a_45 (e : Evidence) :
    inspectCase check_6ebf0ceac28a_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ebf0ceac28a_45.situation = .yes ∧ e.responseScope check_6ebf0ceac28a_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ebf0ceac28a_45.branch e = .yes ∧
    e.record check_6ebf0ceac28a_45.branch check_6ebf0ceac28a_45.response = .yes :=
  documented_iff check_6ebf0ceac28a_45 e
example : tests check_6ebf0ceac28a_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第四十七条（节选）　违反本条例第二十六条、第二十七条、第三十二条规定的，由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的食品，以及用于违法生产经营的工具、设备、原料等物品；
明示条件分句·处罚条件及认定核对
-/
def check_60dd0b435128_47 : Rule :=
  ⟨"违反本条例第二十六条、第二十七条、第三十二条规定的", "由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的食品，以及用于违法生产经营的工具、设备、原料等物品", .impose⟩
theorem rule_60dd0b435128_47 (e : Evidence) :
    inspectCase check_60dd0b435128_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60dd0b435128_47.situation = .yes ∧ e.responseScope check_60dd0b435128_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60dd0b435128_47.branch e = .yes ∧
    e.record check_60dd0b435128_47.branch check_60dd0b435128_47.response = .yes :=
  documented_iff check_60dd0b435128_47 e
example : tests check_60dd0b435128_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第五十七条（节选）　自治区人民政府交通运输主管部门、高速公路管理机构、交通运输综合行政执法机构、公安机关交通管理部门等有关部门及其工作人员在高速公路管理工作中玩忽职守、徇私舞弊、滥用职权的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_da3c012ad40b_57 : Rule :=
  ⟨"自治区人民政府交通运输主管部门、高速公路管理机构、交通运输综合行政执法机构、公安机关交通管理部门等有关部门及其工作人员在高速公路管理工作中玩忽职守、徇私舞弊、滥用职权的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_da3c012ad40b_57 (e : Evidence) :
    inspectCase check_da3c012ad40b_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da3c012ad40b_57.situation = .yes ∧ e.responseScope check_da3c012ad40b_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da3c012ad40b_57.branch e = .yes ∧
    e.record check_da3c012ad40b_57.branch check_da3c012ad40b_57.response = .yes :=
  documented_iff check_da3c012ad40b_57 e
example : tests check_da3c012ad40b_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第六十一条（节选）　违反本条例第五十六条第三项规定，擅自移动、损坏隧道设施设备的，由自治区交通运输综合行政执法机构责令改正，可以处三万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_da3c012ad40b_61 : Rule :=
  ⟨"违反本条例第五十六条第三项规定，擅自移动、损坏隧道设施设备的", "由自治区交通运输综合行政执法机构责令改正，可以处三万元以下罚款", .impose⟩
theorem rule_da3c012ad40b_61 (e : Evidence) :
    inspectCase check_da3c012ad40b_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da3c012ad40b_61.situation = .yes ∧ e.responseScope check_da3c012ad40b_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da3c012ad40b_61.branch e = .yes ∧
    e.record check_da3c012ad40b_61.branch check_da3c012ad40b_61.response = .yes :=
  documented_iff check_da3c012ad40b_61 e
example : tests check_da3c012ad40b_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
