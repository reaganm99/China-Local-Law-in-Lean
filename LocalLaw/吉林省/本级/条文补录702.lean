import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第五条（节选）　各级人民政府应当对本行政区域的生态环境质量负责。
各级职责
-/
def check_e8d0998cc9fc_5 : Rule := ⟨.localLevels, "各级人民政府", "对本行政区域的生态环境质量负责", false⟩
theorem rule_e8d0998cc9fc_5 (xs : List Entry) :
    review check_e8d0998cc9fc_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8d0998cc9fc_5 x :=
  witness _ _
example : tests check_e8d0998cc9fc_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第二十四条（节选）　县级以上人民政府卫生计生主管部门应当制定农村饮用水卫生安全应急预案，提高对农村饮用水卫生风险的预警预测能力，及时处置农村饮用水卫生安全突发事件。
县级以上职责
-/
def check_b95ea75c776f_24 : Rule := ⟨.countyUp, "县级以上人民政府卫生计生主管部门", "制定农村饮用水卫生安全应急预案，提高对农村饮用水卫生风险的预警预测能力，及时处置农村饮用水卫生安全突发事件", false⟩
theorem rule_b95ea75c776f_24 (xs : List Entry) :
    review check_b95ea75c776f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b95ea75c776f_24 x :=
  witness _ _
example : tests check_b95ea75c776f_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第二十六条（节选）　任何单位和个人不得生产、销售、使用无卫生许可的涉水产品。
普遍禁止
-/
def check_b95ea75c776f_26 : Rule := ⟨.publicActors, "任何单位和个人", "生产、销售、使用无卫生许可的涉水产品", true⟩
theorem rule_b95ea75c776f_26 (xs : List Entry) :
    review check_b95ea75c776f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b95ea75c776f_26 x :=
  witness _ _
example : tests check_b95ea75c776f_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第三十六条（节选）　县级以上人民政府卫生计生主管部门及其卫生监督机构应当公开举报电话、电子邮箱等，受理对违反饮用水法律、法规行为的举报，并依法调查处理。
县级以上职责
-/
def check_b95ea75c776f_36 : Rule := ⟨.countyUp, "县级以上人民政府卫生计生主管部门及其卫生监督机构", "公开举报电话、电子邮箱等，受理对违反饮用水法律、法规行为的举报，并依法调查处理", false⟩
theorem rule_b95ea75c776f_36 (xs : List Entry) :
    review check_b95ea75c776f_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b95ea75c776f_36 x :=
  witness _ _
example : tests check_b95ea75c776f_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第十五条（节选）　任何单位和个人不得破坏或者擅自移动电力设施保护标志和安全警示标志。
普遍禁止
-/
def check_d70b7ebaa6e2_15 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者擅自移动电力设施保护标志和安全警示标志", true⟩
theorem rule_d70b7ebaa6e2_15 (xs : List Entry) :
    review check_d70b7ebaa6e2_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d70b7ebaa6e2_15 x :=
  witness _ _
example : tests check_d70b7ebaa6e2_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第十六条（节选）　任何单位和个人不得非法干扰或者阻碍电力企业、其他电力设施所有人或者管理人对电力设施的巡视、维护、检修、消除隐患以及故障抢修和事故处理。
普遍禁止
-/
def check_d70b7ebaa6e2_16 : Rule := ⟨.publicActors, "任何单位和个人", "非法干扰或者阻碍电力企业、其他电力设施所有人或者管理人对电力设施的巡视、维护、检修、消除隐患以及故障抢修和事故处理", true⟩
theorem rule_d70b7ebaa6e2_16 (xs : List Entry) :
    review check_d70b7ebaa6e2_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d70b7ebaa6e2_16 x :=
  witness _ _
example : tests check_d70b7ebaa6e2_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第三十条（节选）　县级以上人民政府自然资源、交通运输、农业农村、林业和草原等有关部门应当按照国土空间规划，安排和预留相应的变电站、换流站、配电站（所）等电力设施用地和架空电力线路走廊、电力线缆通道、电力设施保护区等空间。
县级以上职责
-/
def check_d70b7ebaa6e2_30 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、交通运输、农业农村、林业和草原等有关部门", "按照国土空间规划，安排和预留相应的变电站、换流站、配电站（所）等电力设施用地和架空电力线路走廊、电力线缆通道、电力设施保护区等空间", false⟩
theorem rule_d70b7ebaa6e2_30 (xs : List Entry) :
    review check_d70b7ebaa6e2_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d70b7ebaa6e2_30 x :=
  witness _ _
example : tests check_d70b7ebaa6e2_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第十三条（节选）　任何单位和个人不得冒用或者使用伪造的畜禽屠宰证书。
普遍禁止
-/
def check_4345d502c9a6_13 : Rule := ⟨.publicActors, "任何单位和个人", "冒用或者使用伪造的畜禽屠宰证书", true⟩
theorem rule_4345d502c9a6_13 (xs : List Entry) :
    review check_4345d502c9a6_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4345d502c9a6_13 x :=
  witness _ _
example : tests check_4345d502c9a6_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第三十四条（节选）　县级以上人民政府畜禽屠宰主管部门应当根据畜禽屠宰质量安全风险监测结果，确定畜禽屠宰监督管理重点、方式和频次，加强对畜禽屠宰厂质量安全管理状况的监督检查。
县级以上职责
-/
def check_4345d502c9a6_34 : Rule := ⟨.countyUp, "县级以上人民政府畜禽屠宰主管部门", "根据畜禽屠宰质量安全风险监测结果，确定畜禽屠宰监督管理重点、方式和频次，加强对畜禽屠宰厂质量安全管理状况的监督检查", false⟩
theorem rule_4345d502c9a6_34 (xs : List Entry) :
    review check_4345d502c9a6_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4345d502c9a6_34 x :=
  witness _ _
example : tests check_4345d502c9a6_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第三十八条（节选）　县级以上人民政府畜禽屠宰主管部门和市场监督管理、公安等相关部门应当加强畜禽屠宰质量安全监督管理的协调配合和执法衔接，及时通报和共享畜禽产品质量安全信息。
县级以上职责
-/
def check_4345d502c9a6_38 : Rule := ⟨.countyUp, "县级以上人民政府畜禽屠宰主管部门和市场监督管理、公安等相关部门", "加强畜禽屠宰质量安全监督管理的协调配合和执法衔接，及时通报和共享畜禽产品质量安全信息", false⟩
theorem rule_4345d502c9a6_38 (xs : List Entry) :
    review check_4345d502c9a6_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4345d502c9a6_38 x :=
  witness _ _
example : tests check_4345d502c9a6_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第五条（节选）　县级以上人民政府各有关部门应当按照各自的职责，协助同级地质矿产主管部门做好矿产资源储量的管理工作。
县级以上职责
-/
def check_958672ca2485_5 : Rule := ⟨.countyUp, "县级以上人民政府各有关部门", "按照各自的职责，协助同级地质矿产主管部门做好矿产资源储量的管理工作", false⟩
theorem rule_958672ca2485_5 (xs : List Entry) :
    review check_958672ca2485_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_958672ca2485_5 x :=
  witness _ _
example : tests check_958672ca2485_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第十条（节选）　村民委员会、居民委员会应当采取措施，加强村屯、社区村（居）民和流动人口的禁毒宣传教育。
村居委员会职责
-/
def check_d544f69c1a05_10 : Rule := ⟨.committees, "村民委员会、居民委员会", "采取措施，加强村屯、社区村（居）民和流动人口的禁毒宣传教育", false⟩
theorem rule_d544f69c1a05_10 (xs : List Entry) :
    review check_d544f69c1a05_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d544f69c1a05_10 x :=
  witness _ _
example : tests check_d544f69c1a05_10 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第三十四条（节选）　各级人民政府和公安、司法行政、人力资源和社会保障、卫生健康等部门应当采取措施，加强对禁毒工作人员的职业保护，防范和减少禁毒工作中的职业风险。
各级职责
-/
def check_d544f69c1a05_34 : Rule := ⟨.localLevels, "各级人民政府和公安、司法行政、人力资源和社会保障、卫生健康等部门", "采取措施，加强对禁毒工作人员的职业保护，防范和减少禁毒工作中的职业风险", false⟩
theorem rule_d544f69c1a05_34 (xs : List Entry) :
    review check_d544f69c1a05_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d544f69c1a05_34 x :=
  witness _ _
example : tests check_d544f69c1a05_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第二十七条（节选）　任何组织和个人不得侵占或者挪用科协以及科学技术团体的经费。
普遍禁止
-/
def check_574836463789_27 : Rule := ⟨.publicActors, "任何组织和个人", "侵占或者挪用科协以及科学技术团体的经费", true⟩
theorem rule_574836463789_27 (xs : List Entry) :
    review check_574836463789_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_574836463789_27 x :=
  witness _ _
example : tests check_574836463789_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第二十四条（节选）　县级以上人民政府应当加强农业科技社会化服务体系建设，鼓励和引导农业科学技术服务机构、科技特派员和农村群众性科学技术组织为种植业、林业、畜牧业、渔业的发展以及人参、梅花鹿、肉牛、食用菌等吉林特色农产品的开发提供科学技术服务，为从业人员提供科学技术培训和指导。
县级以上职责
-/
def check_513a1b55672b_24 : Rule := ⟨.countyUp, "县级以上人民政府", "加强农业科技社会化服务体系建设，鼓励和引导农业科学技术服务机构、科技特派员和农村群众性科学技术组织为种植业、林业、畜牧业、渔业的发展以及人参、梅花鹿、肉牛、食用菌等吉林特色农产品的开发提供科学技术服务，为从业人员提供科学技术培训和指导", false⟩
theorem rule_513a1b55672b_24 (xs : List Entry) :
    review check_513a1b55672b_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_513a1b55672b_24 x :=
  witness _ _
example : tests check_513a1b55672b_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第六十三条（节选）　县级以上人民政府有关部门应当提高科研项目经费使用效益，提升服务社会能力。
县级以上职责
-/
def check_513a1b55672b_63 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "提高科研项目经费使用效益，提升服务社会能力", false⟩
theorem rule_513a1b55672b_63 (xs : List Entry) :
    review check_513a1b55672b_63 xs = .conflict ↔ ∃ x ∈ xs, contrary check_513a1b55672b_63 x :=
  witness _ _
example : tests check_513a1b55672b_63 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第四十四条（节选）　任何单位和个人不得拒绝、阻挠、干涉监督检查人员依法履行监督检查职责。
普遍禁止
-/
def check_48e77c1b2f4f_44 : Rule := ⟨.publicActors, "任何单位和个人", "拒绝、阻挠、干涉监督检查人员依法履行监督检查职责", true⟩
theorem rule_48e77c1b2f4f_44 (xs : List Entry) :
    review check_48e77c1b2f4f_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48e77c1b2f4f_44 x :=
  witness _ _
example : tests check_48e77c1b2f4f_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第十七条（节选）　县级以上人民政府应当将红十字应急救援工作纳入政府应急救援体系，支持红十字会依法开展应急救援和人道救助。
县级以上职责
-/
def check_bdbe34b4f9a2_17 : Rule := ⟨.countyUp, "县级以上人民政府", "将红十字应急救援工作纳入政府应急救援体系，支持红十字会依法开展应急救援和人道救助", false⟩
theorem rule_bdbe34b4f9a2_17 (xs : List Entry) :
    review check_bdbe34b4f9a2_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdbe34b4f9a2_17 x :=
  witness _ _
example : tests check_bdbe34b4f9a2_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第二十八条（节选）　县级以上人民政府应当根据统计工作需要，配备统计辅助调查人员。
县级以上职责
-/
def check_b0296096f321_28 : Rule := ⟨.countyUp, "县级以上人民政府", "根据统计工作需要，配备统计辅助调查人员", false⟩
theorem rule_b0296096f321_28 (xs : List Entry) :
    review check_b0296096f321_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b0296096f321_28 x :=
  witness _ _
example : tests check_b0296096f321_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第二十八条（节选）　县级以上人民政府应当因地制宜，推动既有民用建筑绿色化改造。
县级以上职责
-/
def check_f4c0d6af6ef0_28 : Rule := ⟨.countyUp, "县级以上人民政府", "因地制宜，推动既有民用建筑绿色化改造", false⟩
theorem rule_f4c0d6af6ef0_28 (xs : List Entry) :
    review check_f4c0d6af6ef0_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4c0d6af6ef0_28 x :=
  witness _ _
example : tests check_f4c0d6af6ef0_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第五条（节选）　任何组织和个人不得截留、挪用、借用、调换、私分或者变相私分罚没财物。
普遍禁止
-/
def check_f01f6b2c7517_5 : Rule := ⟨.publicActors, "任何组织和个人", "截留、挪用、借用、调换、私分或者变相私分罚没财物", true⟩
theorem rule_f01f6b2c7517_5 (xs : List Entry) :
    review check_f01f6b2c7517_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f01f6b2c7517_5 x :=
  witness _ _
example : tests check_f01f6b2c7517_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当确定人员具体负责老年人权益保障工作。
乡镇和街道职责
-/
def check_d20e77ef9e0b_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定人员具体负责老年人权益保障工作", false⟩
theorem rule_d20e77ef9e0b_4 (xs : List Entry) :
    review check_d20e77ef9e0b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d20e77ef9e0b_4 x :=
  witness _ _
example : tests check_d20e77ef9e0b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第五条（节选）　居民委员会、村民委员会应当安排专（兼）职人员负责老年人权益保障工作。
村居委员会职责
-/
def check_d20e77ef9e0b_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "安排专（兼）职人员负责老年人权益保障工作", false⟩
theorem rule_d20e77ef9e0b_5 (xs : List Entry) :
    review check_d20e77ef9e0b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d20e77ef9e0b_5 x :=
  witness _ _
example : tests check_d20e77ef9e0b_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第五十六条（节选）　县级以上人民政府文化、体育等有关部门应当指导、开展老年人文化、体育、娱乐活动。
县级以上职责
-/
def check_d20e77ef9e0b_56 : Rule := ⟨.countyUp, "县级以上人民政府文化、体育等有关部门", "指导、开展老年人文化、体育、娱乐活动", false⟩
theorem rule_d20e77ef9e0b_56 (xs : List Entry) :
    review check_d20e77ef9e0b_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d20e77ef9e0b_56 x :=
  witness _ _
example : tests check_d20e77ef9e0b_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第八条（节选）　县级以上人民政府应当采取措施加强耕地质量建设，组织农业农村、自然资源、发展和改革、财政、生态环境、水利、林业和草原、气象等有关部门开展中低产田改造、土壤培肥、标准粮田建设、土地开发整理和复垦、灾毁耕地恢复、退化和污染耕地修复等耕地质量建设工作，防止耕地荒漠化、盐渍化、黑土退化和水土流失。
县级以上职责
-/
def check_aed8d7f8c4bc_8 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施加强耕地质量建设，组织农业农村、自然资源、发展和改革、财政、生态环境、水利、林业和草原、气象等有关部门开展中低产田改造、土壤培肥、标准粮田建设、土地开发整理和复垦、灾毁耕地恢复、退化和污染耕地修复等耕地质量建设工作，防止耕地荒漠化、盐渍化、黑土退化和水土流失", false⟩
theorem rule_aed8d7f8c4bc_8 (xs : List Entry) :
    review check_aed8d7f8c4bc_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aed8d7f8c4bc_8 x :=
  witness _ _
example : tests check_aed8d7f8c4bc_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第二十九条（节选）　县级以上人民政府农业农村主管部门应当综合耕地地力、田间基础设施和耕地环境等因素对耕地质量进行等级认定，认定等级情况作为考核耕地质量提高或者降低的依据。
县级以上职责
-/
def check_aed8d7f8c4bc_29 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "综合耕地地力、田间基础设施和耕地环境等因素对耕地质量进行等级认定，认定等级情况作为考核耕地质量提高或者降低的依据", false⟩
theorem rule_aed8d7f8c4bc_29 (xs : List Entry) :
    review check_aed8d7f8c4bc_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aed8d7f8c4bc_29 x :=
  witness _ _
example : tests check_aed8d7f8c4bc_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第三十条（节选）　县级以上人民政府教育、人力资源和社会保障等部门应当建立校企合作考核制度，将考核结果作为相关评先评优、项目资助等的重要依据。
县级以上职责
-/
def check_0cf2fb8e93ea_30 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源和社会保障等部门", "建立校企合作考核制度，将考核结果作为相关评先评优、项目资助等的重要依据", false⟩
theorem rule_0cf2fb8e93ea_30 (xs : List Entry) :
    review check_0cf2fb8e93ea_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0cf2fb8e93ea_30 x :=
  witness _ _
example : tests check_0cf2fb8e93ea_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处应当加强对城乡居民的艾滋病防治知识宣传教育。
乡镇和街道职责
-/
def check_5bf8b144e547_16 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对城乡居民的艾滋病防治知识宣传教育", false⟩
theorem rule_5bf8b144e547_16 (xs : List Entry) :
    review check_5bf8b144e547_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5bf8b144e547_16 x :=
  witness _ _
example : tests check_5bf8b144e547_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第二十三条（节选）　县级以上人民政府卫生、药品监督管理、市场监督管理、广播电视等部门应当组织推广使用安全套，建立和完善安全套供应网络。
县级以上职责
-/
def check_5bf8b144e547_23 : Rule := ⟨.countyUp, "县级以上人民政府卫生、药品监督管理、市场监督管理、广播电视等部门", "组织推广使用安全套，建立和完善安全套供应网络", false⟩
theorem rule_5bf8b144e547_23 (xs : List Entry) :
    review check_5bf8b144e547_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5bf8b144e547_23 x :=
  witness _ _
example : tests check_5bf8b144e547_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第三十条（节选）　任何单位和个人不得销售、使用未经药品监督管理部门批准的血液制品。
普遍禁止
-/
def check_5bf8b144e547_30 : Rule := ⟨.publicActors, "任何单位和个人", "销售、使用未经药品监督管理部门批准的血液制品", true⟩
theorem rule_5bf8b144e547_30 (xs : List Entry) :
    review check_5bf8b144e547_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5bf8b144e547_30 x :=
  witness _ _
example : tests check_5bf8b144e547_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第四条（节选）　县级以上人民政府应当将草原保护、建设和合理利用纳入国民经济和社会发展计划，将草原工作经费列入本级财政预算。
县级以上职责
-/
def check_85509be71e2d_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将草原保护、建设和合理利用纳入国民经济和社会发展计划，将草原工作经费列入本级财政预算", false⟩
theorem rule_85509be71e2d_4 (xs : List Entry) :
    review check_85509be71e2d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85509be71e2d_4 x :=
  witness _ _
example : tests check_85509be71e2d_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第三十一条（节选）　县级以上人民政府财政部门和审计部门应当加强管理和监督。
县级以上职责
-/
def check_85509be71e2d_31 : Rule := ⟨.countyUp, "县级以上人民政府财政部门和审计部门", "加强管理和监督", false⟩
theorem rule_85509be71e2d_31 (xs : List Entry) :
    review check_85509be71e2d_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85509be71e2d_31 x :=
  witness _ _
example : tests check_85509be71e2d_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第三十八条（节选）　县级以上人民政府工作部门应当自作出行政复议决定之日起三十日内报本级人民政府和上一级行政机关备案。
县级以上职责
-/
def check_f7e7571aa064_38 : Rule := ⟨.countyUp, "县级以上人民政府工作部门", "自作出行政复议决定之日起三十日内报本级人民政府和上一级行政机关备案", false⟩
theorem rule_f7e7571aa064_38 (xs : List Entry) :
    review check_f7e7571aa064_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7e7571aa064_38 x :=
  witness _ _
example : tests check_f7e7571aa064_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第二十一条（节选）　各级人民政府应当加大对林业的投入，积极培育和引进优势树种，加强防护林建设。
各级职责
-/
def check_2aea0b61f66b_21 : Rule := ⟨.localLevels, "各级人民政府", "加大对林业的投入，积极培育和引进优势树种，加强防护林建设", false⟩
theorem rule_2aea0b61f66b_21 (xs : List Entry) :
    review check_2aea0b61f66b_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2aea0b61f66b_21 x :=
  witness _ _
example : tests check_2aea0b61f66b_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第二十五条（节选）　任何组织或者个人不得在边境前沿地带通过声音、光照、展示标示物、投掷或者传递物品、放置漂流物或者空飘物等方式从事危害国家安全或者影响我国与邻国友好关系的活动。
普遍禁止
-/
def check_002ece5ef011_25 : Rule := ⟨.publicActors, "任何组织或者个人", "在边境前沿地带通过声音、光照、展示标示物、投掷或者传递物品、放置漂流物或者空飘物等方式从事危害国家安全或者影响我国与邻国友好关系的活动", true⟩
theorem rule_002ece5ef011_25 (xs : List Entry) :
    review check_002ece5ef011_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_002ece5ef011_25 x :=
  witness _ _
example : tests check_002ece5ef011_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第六十七条（节选）　各级人民政府应当采取有效措施，推广节水型生活用水器具，提高生活用水效率，更新供水管网，降低公共供水管网漏损率。
各级职责
-/
def check_219ff7648ca9_67 : Rule := ⟨.localLevels, "各级人民政府", "采取有效措施，推广节水型生活用水器具，提高生活用水效率，更新供水管网，降低公共供水管网漏损率", false⟩
theorem rule_219ff7648ca9_67 (xs : List Entry) :
    review check_219ff7648ca9_67 xs = .conflict ↔ ∃ x ∈ xs, contrary check_219ff7648ca9_67 x :=
  witness _ _
example : tests check_219ff7648ca9_67 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第二十三条（节选）　县级以上人民政府应当根据通信基础设施专项规划，制定、公布公共资源免费开放目录，每年定期更新。
县级以上职责
-/
def check_f9868d94c22d_23 : Rule := ⟨.countyUp, "县级以上人民政府", "根据通信基础设施专项规划，制定、公布公共资源免费开放目录，每年定期更新", false⟩
theorem rule_f9868d94c22d_23 (xs : List Entry) :
    review check_f9868d94c22d_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9868d94c22d_23 x :=
  witness _ _
example : tests check_f9868d94c22d_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第七条（节选）　县级以上人民政府地震、应急管理部门和相关部门应当指导、协助、督促有关单位开展防震减灾基本知识宣传、防灾技能训练和应急救援演练等工作。
县级以上职责
-/
def check_2d817a16367d_7 : Rule := ⟨.countyUp, "县级以上人民政府地震、应急管理部门和相关部门", "指导、协助、督促有关单位开展防震减灾基本知识宣传、防灾技能训练和应急救援演练等工作", false⟩
theorem rule_2d817a16367d_7 (xs : List Entry) :
    review check_2d817a16367d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d817a16367d_7 x :=
  witness _ _
example : tests check_2d817a16367d_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第九条（节选）　各级人民政府应当鼓励、引导人民团体及其他社会组织和个人开展宏观观测、灾情速报和防震减灾知识宣传等群测群防活动。
各级职责
-/
def check_2d817a16367d_9 : Rule := ⟨.localLevels, "各级人民政府", "鼓励、引导人民团体及其他社会组织和个人开展宏观观测、灾情速报和防震减灾知识宣传等群测群防活动", false⟩
theorem rule_2d817a16367d_9 (xs : List Entry) :
    review check_2d817a16367d_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d817a16367d_9 x :=
  witness _ _
example : tests check_2d817a16367d_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第二十三条（节选）　任何单位和个人不得向社会散布地震、火山喷发预报意见及其评审结果。
普遍禁止
-/
def check_2d817a16367d_23 : Rule := ⟨.publicActors, "任何单位和个人", "向社会散布地震、火山喷发预报意见及其评审结果", true⟩
theorem rule_2d817a16367d_23 (xs : List Entry) :
    review check_2d817a16367d_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d817a16367d_23 x :=
  witness _ _
example : tests check_2d817a16367d_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第三十七条（节选）　县级以上人民政府应当为地震灾害应急救援队伍配备防护装备和救援器材，提供经费，支持应急救援队伍开展培训和演练，提高应急救援能力。
县级以上职责
-/
def check_2d817a16367d_37 : Rule := ⟨.countyUp, "县级以上人民政府", "为地震灾害应急救援队伍配备防护装备和救援器材，提供经费，支持应急救援队伍开展培训和演练，提高应急救援能力", false⟩
theorem rule_2d817a16367d_37 (xs : List Entry) :
    review check_2d817a16367d_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d817a16367d_37 x :=
  witness _ _
example : tests check_2d817a16367d_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第四十三条（节选）　县级以上人民政府有关部门应当按照职责分工，协调配合，采取有效措施，保障地震应急救援队伍、医疗救治队伍以及其他救援力量快速、有效地开展应急救援行动。
县级以上职责
-/
def check_2d817a16367d_43 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照职责分工，协调配合，采取有效措施，保障地震应急救援队伍、医疗救治队伍以及其他救援力量快速、有效地开展应急救援行动", false⟩
theorem rule_2d817a16367d_43 (xs : List Entry) :
    review check_2d817a16367d_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d817a16367d_43 x :=
  witness _ _
example : tests check_2d817a16367d_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第四十七条（节选）　各级人民政府及有关部门应当做好受灾群众的就业工作，鼓励企业、事业单位优先吸纳符合条件的受灾群众就业。
各级职责
-/
def check_2d817a16367d_47 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "做好受灾群众的就业工作，鼓励企业、事业单位优先吸纳符合条件的受灾群众就业", false⟩
theorem rule_2d817a16367d_47 (xs : List Entry) :
    review check_2d817a16367d_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d817a16367d_47 x :=
  witness _ _
example : tests check_2d817a16367d_47 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第五十一条（节选）　县级以上人民政府财政、民政等有关部门和审计机关应当按照各自职责，依法加强对地震、火山灾害应急救援、灾后过渡性安置和恢复重建的资金、物资以及社会捐赠款物的筹集、使用情况的管理和监督。
县级以上职责
-/
def check_2d817a16367d_51 : Rule := ⟨.countyUp, "县级以上人民政府财政、民政等有关部门和审计机关", "按照各自职责，依法加强对地震、火山灾害应急救援、灾后过渡性安置和恢复重建的资金、物资以及社会捐赠款物的筹集、使用情况的管理和监督", false⟩
theorem rule_2d817a16367d_51 (xs : List Entry) :
    review check_2d817a16367d_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d817a16367d_51 x :=
  witness _ _
example : tests check_2d817a16367d_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第二十三条（节选）　县级以上人民政府必须在国家和省下达的债务限额以内举债，及时向本级人民代表大会及其常务委员会报告举债的规模、结构、用途、成本以及债务风险等情况。
县级以上职责
-/
def check_18f635aab24a_23 : Rule := ⟨.countyUp, "县级以上人民政府", "在国家和省下达的债务限额以内举债，及时向本级人民代表大会及其常务委员会报告举债的规模、结构、用途、成本以及债务风险等情况", false⟩
theorem rule_18f635aab24a_23 (xs : List Entry) :
    review check_18f635aab24a_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18f635aab24a_23 x :=
  witness _ _
example : tests check_18f635aab24a_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第五十四条（节选）　县级以上人民政府应当在决议规定的期限内，向本级人民代表大会常务委员会报告执行决议的情况。
县级以上职责
-/
def check_18f635aab24a_54 : Rule := ⟨.countyUp, "县级以上人民政府", "在决议规定的期限内，向本级人民代表大会常务委员会报告执行决议的情况", false⟩
theorem rule_18f635aab24a_54 (xs : List Entry) :
    review check_18f635aab24a_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18f635aab24a_54 x :=
  witness _ _
example : tests check_18f635aab24a_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第五条（节选）　村（居）民委员会应当协助有关部门和乡（镇）人民政府、街道办事处做好食品小作坊、小餐饮店、小食杂店和食品摊贩的监督管理工作。
村居委员会职责
-/
def check_3ca79ad0afe8_5 : Rule := ⟨.committees, "村（居）民委员会", "协助有关部门和乡（镇）人民政府、街道办事处做好食品小作坊、小餐饮店、小食杂店和食品摊贩的监督管理工作", false⟩
theorem rule_3ca79ad0afe8_5 (xs : List Entry) :
    review check_3ca79ad0afe8_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ca79ad0afe8_5 x :=
  witness _ _
example : tests check_3ca79ad0afe8_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第四条（节选）　县级以上人民政府应当建立有关部门组成的黑土地保护协调机制，加强协调指导，明确工作责任，推动黑土地保护工作落实。
县级以上职责
-/
def check_39b7b0810824_4 : Rule := ⟨.countyUp, "县级以上人民政府", "建立有关部门组成的黑土地保护协调机制，加强协调指导，明确工作责任，推动黑土地保护工作落实", false⟩
theorem rule_39b7b0810824_4 (xs : List Entry) :
    review check_39b7b0810824_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39b7b0810824_4 x :=
  witness _ _
example : tests check_39b7b0810824_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第十条（节选）　县级以上人民政府应当在黑土地保护日组织开展黑土地保护主题活动。
县级以上职责
-/
def check_39b7b0810824_10 : Rule := ⟨.countyUp, "县级以上人民政府", "在黑土地保护日组织开展黑土地保护主题活动", false⟩
theorem rule_39b7b0810824_10 (xs : List Entry) :
    review check_39b7b0810824_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39b7b0810824_10 x :=
  witness _ _
example : tests check_39b7b0810824_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第四十条（节选）　县级以上人民政府林业和草原、畜牧主管部门应当合理利用草原，严格落实草畜平衡制度，实行动态管理，采取多样化饲养方式，防止草原超载过牧。
县级以上职责
-/
def check_39b7b0810824_40 : Rule := ⟨.countyUp, "县级以上人民政府林业和草原、畜牧主管部门", "合理利用草原，严格落实草畜平衡制度，实行动态管理，采取多样化饲养方式，防止草原超载过牧", false⟩
theorem rule_39b7b0810824_40 (xs : List Entry) :
    review check_39b7b0810824_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39b7b0810824_40 x :=
  witness _ _
example : tests check_39b7b0810824_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第十五条（节选）　任何单位和个人不得擅自移动、毁损、破坏区界标志和保护设施。
普遍禁止
-/
def check_9c86af92abd7_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、毁损、破坏区界标志和保护设施", true⟩
theorem rule_9c86af92abd7_15 (xs : List Entry) :
    review check_9c86af92abd7_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c86af92abd7_15 x :=
  witness _ _
example : tests check_9c86af92abd7_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
