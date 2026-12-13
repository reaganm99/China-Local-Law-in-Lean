import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第四十一条（节选）　个体工商户、私营企业法人代表及其职工违反本条例的有关规定，拒绝、阻挠国家工作人员依法执行公务，触犯《中华人民共和国治安管理处罚法》的，由公安机关依法处罚；
明示条件分句·处罚条件及认定核对
-/
def check_2b3f3302ce0d_41 : Rule :=
  ⟨"个体工商户、私营企业法人代表及其职工违反本条例的有关规定，拒绝、阻挠国家工作人员依法执行公务，触犯《中华人民共和国治安管理处罚法》的", "由公安机关依法处罚", .impose⟩
theorem rule_2b3f3302ce0d_41 (e : Evidence) :
    inspectCase check_2b3f3302ce0d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b3f3302ce0d_41.situation = .yes ∧ e.responseScope check_2b3f3302ce0d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b3f3302ce0d_41.branch e = .yes ∧
    e.record check_2b3f3302ce0d_41.branch check_2b3f3302ce0d_41.response = .yes :=
  documented_iff check_2b3f3302ce0d_41 e
example : tests check_2b3f3302ce0d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第六十一条（节选）　县级以上中医药主管部门及其他有关部门未履行本条例规定的职责的，由本级人民政府或者上级人民政府有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_c552c996af78_61 : Rule :=
  ⟨"县级以上中医药主管部门及其他有关部门未履行本条例规定的职责的", "由本级人民政府或者上级人民政府有关部门责令改正", .rectify⟩
theorem rule_c552c996af78_61 (e : Evidence) :
    inspectCase check_c552c996af78_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c552c996af78_61.situation = .yes ∧ e.responseScope check_c552c996af78_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c552c996af78_61.branch e = .yes ∧
    e.record check_c552c996af78_61.branch check_c552c996af78_61.response = .yes :=
  documented_iff check_c552c996af78_61 e
example : tests check_c552c996af78_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第十九条（节选）　拒绝、阻碍体育行政管理人员依法执行公务，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_cbecf423e4da_19 : Rule :=
  ⟨"拒绝、阻碍体育行政管理人员依法执行公务，构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚", .impose⟩
theorem rule_cbecf423e4da_19 (e : Evidence) :
    inspectCase check_cbecf423e4da_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbecf423e4da_19.situation = .yes ∧ e.responseScope check_cbecf423e4da_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbecf423e4da_19.branch e = .yes ∧
    e.record check_cbecf423e4da_19.branch check_cbecf423e4da_19.response = .yes :=
  documented_iff check_cbecf423e4da_19 e
example : tests check_cbecf423e4da_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第二十条（节选）　举报受理机构和公安部门，未依法按照举报人的请求履行保护职责，造成严重后果的，应当追究直接责任人和有关负责人的责任。
明示条件分句·追责前提及认定核对
-/
def check_b7a54b5d0b4a_20 : Rule :=
  ⟨"举报受理机构和公安部门，未依法按照举报人的请求履行保护职责，造成严重后果的", "应当追究直接责任人和有关负责人的责任", .liability⟩
theorem rule_b7a54b5d0b4a_20 (e : Evidence) :
    inspectCase check_b7a54b5d0b4a_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7a54b5d0b4a_20.situation = .yes ∧ e.responseScope check_b7a54b5d0b4a_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7a54b5d0b4a_20.branch e = .yes ∧
    e.record check_b7a54b5d0b4a_20.branch check_b7a54b5d0b4a_20.response = .yes :=
  documented_iff check_b7a54b5d0b4a_20 e
example : tests check_b7a54b5d0b4a_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第三十六条（节选）　国家建设项目的项目法人或者建设单位未按规定期限和要求执行审计决定的，审计机关应当责令限期执行；
明示条件分句·责令事项及前提核对
-/
def check_17f1625481ff_36 : Rule :=
  ⟨"国家建设项目的项目法人或者建设单位未按规定期限和要求执行审计决定的", "审计机关应当责令限期执行", .rectify⟩
theorem rule_17f1625481ff_36 (e : Evidence) :
    inspectCase check_17f1625481ff_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_17f1625481ff_36.situation = .yes ∧ e.responseScope check_17f1625481ff_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_17f1625481ff_36.branch e = .yes ∧
    e.record check_17f1625481ff_36.branch check_17f1625481ff_36.response = .yes :=
  documented_iff check_17f1625481ff_36 e
example : tests check_17f1625481ff_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第三十二条（节选）　违反本办法规定，擅自转让、出租、抵押划拨土地使用权的，由县级以上土地管理部门没收非法所得。
明示条件分句·处罚条件及认定核对
-/
def check_550fe6edd2e0_32 : Rule :=
  ⟨"违反本办法规定，擅自转让、出租、抵押划拨土地使用权的", "由县级以上土地管理部门没收非法所得", .impose⟩
theorem rule_550fe6edd2e0_32 (e : Evidence) :
    inspectCase check_550fe6edd2e0_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_550fe6edd2e0_32.situation = .yes ∧ e.responseScope check_550fe6edd2e0_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_550fe6edd2e0_32.branch e = .yes ∧
    e.record check_550fe6edd2e0_32.branch check_550fe6edd2e0_32.response = .yes :=
  documented_iff check_550fe6edd2e0_32 e
example : tests check_550fe6edd2e0_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第三十五条（节选）　违反本办法规定转让、出租、抵押土地使用权或地上建筑物、其他附着物不履行登记手续的，分别由县级以上土地管理部门、房产管理部门责令限期补办登记手续，并可处以土地使用权价款或房屋价款百分之一以上百分之五以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_550fe6edd2e0_35 : Rule :=
  ⟨"违反本办法规定转让、出租、抵押土地使用权或地上建筑物、其他附着物不履行登记手续的", "分别由县级以上土地管理部门、房产管理部门责令限期补办登记手续，并可处以土地使用权价款或房屋价款百分之一以上百分之五以下的罚款", .impose⟩
theorem rule_550fe6edd2e0_35 (e : Evidence) :
    inspectCase check_550fe6edd2e0_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_550fe6edd2e0_35.situation = .yes ∧ e.responseScope check_550fe6edd2e0_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_550fe6edd2e0_35.branch e = .yes ∧
    e.record check_550fe6edd2e0_35.branch check_550fe6edd2e0_35.response = .yes :=
  documented_iff check_550fe6edd2e0_35 e
example : tests check_550fe6edd2e0_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第十八条（节选）　不合格的，按照有关规定进行处理。
明示条件分句·处理依据转引核对
-/
def check_ea4629deffd2_18 : Rule :=
  ⟨"不合格的", "按照有关规定进行处理", .refer⟩
theorem rule_ea4629deffd2_18 (e : Evidence) :
    inspectCase check_ea4629deffd2_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea4629deffd2_18.situation = .yes ∧ e.responseScope check_ea4629deffd2_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea4629deffd2_18.branch e = .yes ∧
    e.record check_ea4629deffd2_18.branch check_ea4629deffd2_18.response = .yes :=
  documented_iff check_ea4629deffd2_18 e
example : tests check_ea4629deffd2_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第三十三条（节选）　学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未依照本办法第二十一条规定向公安机关报案，造成严重后果的，由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_9820746e7b81_33 : Rule :=
  ⟨"学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未依照本办法第二十一条规定向公安机关报案，造成严重后果的", "由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_9820746e7b81_33 (e : Evidence) :
    inspectCase check_9820746e7b81_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9820746e7b81_33.situation = .yes ∧ e.responseScope check_9820746e7b81_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9820746e7b81_33.branch e = .yes ∧
    e.record check_9820746e7b81_33.branch check_9820746e7b81_33.response = .yes :=
  documented_iff check_9820746e7b81_33 e
example : tests check_9820746e7b81_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第六十四条（节选）　学校、幼儿园、托育机构及其教职员工违反本办法第十八条、第十九条、第二十一条规定的，由公安、教育、卫生健康等部门按照职责分工责令改正；
明示条件分句·责令事项及前提核对
-/
def check_22c5cd8c48b6_64 : Rule :=
  ⟨"学校、幼儿园、托育机构及其教职员工违反本办法第十八条、第十九条、第二十一条规定的", "由公安、教育、卫生健康等部门按照职责分工责令改正", .rectify⟩
theorem rule_22c5cd8c48b6_64 (e : Evidence) :
    inspectCase check_22c5cd8c48b6_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_22c5cd8c48b6_64.situation = .yes ∧ e.responseScope check_22c5cd8c48b6_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_22c5cd8c48b6_64.branch e = .yes ∧
    e.record check_22c5cd8c48b6_64.branch check_22c5cd8c48b6_64.response = .yes :=
  documented_iff check_22c5cd8c48b6_64 e
example : tests check_22c5cd8c48b6_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第五十三条（节选）　违反本办法第二十七条第一款规定，未按照规定缴纳残疾人就业保障金的，由财政部门给予警告，责令限期缴纳；
明示条件分句·处罚条件及认定核对
-/
def check_bed25dc007e5_53 : Rule :=
  ⟨"违反本办法第二十七条第一款规定，未按照规定缴纳残疾人就业保障金的", "由财政部门给予警告，责令限期缴纳", .impose⟩
theorem rule_bed25dc007e5_53 (e : Evidence) :
    inspectCase check_bed25dc007e5_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bed25dc007e5_53.situation = .yes ∧ e.responseScope check_bed25dc007e5_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bed25dc007e5_53.branch e = .yes ∧
    e.record check_bed25dc007e5_53.branch check_bed25dc007e5_53.response = .yes :=
  documented_iff check_bed25dc007e5_53 e
example : tests check_bed25dc007e5_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第四十条（节选）　母婴保健服务机构及其工作人员不按《母婴保健法》和本办法规定提供母婴保健技术服务的，由同级卫生健康主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_9bcc500c60e1_40 : Rule :=
  ⟨"母婴保健服务机构及其工作人员不按《母婴保健法》和本办法规定提供母婴保健技术服务的", "由同级卫生健康主管部门责令限期改正", .rectify⟩
theorem rule_9bcc500c60e1_40 (e : Evidence) :
    inspectCase check_9bcc500c60e1_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9bcc500c60e1_40.situation = .yes ∧ e.responseScope check_9bcc500c60e1_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9bcc500c60e1_40.branch e = .yes ∧
    e.record check_9bcc500c60e1_40.branch check_9bcc500c60e1_40.response = .yes :=
  documented_iff check_9bcc500c60e1_40 e
example : tests check_9bcc500c60e1_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第七十条（节选）　违反本办法规定，不履行优待老年人义务的，由县级以上民政、卫生健康、住房和城乡建设、文化和旅游、交通运输等部门按照各自职责责令改正。
明示条件分句·责令事项及前提核对
-/
def check_d8db80da7842_70 : Rule :=
  ⟨"违反本办法规定，不履行优待老年人义务的", "由县级以上民政、卫生健康、住房和城乡建设、文化和旅游、交通运输等部门按照各自职责责令改正", .rectify⟩
theorem rule_d8db80da7842_70 (e : Evidence) :
    inspectCase check_d8db80da7842_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d8db80da7842_70.situation = .yes ∧ e.responseScope check_d8db80da7842_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d8db80da7842_70.branch e = .yes ∧
    e.record check_d8db80da7842_70.branch check_d8db80da7842_70.response = .yes :=
  documented_iff check_d8db80da7842_70 e
example : tests check_d8db80da7842_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第五十四条（节选）　阻挠、妨碍草原监理执法，构成违反治安管理行为的，由公安机关按照《中华人民共和国治安管理处罚法》予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f7d01ea47b07_54 : Rule :=
  ⟨"阻挠、妨碍草原监理执法，构成违反治安管理行为的", "由公安机关按照《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_f7d01ea47b07_54 (e : Evidence) :
    inspectCase check_f7d01ea47b07_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7d01ea47b07_54.situation = .yes ∧ e.responseScope check_f7d01ea47b07_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7d01ea47b07_54.branch e = .yes ∧
    e.record check_f7d01ea47b07_54.branch check_f7d01ea47b07_54.response = .yes :=
  documented_iff check_f7d01ea47b07_54 e
example : tests check_f7d01ea47b07_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第八十三条（节选）　非机动车驾驶人违反道路通行规定的，由县级以上公安机关交通管理部门处以警告或者二十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_d4eb0b0ee6bd_83 : Rule :=
  ⟨"非机动车驾驶人违反道路通行规定的", "由县级以上公安机关交通管理部门处以警告或者二十元罚款", .impose⟩
theorem rule_d4eb0b0ee6bd_83 (e : Evidence) :
    inspectCase check_d4eb0b0ee6bd_83 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4eb0b0ee6bd_83.situation = .yes ∧ e.responseScope check_d4eb0b0ee6bd_83.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4eb0b0ee6bd_83.branch e = .yes ∧
    e.record check_d4eb0b0ee6bd_83.branch check_d4eb0b0ee6bd_83.response = .yes :=
  documented_iff check_d4eb0b0ee6bd_83 e
example : tests check_d4eb0b0ee6bd_83 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第八十六条（节选）　运载超限的不可解体的物品，未按公安机关交通管理部门指定的时间、路线、速度行驶或者未悬挂明显标志的，由公安机关交通管理部门责令改正，并处二百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_d4eb0b0ee6bd_86 : Rule :=
  ⟨"运载超限的不可解体的物品，未按公安机关交通管理部门指定的时间、路线、速度行驶或者未悬挂明显标志的", "由公安机关交通管理部门责令改正，并处二百元罚款", .impose⟩
theorem rule_d4eb0b0ee6bd_86 (e : Evidence) :
    inspectCase check_d4eb0b0ee6bd_86 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4eb0b0ee6bd_86.situation = .yes ∧ e.responseScope check_d4eb0b0ee6bd_86.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4eb0b0ee6bd_86.branch e = .yes ∧
    e.record check_d4eb0b0ee6bd_86.branch check_d4eb0b0ee6bd_86.response = .yes :=
  documented_iff check_d4eb0b0ee6bd_86 e
example : tests check_d4eb0b0ee6bd_86 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第九十六条（节选）　驾驶违反规定加装、改装和使用高音装置、镜面反光遮阳膜、非车灯闪光设备和其他影响道路交通安全的灯光设备的机动车上道路行驶的，由县级以上公安机关交通管理部门责令自行拆除，处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d4eb0b0ee6bd_96 : Rule :=
  ⟨"驾驶违反规定加装、改装和使用高音装置、镜面反光遮阳膜、非车灯闪光设备和其他影响道路交通安全的灯光设备的机动车上道路行驶的", "由县级以上公安机关交通管理部门责令自行拆除，处二百元罚款", .impose⟩
theorem rule_d4eb0b0ee6bd_96 (e : Evidence) :
    inspectCase check_d4eb0b0ee6bd_96 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4eb0b0ee6bd_96.situation = .yes ∧ e.responseScope check_d4eb0b0ee6bd_96.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4eb0b0ee6bd_96.branch e = .yes ∧
    e.record check_d4eb0b0ee6bd_96.branch check_d4eb0b0ee6bd_96.response = .yes :=
  documented_iff check_d4eb0b0ee6bd_96 e
example : tests check_d4eb0b0ee6bd_96 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第一百零六条（节选）　公安机关交通管理部门及其交通警察有本办法第一百零四条所列行为之一，给当事人造成损失的，应当依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_d4eb0b0ee6bd_106 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察有本办法第一百零四条所列行为之一，给当事人造成损失的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_d4eb0b0ee6bd_106 (e : Evidence) :
    inspectCase check_d4eb0b0ee6bd_106 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4eb0b0ee6bd_106.situation = .yes ∧ e.responseScope check_d4eb0b0ee6bd_106.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4eb0b0ee6bd_106.branch e = .yes ∧
    e.record check_d4eb0b0ee6bd_106.branch check_d4eb0b0ee6bd_106.response = .yes :=
  documented_iff check_d4eb0b0ee6bd_106 e
example : tests check_d4eb0b0ee6bd_106 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第三十九条（节选）　因监理责任造成损失的，监理单位应依法承担相应的赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_7e62a9b07b49_39 : Rule :=
  ⟨"因监理责任造成损失的", "监理单位应依法承担相应的赔偿责任", .compensate⟩
theorem rule_7e62a9b07b49_39 (e : Evidence) :
    inspectCase check_7e62a9b07b49_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7e62a9b07b49_39.situation = .yes ∧ e.responseScope check_7e62a9b07b49_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7e62a9b07b49_39.branch e = .yes ∧
    e.record check_7e62a9b07b49_39.branch check_7e62a9b07b49_39.response = .yes :=
  documented_iff check_7e62a9b07b49_39 e
example : tests check_7e62a9b07b49_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第八十六条（节选）　违反本条例规定，损害旅游者合法权益，造成旅游者人身伤害、财产损失的，应当依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_115f71d614de_86 : Rule :=
  ⟨"违反本条例规定，损害旅游者合法权益，造成旅游者人身伤害、财产损失的", "应当依法承担民事责任", .liability⟩
theorem rule_115f71d614de_86 (e : Evidence) :
    inspectCase check_115f71d614de_86 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_115f71d614de_86.situation = .yes ∧ e.responseScope check_115f71d614de_86.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_115f71d614de_86.branch e = .yes ∧
    e.record check_115f71d614de_86.branch check_115f71d614de_86.response = .yes :=
  documented_iff check_115f71d614de_86 e
example : tests check_115f71d614de_86 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第三十五条（节选）　行为人违反无线电管理相关法律法规，受到行政处罚的，省无线电主管部门及其派出机构应当将处罚信息录入省公共信用信息平台，并依法向社会公布。
明示条件分句·处罚条件及认定核对
-/
def check_7b73e7fdc556_35 : Rule :=
  ⟨"行为人违反无线电管理相关法律法规，受到行政处罚的", "省无线电主管部门及其派出机构应当将处罚信息录入省公共信用信息平台，并依法向社会公布", .impose⟩
theorem rule_7b73e7fdc556_35 (e : Evidence) :
    inspectCase check_7b73e7fdc556_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7b73e7fdc556_35.situation = .yes ∧ e.responseScope check_7b73e7fdc556_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7b73e7fdc556_35.branch e = .yes ∧
    e.record check_7b73e7fdc556_35.branch check_7b73e7fdc556_35.response = .yes :=
  documented_iff check_7b73e7fdc556_35 e
example : tests check_7b73e7fdc556_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第二十九条（节选）　阻碍水行政执法人员执行公务违反治安管理规定的，由公安机关依照《中华人民共和国治安管理处罚法》给予处罚；
明示条件分句·处罚条件及认定核对
-/
def check_7b5cea3799a4_29 : Rule :=
  ⟨"阻碍水行政执法人员执行公务违反治安管理规定的", "由公安机关依照《中华人民共和国治安管理处罚法》给予处罚", .impose⟩
theorem rule_7b5cea3799a4_29 (e : Evidence) :
    inspectCase check_7b5cea3799a4_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7b5cea3799a4_29.situation = .yes ∧ e.responseScope check_7b5cea3799a4_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7b5cea3799a4_29.branch e = .yes ∧
    e.record check_7b5cea3799a4_29.branch check_7b5cea3799a4_29.response = .yes :=
  documented_iff check_7b5cea3799a4_29 e
example : tests check_7b5cea3799a4_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第四十一条（节选）　违反本条例第十三条规定，测绘成果保管单位未按照测绘成果资料的保管制度管理测绘成果资料，造成测绘成果资料损毁、散失，或者擅自转让汇交的测绘成果资料的，由测绘地理信息主管部门给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_089c427b2d2f_41 : Rule :=
  ⟨"违反本条例第十三条规定，测绘成果保管单位未按照测绘成果资料的保管制度管理测绘成果资料，造成测绘成果资料损毁、散失，或者擅自转让汇交的测绘成果资料的", "由测绘地理信息主管部门给予警告，责令改正", .impose⟩
theorem rule_089c427b2d2f_41 (e : Evidence) :
    inspectCase check_089c427b2d2f_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_089c427b2d2f_41.situation = .yes ∧ e.responseScope check_089c427b2d2f_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_089c427b2d2f_41.branch e = .yes ∧
    e.record check_089c427b2d2f_41.branch check_089c427b2d2f_41.response = .yes :=
  documented_iff check_089c427b2d2f_41 e
example : tests check_089c427b2d2f_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第四十三条（节选）　国有煤炭、石油、天然气开发单位违反本条例规定，造成环境污染事故或者不履行环境治理责任的，对负有责任的领导人员和直接责任人员，依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_92a292533651_43 : Rule :=
  ⟨"国有煤炭、石油、天然气开发单位违反本条例规定，造成环境污染事故或者不履行环境治理责任的", "对负有责任的领导人员和直接责任人员，依法给予处分", .discipline⟩
theorem rule_92a292533651_43 (e : Evidence) :
    inspectCase check_92a292533651_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92a292533651_43.situation = .yes ∧ e.responseScope check_92a292533651_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92a292533651_43.branch e = .yes ∧
    e.record check_92a292533651_43.branch check_92a292533651_43.response = .yes :=
  documented_iff check_92a292533651_43 e
example : tests check_92a292533651_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第三十四条（节选）　违反本条例第十六条、第十九条、第二十三条第二款相关规定的，分别由环境保护、公安、农业行政部门根据相关法律法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ac633ebc2004_34 : Rule :=
  ⟨"违反本条例第十六条、第十九条、第二十三条第二款相关规定的", "分别由环境保护、公安、农业行政部门根据相关法律法规予以处罚", .impose⟩
theorem rule_ac633ebc2004_34 (e : Evidence) :
    inspectCase check_ac633ebc2004_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ac633ebc2004_34.situation = .yes ∧ e.responseScope check_ac633ebc2004_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ac633ebc2004_34.branch e = .yes ∧
    e.record check_ac633ebc2004_34.branch check_ac633ebc2004_34.response = .yes :=
  documented_iff check_ac633ebc2004_34 e
example : tests check_ac633ebc2004_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第二十三条（节选）　生态环境监测服务机构在生态环境监测服务活动中有篡改、伪造监测数据等弄虚作假行为，对造成的环境污染和生态破坏负有责任的，除依照有关法律法规规定予以处罚外，还应当依照《中华人民共和国生态环境法典》的规定，与造成环境污染和生态破坏的其他责任者承担连带责任。
明示条件分句·处罚条件及认定核对
-/
def check_459b02bc5b9d_23 : Rule :=
  ⟨"生态环境监测服务机构在生态环境监测服务活动中有篡改、伪造监测数据等弄虚作假行为，对造成的环境污染和生态破坏负有责任的", "除依照有关法律法规规定予以处罚外，还应当依照《中华人民共和国生态环境法典》的规定，与造成环境污染和生态破坏的其他责任者承担连带责任", .impose⟩
theorem rule_459b02bc5b9d_23 (e : Evidence) :
    inspectCase check_459b02bc5b9d_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_459b02bc5b9d_23.situation = .yes ∧ e.responseScope check_459b02bc5b9d_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_459b02bc5b9d_23.branch e = .yes ∧
    e.record check_459b02bc5b9d_23.branch check_459b02bc5b9d_23.response = .yes :=
  documented_iff check_459b02bc5b9d_23 e
example : tests check_459b02bc5b9d_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第五十八条（节选）　拒绝、阻碍知识产权主管部门、负有知识产权保护职责的部门依法行使职权的，由知识产权主管部门或者负有知识产权保护职责的部门予以警告；
明示条件分句·处罚条件及认定核对
-/
def check_4c67cd539f8b_58 : Rule :=
  ⟨"拒绝、阻碍知识产权主管部门、负有知识产权保护职责的部门依法行使职权的", "由知识产权主管部门或者负有知识产权保护职责的部门予以警告", .impose⟩
theorem rule_4c67cd539f8b_58 (e : Evidence) :
    inspectCase check_4c67cd539f8b_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c67cd539f8b_58.situation = .yes ∧ e.responseScope check_4c67cd539f8b_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c67cd539f8b_58.branch e = .yes ∧
    e.record check_4c67cd539f8b_58.branch check_4c67cd539f8b_58.response = .yes :=
  documented_iff check_4c67cd539f8b_58 e
example : tests check_4c67cd539f8b_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第三十六条（节选）　在社会治安综合治理工作中，弄虚作假骗取荣誉的，由批准机关撤销其荣誉称号，并追究直接负责的主管人员和其他直接责任人员的行政责任。
明示条件分句·追责前提及认定核对
-/
def check_ef23a25d815c_36 : Rule :=
  ⟨"在社会治安综合治理工作中，弄虚作假骗取荣誉的", "由批准机关撤销其荣誉称号，并追究直接负责的主管人员和其他直接责任人员的行政责任", .liability⟩
theorem rule_ef23a25d815c_36 (e : Evidence) :
    inspectCase check_ef23a25d815c_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef23a25d815c_36.situation = .yes ∧ e.responseScope check_ef23a25d815c_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef23a25d815c_36.branch e = .yes ∧
    e.record check_ef23a25d815c_36.branch check_ef23a25d815c_36.response = .yes :=
  documented_iff check_ef23a25d815c_36 e
example : tests check_ef23a25d815c_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第五十四条（节选）　违反本条例第三十二条规定，公共机构不执行节能产品、设备政府采购名录，未按照国家有关强制采购或者优先采购的规定采购列入节能产品、设备政府采购名录中的产品、设备，或者采购国家明令淘汰的用能产品、设备的，由政府采购监督管理部门给予警告，可以并处采购金额千分之十的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_4c1341e9c87e_54 : Rule :=
  ⟨"违反本条例第三十二条规定，公共机构不执行节能产品、设备政府采购名录，未按照国家有关强制采购或者优先采购的规定采购列入节能产品、设备政府采购名录中的产品、设备，或者采购国家明令淘汰的用能产品、设备的", "由政府采购监督管理部门给予警告，可以并处采购金额千分之十的罚款", .impose⟩
theorem rule_4c1341e9c87e_54 (e : Evidence) :
    inspectCase check_4c1341e9c87e_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c1341e9c87e_54.situation = .yes ∧ e.responseScope check_4c1341e9c87e_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c1341e9c87e_54.branch e = .yes ∧
    e.record check_4c1341e9c87e_54.branch check_4c1341e9c87e_54.response = .yes :=
  documented_iff check_4c1341e9c87e_54 e
example : tests check_4c1341e9c87e_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
