import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第三十二条（节选）　教育行政部门应当及时办理接管手续。
及时办理
-/
def check_664e89766914_32 : Rule := ⟨.time, "教育行政部门", "及时", "办理接管手续"⟩
theorem rule_664e89766914_32 (e : Evidence) :
    review check_664e89766914_32 e = .complete ↔ fulfilled check_664e89766914_32 e :=
  complete_iff check_664e89766914_32 e
example : tests check_664e89766914_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第三十三条（节选）　配建中小学校、幼儿园的建设、勘察、设计、监理、施工等单位，应当按照有关法律法规规定承担质量安全保证责任。
依指定依据办理
-/
def check_664e89766914_33 : Rule := ⟨.basis, "配建中小学校、幼儿园的建设、勘察、设计、监理、施工等单位，", "按照有关法律法规规定", "承担质量安全保证责任"⟩
theorem rule_664e89766914_33 (e : Evidence) :
    review check_664e89766914_33 e = .complete ↔ fulfilled check_664e89766914_33 e :=
  complete_iff check_664e89766914_33 e
example : tests check_664e89766914_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
原文节选
第十七条（节选）　城乡地下空间开发利用的建设项目，建设单位应当按照结合民用建筑修建防空地下室项目的有关规定办理相关手续。
依指定依据办理
-/
def check_3e9bd1489c3a_17 : Rule := ⟨.basis, "城乡地下空间开发利用的建设项目，建设单位", "按照结合民用建筑修建防空地下室项目的有关规定", "办理相关手续"⟩
theorem rule_3e9bd1489c3a_17 (e : Evidence) :
    review check_3e9bd1489c3a_17 e = .complete ↔ fulfilled check_3e9bd1489c3a_17 e :=
  complete_iff check_3e9bd1489c3a_17 e
example : tests check_3e9bd1489c3a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第六条（节选）　住房公积金应当按照国家规定管理和使用，
依指定依据办理
-/
def check_9910a0d76cfa_6 : Rule := ⟨.basis, "住房公积金", "按照国家规定", "管理和使用"⟩
theorem rule_9910a0d76cfa_6 (e : Evidence) :
    review check_9910a0d76cfa_6 e = .complete ↔ fulfilled check_9910a0d76cfa_6 e :=
  complete_iff check_9910a0d76cfa_6 e
example : tests check_9910a0d76cfa_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第三十一条（节选）　市住房公积金管理中心应当每年定期向市财政、审计部门和太原住房公积金管理委员会报送财务报告。
逐年办理
-/
def check_9910a0d76cfa_31 : Rule := ⟨.period, "市住房公积金管理中心", "每年", "定期向市财政、审计部门和太原住房公积金管理委员会报送财务报告"⟩
theorem rule_9910a0d76cfa_31 (e : Evidence) :
    review check_9910a0d76cfa_31 e = .complete ↔ fulfilled check_9910a0d76cfa_31 e :=
  complete_iff check_9910a0d76cfa_31 e
example : tests check_9910a0d76cfa_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第二十七条（节选）　市、县（市、区）人民政府教育、体育行政部门应当定期对学校体育教师开展培训，
周期办理
-/
def check_c7284fbcbe79_27 : Rule := ⟨.period, "市、县（市、区）人民政府教育、体育行政部门", "定期", "对学校体育教师开展培训"⟩
theorem rule_c7284fbcbe79_27 (e : Evidence) :
    review check_c7284fbcbe79_27 e = .complete ↔ fulfilled check_c7284fbcbe79_27 e :=
  complete_iff check_c7284fbcbe79_27 e
example : tests check_c7284fbcbe79_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第三十条（节选）　市人民政府教育、体育等有关部门应当定期举办体育传统特色学校师资培训。
周期办理
-/
def check_c7284fbcbe79_30 : Rule := ⟨.period, "市人民政府教育、体育等有关部门", "定期", "举办体育传统特色学校师资培训"⟩
theorem rule_c7284fbcbe79_30 (e : Evidence) :
    review check_c7284fbcbe79_30 e = .complete ↔ fulfilled check_c7284fbcbe79_30 e :=
  complete_iff check_c7284fbcbe79_30 e
example : tests check_c7284fbcbe79_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第三十三条（节选）　市、县（市、区）人民政府教育、体育行政部门应当每年至少组织一次学生体育运动会。
逐年办理
-/
def check_c7284fbcbe79_33 : Rule := ⟨.period, "市、县（市、区）人民政府教育、体育行政部门", "每年", "至少组织一次学生体育运动会"⟩
theorem rule_c7284fbcbe79_33 (e : Evidence) :
    review check_c7284fbcbe79_33 e = .complete ↔ fulfilled check_c7284fbcbe79_33 e :=
  complete_iff check_c7284fbcbe79_33 e
example : tests check_c7284fbcbe79_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第二十八条（节选）　对养老机构的供电、供水、供热、燃气、排污等配套工程，经营性企业应当按照有关规定给予优惠。
依指定依据办理
-/
def check_b05487710c02_28 : Rule := ⟨.basis, "对养老机构的供电、供水、供热、燃气、排污等配套工程，经营性企业", "按照有关规定", "给予优惠"⟩
theorem rule_b05487710c02_28 (e : Evidence) :
    review check_b05487710c02_28 e = .complete ↔ fulfilled check_b05487710c02_28 e :=
  complete_iff check_b05487710c02_28 e
example : tests check_b05487710c02_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第五十七条（节选）　民政部门应当定期开展养老服务行业统计工作，
周期办理
-/
def check_b05487710c02_57 : Rule := ⟨.period, "民政部门", "定期", "开展养老服务行业统计工作"⟩
theorem rule_b05487710c02_57 (e : Evidence) :
    review check_b05487710c02_57 e = .complete ↔ fulfilled check_b05487710c02_57 e :=
  complete_iff check_b05487710c02_57 e
example : tests check_b05487710c02_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第九条（节选）　被调查单位应当如实提供农业资源数据以及有关资料；
如实提供
-/
def check_6b77e4da44fc_9 : Rule := ⟨.truthful, "被调查单位", "如实", "提供农业资源数据以及有关资料"⟩
theorem rule_6b77e4da44fc_9 (e : Evidence) :
    review check_6b77e4da44fc_9 e = .complete ↔ fulfilled check_6b77e4da44fc_9 e :=
  complete_iff check_6b77e4da44fc_9 e
example : tests check_6b77e4da44fc_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第十七条（节选）　市、县（市、区）人民政府应当每年对农业资源进行质量评价。
逐年办理
-/
def check_6b77e4da44fc_17 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "对农业资源进行质量评价"⟩
theorem rule_6b77e4da44fc_17 (e : Evidence) :
    review check_6b77e4da44fc_17 e = .complete ↔ fulfilled check_6b77e4da44fc_17 e :=
  complete_iff check_6b77e4da44fc_17 e
example : tests check_6b77e4da44fc_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第十八条（节选）　市、县（市、区）人民政府应当每年对农业资源进行动态监测。
逐年办理
-/
def check_6b77e4da44fc_18 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "对农业资源进行动态监测"⟩
theorem rule_6b77e4da44fc_18 (e : Evidence) :
    review check_6b77e4da44fc_18 e = .complete ↔ fulfilled check_6b77e4da44fc_18 e :=
  complete_iff check_6b77e4da44fc_18 e
example : tests check_6b77e4da44fc_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当定期组织农业行政主管部门、专业管理部门对本行政区域内农业资源综合规划实施情况进行检查。
周期办理
-/
def check_6b77e4da44fc_21 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "组织农业行政主管部门、专业管理部门对本行政区域内农业资源综合规划实施情况进行检查"⟩
theorem rule_6b77e4da44fc_21 (e : Evidence) :
    review check_6b77e4da44fc_21 e = .complete ↔ fulfilled check_6b77e4da44fc_21 e :=
  complete_iff check_6b77e4da44fc_21 e
example : tests check_6b77e4da44fc_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第二十六条（节选）　县（市、区）农业主管部门应当定期向市农业主管部门报送本辖区内农民专业合作社的发展运行情况、统计数据等相关材料。
周期办理
-/
def check_e843eefbe43f_26 : Rule := ⟨.period, "县（市、区）农业主管部门", "定期", "向市农业主管部门报送本辖区内农民专业合作社的发展运行情况、统计数据等相关材料"⟩
theorem rule_e843eefbe43f_26 (e : Evidence) :
    review check_e843eefbe43f_26 e = .complete ↔ fulfilled check_e843eefbe43f_26 e :=
  complete_iff check_e843eefbe43f_26 e
example : tests check_e843eefbe43f_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第九条（节选）　市、县（市、区）人民政府对在医疗急救服务工作中做出显著成绩的单位和个人，应当按照相关规定予以表彰和奖励。
依指定依据办理
-/
def check_02613bc8e383_9 : Rule := ⟨.basis, "市、县（市、区）人民政府对在医疗急救服务工作中做出显著成绩的单位和个人，", "按照相关规定", "予以表彰和奖励"⟩
theorem rule_02613bc8e383_9 (e : Evidence) :
    review check_02613bc8e383_9 e = .complete ↔ fulfilled check_02613bc8e383_9 e :=
  complete_iff check_02613bc8e383_9 e
example : tests check_02613bc8e383_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第十七条（节选）　设置应急救援队伍的单位应当每年定期组织有关人员参加基本医疗急救知识和技能培训，
逐年办理
-/
def check_02613bc8e383_17 : Rule := ⟨.period, "设置应急救援队伍的单位", "每年", "定期组织有关人员参加基本医疗急救知识和技能培训"⟩
theorem rule_02613bc8e383_17 (e : Evidence) :
    review check_02613bc8e383_17 e = .complete ↔ fulfilled check_02613bc8e383_17 e :=
  complete_iff check_02613bc8e383_17 e
example : tests check_02613bc8e383_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第二十三条（节选）　消防救援等单位应当及时赶赴现场予以协助。
及时办理
-/
def check_02613bc8e383_23 : Rule := ⟨.time, "消防救援等单位", "及时", "赶赴现场予以协助"⟩
theorem rule_02613bc8e383_23 (e : Evidence) :
    review check_02613bc8e383_23 e = .complete ↔ fulfilled check_02613bc8e383_23 e :=
  complete_iff check_02613bc8e383_23 e
example : tests check_02613bc8e383_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第三十一条（节选）　市、县（市、区）人民政府教育部门应当会同文物主管部门制定相应的政策措施，
会同办理
-/
def check_d61fdf7a08d0_31 : Rule := ⟨.joint, "市、县（市、区）人民政府教育部门", "会同文物主管部门", "制定相应的政策措施"⟩
theorem rule_d61fdf7a08d0_31 (e : Evidence) :
    review check_d61fdf7a08d0_31 e = .complete ↔ fulfilled check_d61fdf7a08d0_31 e :=
  complete_iff check_d61fdf7a08d0_31 e
example : tests check_d61fdf7a08d0_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第十七条（节选）　保护对象因不可抗力损毁、灭失或者保护等级、类型发生变化的，市住房和城乡建设主管部门应当会同市文物主管部门提出保护名录调整方案，
会同办理
-/
def check_0484d56bea63_17 : Rule := ⟨.joint, "保护对象因不可抗力损毁、灭失或者保护等级、类型发生变化的，市住房和城乡建设主管部门", "会同市文物主管部门", "提出保护名录调整方案"⟩
theorem rule_0484d56bea63_17 (e : Evidence) :
    review check_0484d56bea63_17 e = .complete ↔ fulfilled check_0484d56bea63_17 e :=
  complete_iff check_0484d56bea63_17 e
example : tests check_0484d56bea63_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第三十四条（节选）　城乡建设中发现有保护价值的建筑物、构筑物的，施工单位应当立即停止拆除或者施工，
立即办理
-/
def check_0484d56bea63_34 : Rule := ⟨.time, "城乡建设中发现有保护价值的建筑物、构筑物的，施工单位", "立即", "停止拆除或者施工"⟩
theorem rule_0484d56bea63_34 (e : Evidence) :
    review check_0484d56bea63_34 e = .complete ↔ fulfilled check_0484d56bea63_34 e :=
  complete_iff check_0484d56bea63_34 e
example : tests check_0484d56bea63_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第三十九条（节选）　市住房和城乡建设主管部门应当会同市人力资源和社会保障、农业农村、文物等主管部门组织开展传统工匠专业培训和职业技能认定，
会同办理
-/
def check_0484d56bea63_39 : Rule := ⟨.joint, "市住房和城乡建设主管部门", "会同市人力资源和社会保障、农业农村、文物等主管部门", "组织开展传统工匠专业培训和职业技能认定"⟩
theorem rule_0484d56bea63_39 (e : Evidence) :
    review check_0484d56bea63_39 e = .complete ↔ fulfilled check_0484d56bea63_39 e :=
  complete_iff check_0484d56bea63_39 e
example : tests check_0484d56bea63_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第十条（节选）　市、县（市、区）人民政府生态环境、城乡管理、水务、卫生健康等部门，应当定期公布饮用水水源、水质等信息。
周期办理
-/
def check_ab59f7882512_10 : Rule := ⟨.period, "市、县（市、区）人民政府生态环境、城乡管理、水务、卫生健康等部门，", "定期", "公布饮用水水源、水质等信息"⟩
theorem rule_ab59f7882512_10 (e : Evidence) :
    review check_ab59f7882512_10 e = .complete ↔ fulfilled check_ab59f7882512_10 e :=
  complete_iff check_ab59f7882512_10 e
example : tests check_ab59f7882512_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第二十二条（节选）　城市公共供水企业和自建设施对外供水的企业，应当定期对供水管网进行测压、检漏、调整，
周期办理
-/
def check_ab59f7882512_22 : Rule := ⟨.period, "城市公共供水企业和自建设施对外供水的企业，", "定期", "对供水管网进行测压、检漏、调整"⟩
theorem rule_ab59f7882512_22 (e : Evidence) :
    review check_ab59f7882512_22 e = .complete ↔ fulfilled check_ab59f7882512_22 e :=
  complete_iff check_ab59f7882512_22 e
example : tests check_ab59f7882512_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第二十三条（节选）　因设备故障等原因不能正常供热的，应当及时组织抢修并通知热用户，
及时办理
-/
def check_0d7fe684ef23_23 : Rule := ⟨.time, "因设备故障等原因不能正常供热的，", "及时", "组织抢修并通知热用户"⟩
theorem rule_0d7fe684ef23_23 (e : Evidence) :
    review check_0d7fe684ef23_23 e = .complete ↔ fulfilled check_0d7fe684ef23_23 e :=
  complete_iff check_0d7fe684ef23_23 e
example : tests check_0d7fe684ef23_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第十二条（节选）　地下管线工程涉及公路、铁路、轨道交通、河道、消防、人防、绿地、文物以及水源保护地、生态保护区等方面的，建设单位应当书面征求相关单位的意见，
书面方式
-/
def check_95e8e9156565_12 : Rule := ⟨.written, "地下管线工程涉及公路、铁路、轨道交通、河道、消防、人防、绿地、文物以及水源保护地、生态保护区等方面的，建设单位", "书面", "征求相关单位的意见"⟩
theorem rule_95e8e9156565_12 (e : Evidence) :
    review check_95e8e9156565_12 e = .complete ↔ fulfilled check_95e8e9156565_12 e :=
  complete_iff check_95e8e9156565_12 e
example : tests check_95e8e9156565_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第五十三条（节选）　地下管网工程竣工验收备案后，建设单位应当按照有关规定向市城乡建设档案管理机构移交工程竣工档案（含竣工测量成果）和包含测量数据的电子档案，
依指定依据办理
-/
def check_95e8e9156565_53 : Rule := ⟨.basis, "地下管网工程竣工验收备案后，建设单位", "按照有关规定", "向市城乡建设档案管理机构移交工程竣工档案（含竣工测量成果）和包含测量数据的电子档案"⟩
theorem rule_95e8e9156565_53 (e : Evidence) :
    review check_95e8e9156565_53 e = .complete ↔ fulfilled check_95e8e9156565_53 e :=
  complete_iff check_95e8e9156565_53 e
example : tests check_95e8e9156565_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第五十四条（节选）　地下管线产权单位或者管理单位应当及时将测量的数据资料向市城乡建设档案管理机构报送。
及时办理
-/
def check_95e8e9156565_54 : Rule := ⟨.time, "地下管线产权单位或者管理单位", "及时", "将测量的数据资料向市城乡建设档案管理机构报送"⟩
theorem rule_95e8e9156565_54 (e : Evidence) :
    review check_95e8e9156565_54 e = .complete ↔ fulfilled check_95e8e9156565_54 e :=
  complete_iff check_95e8e9156565_54 e
example : tests check_95e8e9156565_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第九条（节选）　房地产转让的，转让人应当如实告知受让人所转让房地产的权属、抵押、租赁等情况。
如实提供
-/
def check_e25811167d23_9 : Rule := ⟨.truthful, "房地产转让的，转让人", "如实", "告知受让人所转让房地产的权属、抵押、租赁等情况"⟩
theorem rule_e25811167d23_9 (e : Evidence) :
    review check_e25811167d23_9 e = .complete ↔ fulfilled check_e25811167d23_9 e :=
  complete_iff check_e25811167d23_9 e
example : tests check_e25811167d23_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第十一条（节选）　境外申请人委托代理人申请房地产交易的，其授权委托书应当按照国家有关规定办理公证或者认证。
依指定依据办理
-/
def check_e25811167d23_11 : Rule := ⟨.basis, "境外申请人委托代理人申请房地产交易的，其授权委托书", "按照国家有关规定", "办理公证或者认证"⟩
theorem rule_e25811167d23_11 (e : Evidence) :
    review check_e25811167d23_11 e = .complete ↔ fulfilled check_e25811167d23_11 e :=
  complete_iff check_e25811167d23_11 e
example : tests check_e25811167d23_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第三十条（节选）　房地产交易当事人，应当如实申报成交价格，
如实提供
-/
def check_e25811167d23_30 : Rule := ⟨.truthful, "房地产交易当事人，", "如实", "申报成交价格"⟩
theorem rule_e25811167d23_30 (e : Evidence) :
    review check_e25811167d23_30 e = .complete ↔ fulfilled check_e25811167d23_30 e :=
  complete_iff check_e25811167d23_30 e
example : tests check_e25811167d23_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第二十二条（节选）　经检测评估判定为危桥的，城市桥梁管理机构和管理单位应当立即采取措施，
立即办理
-/
def check_51625aff058f_22 : Rule := ⟨.time, "经检测评估判定为危桥的，城市桥梁管理机构和管理单位", "立即", "采取措施"⟩
theorem rule_51625aff058f_22 (e : Evidence) :
    review check_51625aff058f_22 e = .complete ↔ fulfilled check_51625aff058f_22 e :=
  complete_iff check_51625aff058f_22 e
example : tests check_51625aff058f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第二十八条（节选）　市、县（市）人民政府城市绿化主管部门应当会同规划和自然资源部门划定城市绿线，
会同办理
-/
def check_c2ddfae5d921_28 : Rule := ⟨.joint, "市、县（市）人民政府城市绿化主管部门", "会同规划和自然资源部门", "划定城市绿线"⟩
theorem rule_c2ddfae5d921_28 (e : Evidence) :
    review check_c2ddfae5d921_28 e = .complete ↔ fulfilled check_c2ddfae5d921_28 e :=
  complete_iff check_c2ddfae5d921_28 e
example : tests check_c2ddfae5d921_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第三十条（节选）　市、县（市）人民政府城市绿化主管部门应当会同规划和自然资源部门确定永久保护绿地，
会同办理
-/
def check_c2ddfae5d921_30 : Rule := ⟨.joint, "市、县（市）人民政府城市绿化主管部门", "会同规划和自然资源部门", "确定永久保护绿地"⟩
theorem rule_c2ddfae5d921_30 (e : Evidence) :
    review check_c2ddfae5d921_30 e = .complete ↔ fulfilled check_c2ddfae5d921_30 e :=
  complete_iff check_c2ddfae5d921_30 e
example : tests check_c2ddfae5d921_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第十一条（节选）　城市节约用水主管部门应当会同有关部门组织制定城市节约用水规划，
会同办理
-/
def check_eb9b05a7743c_11 : Rule := ⟨.joint, "城市节约用水主管部门", "会同有关部门", "组织制定城市节约用水规划"⟩
theorem rule_eb9b05a7743c_11 (e : Evidence) :
    review check_eb9b05a7743c_11 e = .complete ↔ fulfilled check_eb9b05a7743c_11 e :=
  complete_iff check_eb9b05a7743c_11 e
example : tests check_eb9b05a7743c_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第十二条（节选）　市城市道路主管部门对损坏的城市道路应当及时组织养护、维修。
及时办理
-/
def check_4875b17260ec_12 : Rule := ⟨.time, "市城市道路主管部门对损坏的城市道路", "及时", "组织养护、维修"⟩
theorem rule_4875b17260ec_12 (e : Evidence) :
    review check_4875b17260ec_12 e = .complete ↔ fulfilled check_4875b17260ec_12 e :=
  complete_iff check_4875b17260ec_12 e
example : tests check_4875b17260ec_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第二十三条（节选）　经批准临时占用城市道路期满，占用单位和个人应当及时清理占用场地，
及时办理
-/
def check_4875b17260ec_23 : Rule := ⟨.time, "经批准临时占用城市道路期满，占用单位和个人", "及时", "清理占用场地"⟩
theorem rule_4875b17260ec_23 (e : Evidence) :
    review check_4875b17260ec_23 e = .complete ↔ fulfilled check_4875b17260ec_23 e :=
  complete_iff check_4875b17260ec_23 e
example : tests check_4875b17260ec_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第十三条（节选）　举报线索经查证属实的，市、县（市、区）人民政府生态环境主管部门和其他负有监督管理职责的部门应当按照有关规定对举报人给予奖励。
依指定依据办理
-/
def check_a835eea91058_13 : Rule := ⟨.basis, "举报线索经查证属实的，市、县（市、区）人民政府生态环境主管部门和其他负有监督管理职责的部门", "按照有关规定", "对举报人给予奖励"⟩
theorem rule_a835eea91058_13 (e : Evidence) :
    review check_a835eea91058_13 e = .complete ↔ fulfilled check_a835eea91058_13 e :=
  complete_iff check_a835eea91058_13 e
example : tests check_a835eea91058_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第十六条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者发现污染物排放自动监测设备传输数据异常，应当及时报告生态环境主管部门，
及时办理
-/
def check_a835eea91058_16 : Rule := ⟨.time, "实行排污许可重点管理的企业事业单位和其他生产经营者发现污染物排放自动监测设备传输数据异常，", "及时", "报告生态环境主管部门"⟩
theorem rule_a835eea91058_16 (e : Evidence) :
    review check_a835eea91058_16 e = .complete ↔ fulfilled check_a835eea91058_16 e :=
  complete_iff check_a835eea91058_16 e
example : tests check_a835eea91058_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第十一条（节选）　对诬陷和报复见义勇为人员及其亲属的违法犯罪分子,应当及时查证,依法惩处。
及时办理
-/
def check_86a89776543f_11 : Rule := ⟨.time, "对诬陷和报复见义勇为人员及其亲属的违法犯罪分子,", "及时", "查证,依法惩处"⟩
theorem rule_86a89776543f_11 (e : Evidence) :
    review check_86a89776543f_11 e = .complete ↔ fulfilled check_86a89776543f_11 e :=
  complete_iff check_86a89776543f_11 e
example : tests check_86a89776543f_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第二十五条（节选）　学校应当定期对校内的场地、建筑物、构筑物和其他设施及其搁置物、悬挂物进行安全检查，
周期办理
-/
def check_be0e44880a10_25 : Rule := ⟨.period, "学校", "定期", "对校内的场地、建筑物、构筑物和其他设施及其搁置物、悬挂物进行安全检查"⟩
theorem rule_be0e44880a10_25 (e : Evidence) :
    review check_be0e44880a10_25 e = .complete ↔ fulfilled check_be0e44880a10_25 e :=
  complete_iff check_be0e44880a10_25 e
example : tests check_be0e44880a10_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第四十二条（节选）　招录教职员工应当按照有关规定对拟录用人员进行思想品质、心理健康状况评估和身份核查，
依指定依据办理
-/
def check_be0e44880a10_42 : Rule := ⟨.basis, "招录教职员工", "按照有关规定", "对拟录用人员进行思想品质、心理健康状况评估和身份核查"⟩
theorem rule_be0e44880a10_42 (e : Evidence) :
    review check_be0e44880a10_42 e = .complete ↔ fulfilled check_be0e44880a10_42 e :=
  complete_iff check_be0e44880a10_42 e
example : tests check_be0e44880a10_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第四十七条（节选）　发生安全事故后，学校应当立即采取救护措施，
立即办理
-/
def check_be0e44880a10_47 : Rule := ⟨.time, "发生安全事故后，学校", "立即", "采取救护措施"⟩
theorem rule_be0e44880a10_47 (e : Evidence) :
    review check_be0e44880a10_47 e = .complete ↔ fulfilled check_be0e44880a10_47 e :=
  complete_iff check_be0e44880a10_47 e
example : tests check_be0e44880a10_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第五十条（节选）　发生学校安全事故，出现影响或者可能影响社会稳定、扰乱社会秩序的虚假信息或者不完整信息情形的，市、县（市、区）人民政府及其有关部门和学校应当及时采取措施予以澄清并依法处置。
及时办理
-/
def check_be0e44880a10_50 : Rule := ⟨.time, "发生学校安全事故，出现影响或者可能影响社会稳定、扰乱社会秩序的虚假信息或者不完整信息情形的，市、县（市、区）人民政府及其有关部门和学校", "及时", "采取措施予以澄清并依法处置"⟩
theorem rule_be0e44880a10_50 (e : Evidence) :
    review check_be0e44880a10_50 e = .complete ↔ fulfilled check_be0e44880a10_50 e :=
  complete_iff check_be0e44880a10_50 e
example : tests check_be0e44880a10_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第十九条（节选）　工程竣工后，应当及时清理场地，
及时办理
-/
def check_bf479d4cf2c6_19 : Rule := ⟨.time, "工程竣工后，", "及时", "清理场地"⟩
theorem rule_bf479d4cf2c6_19 (e : Evidence) :
    review check_bf479d4cf2c6_19 e = .complete ↔ fulfilled check_bf479d4cf2c6_19 e :=
  complete_iff check_bf479d4cf2c6_19 e
example : tests check_bf479d4cf2c6_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第四十四条（节选）　新建、改建、扩建的工程，建设单位应当按照有关规定办理建筑垃圾申报登记手续。
依指定依据办理
-/
def check_978e1ca95937_44 : Rule := ⟨.basis, "新建、改建、扩建的工程，建设单位", "按照有关规定", "办理建筑垃圾申报登记手续"⟩
theorem rule_978e1ca95937_44 (e : Evidence) :
    review check_978e1ca95937_44 e = .complete ↔ fulfilled check_978e1ca95937_44 e :=
  complete_iff check_978e1ca95937_44 e
example : tests check_978e1ca95937_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第十九条（节选）　优抚对象所享受的抚恤、补助、优待金，应当按时足额发放，
按时办理
-/
def check_7eeae4dcf4f9_19 : Rule := ⟨.time, "优抚对象所享受的抚恤、补助、优待金，", "按时", "足额发放"⟩
theorem rule_7eeae4dcf4f9_19 (e : Evidence) :
    review check_7eeae4dcf4f9_19 e = .complete ↔ fulfilled check_7eeae4dcf4f9_19 e :=
  complete_iff check_7eeae4dcf4f9_19 e
example : tests check_7eeae4dcf4f9_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第八条（节选）　市、县（市、区）文物主管部门应当定期对文物博物专业人员进行业务知识培训，
周期办理
-/
def check_b305528cc6c1_8 : Rule := ⟨.period, "市、县（市、区）文物主管部门", "定期", "对文物博物专业人员进行业务知识培训"⟩
theorem rule_b305528cc6c1_8 (e : Evidence) :
    review check_b305528cc6c1_8 e = .complete ↔ fulfilled check_b305528cc6c1_8 e :=
  complete_iff check_b305528cc6c1_8 e
example : tests check_b305528cc6c1_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第二十一条（节选）　对依法批准进行工程建设的地段，文物行政部门应当及时组织有资质的考古机构进行考古勘探、发掘，
及时办理
-/
def check_ce1786100d58_21 : Rule := ⟨.time, "对依法批准进行工程建设的地段，文物行政部门", "及时", "组织有资质的考古机构进行考古勘探、发掘"⟩
theorem rule_ce1786100d58_21 (e : Evidence) :
    review check_ce1786100d58_21 e = .complete ↔ fulfilled check_ce1786100d58_21 e :=
  complete_iff check_ce1786100d58_21 e
example : tests check_ce1786100d58_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第三十二条（节选）　市交通运输管理部门应当向社会公布本市机动车维修单位名录，
社会公开
-/
def check_6ba9e0822b7a_32 : Rule := ⟨.publicNotice, "市交通运输管理部门", "向社会", "公布本市机动车维修单位名录"⟩
theorem rule_6ba9e0822b7a_32 (e : Evidence) :
    review check_6ba9e0822b7a_32 e = .complete ↔ fulfilled check_6ba9e0822b7a_32 e :=
  complete_iff check_6ba9e0822b7a_32 e
example : tests check_6ba9e0822b7a_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第二十二条（节选）　接到报告的当地人民政府或者森林防火指挥机构应当立即派人赶赴现场，
立即办理
-/
def check_79e935a19015_22 : Rule := ⟨.time, "接到报告的当地人民政府或者森林防火指挥机构", "立即", "派人赶赴现场"⟩
theorem rule_79e935a19015_22 (e : Evidence) :
    review check_79e935a19015_22 e = .complete ↔ fulfilled check_79e935a19015_22 e :=
  complete_iff check_79e935a19015_22 e
example : tests check_79e935a19015_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第三十二条（节选）　专业的和群众的火灾扑救队伍应当定期进行培训和演练。
周期办理
-/
def check_79e935a19015_32 : Rule := ⟨.period, "专业的和群众的火灾扑救队伍", "定期", "进行培训和演练"⟩
theorem rule_79e935a19015_32 (e : Evidence) :
    review check_79e935a19015_32 e = .complete ↔ fulfilled check_79e935a19015_32 e :=
  complete_iff check_79e935a19015_32 e
example : tests check_79e935a19015_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第三十七条（节选）　森林火灾发生后，森林、林木、林地的经营单位和个人应当及时采取措施，
及时办理
-/
def check_79e935a19015_37 : Rule := ⟨.time, "森林火灾发生后，森林、林木、林地的经营单位和个人", "及时", "采取措施"⟩
theorem rule_79e935a19015_37 (e : Evidence) :
    review check_79e935a19015_37 e = .complete ↔ fulfilled check_79e935a19015_37 e :=
  complete_iff check_79e935a19015_37 e
example : tests check_79e935a19015_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第二十条（节选）　业主委员会在任期届满的三个月前，应当书面报告所在地街道办事处或者乡（镇）人民政府，
书面方式
-/
def check_a9475638fdb3_20 : Rule := ⟨.written, "业主委员会在任期届满的三个月前，", "书面", "报告所在地街道办事处或者乡（镇）人民政府"⟩
theorem rule_a9475638fdb3_20 (e : Evidence) :
    review check_a9475638fdb3_20 e = .complete ↔ fulfilled check_a9475638fdb3_20 e :=
  complete_iff check_a9475638fdb3_20 e
example : tests check_a9475638fdb3_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第二十五条（节选）　业主委员会应当每年公布上一年度业主大会、业主委员会工作经费的使用情况，
逐年办理
-/
def check_a9475638fdb3_25 : Rule := ⟨.period, "业主委员会", "每年", "公布上一年度业主大会、业主委员会工作经费的使用情况"⟩
theorem rule_a9475638fdb3_25 (e : Evidence) :
    review check_a9475638fdb3_25 e = .complete ↔ fulfilled check_a9475638fdb3_25 e :=
  complete_iff check_a9475638fdb3_25 e
example : tests check_a9475638fdb3_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第八条（节选）　卫生行政部门应当及时受理、调查、处理，
及时办理
-/
def check_0d1e46b165a9_8 : Rule := ⟨.time, "卫生行政部门", "及时", "受理、调查、处理"⟩
theorem rule_0d1e46b165a9_8 (e : Evidence) :
    review check_0d1e46b165a9_8 e = .complete ↔ fulfilled check_0d1e46b165a9_8 e :=
  complete_iff check_0d1e46b165a9_8 e
example : tests check_0d1e46b165a9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第十一条（节选）　报刊、广播、电视、网络等新闻媒体应当免费开展献血公益性宣传，
免费办理
-/
def check_0d1e46b165a9_11 : Rule := ⟨.free, "报刊、广播、电视、网络等新闻媒体", "免费", "开展献血公益性宣传"⟩
theorem rule_0d1e46b165a9_11 (e : Evidence) :
    review check_0d1e46b165a9_11 e = .complete ↔ fulfilled check_0d1e46b165a9_11 e :=
  complete_iff check_0d1e46b165a9_11 e
example : tests check_0d1e46b165a9_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第四十一条（节选）　电梯发生困人故障时，电梯使用单位应当及时响应乘客被困报警并立即赶赴现场，
及时办理
-/
def check_efcbc5125ba5_41 : Rule := ⟨.time, "电梯发生困人故障时，电梯使用单位", "及时", "响应乘客被困报警并立即赶赴现场"⟩
theorem rule_efcbc5125ba5_41 (e : Evidence) :
    review check_efcbc5125ba5_41 e = .complete ↔ fulfilled check_efcbc5125ba5_41 e :=
  complete_iff check_efcbc5125ba5_41 e
example : tests check_efcbc5125ba5_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第四十三条（节选）　市、县（市、区）人民政府市场监督管理部门应当每年制定安全监督检查计划，
逐年办理
-/
def check_efcbc5125ba5_43 : Rule := ⟨.period, "市、县（市、区）人民政府市场监督管理部门", "每年", "制定安全监督检查计划"⟩
theorem rule_efcbc5125ba5_43 (e : Evidence) :
    review check_efcbc5125ba5_43 e = .complete ↔ fulfilled check_efcbc5125ba5_43 e :=
  complete_iff check_efcbc5125ba5_43 e
example : tests check_efcbc5125ba5_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第十五条（节选）　本市承担的国家级科技计划项目，银行应当及时进行项目评审，
及时办理
-/
def check_7aa0757f96b2_15 : Rule := ⟨.time, "本市承担的国家级科技计划项目，银行", "及时", "进行项目评审"⟩
theorem rule_7aa0757f96b2_15 (e : Evidence) :
    review check_7aa0757f96b2_15 e = .complete ↔ fulfilled check_7aa0757f96b2_15 e :=
  complete_iff check_7aa0757f96b2_15 e
example : tests check_7aa0757f96b2_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第三十三条（节选）　科技项目因故终止实施，承担项目的单位或者个人必须书面报告项目终止的原因，
书面方式
-/
def check_7aa0757f96b2_33 : Rule := ⟨.written, "科技项目因故终止实施，承担项目的单位或者个人", "书面", "报告项目终止的原因"⟩
theorem rule_7aa0757f96b2_33 (e : Evidence) :
    review check_7aa0757f96b2_33 e = .complete ↔ fulfilled check_7aa0757f96b2_33 e :=
  complete_iff check_7aa0757f96b2_33 e
example : tests check_7aa0757f96b2_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第三十六条（节选）　有关部门和单位应当定期向统计部门报送科技投入的统计数据及资料。
周期办理
-/
def check_7aa0757f96b2_36 : Rule := ⟨.period, "有关部门和单位", "定期", "向统计部门报送科技投入的统计数据及资料"⟩
theorem rule_7aa0757f96b2_36 (e : Evidence) :
    review check_7aa0757f96b2_36 e = .complete ↔ fulfilled check_7aa0757f96b2_36 e :=
  complete_iff check_7aa0757f96b2_36 e
example : tests check_7aa0757f96b2_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第七十二条（节选）　经市人民代表大会或者常务委员会通过、省人民代表大会常务委员会批准的法规，其文本以及草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报、网站以及《太原日报》上公布。
及时办理
-/
def check_ed9f88aacf0d_72 : Rule := ⟨.time, "经市人民代表大会或者常务委员会通过、省人民代表大会常务委员会批准的法规，其文本以及草案的说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报、网站以及《太原日报》上公布"⟩
theorem rule_ed9f88aacf0d_72 (e : Evidence) :
    review check_ed9f88aacf0d_72 e = .complete ↔ fulfilled check_ed9f88aacf0d_72 e :=
  complete_iff check_ed9f88aacf0d_72 e
example : tests check_ed9f88aacf0d_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第十七条（节选）　妇女联合会应当会同相关部门指导和推进家庭教育。
会同办理
-/
def check_13ee6d05dd8e_17 : Rule := ⟨.joint, "妇女联合会", "会同相关部门", "指导和推进家庭教育"⟩
theorem rule_13ee6d05dd8e_17 (e : Evidence) :
    review check_13ee6d05dd8e_17 e = .complete ↔ fulfilled check_13ee6d05dd8e_17 e :=
  complete_iff check_13ee6d05dd8e_17 e
example : tests check_13ee6d05dd8e_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第九条（节选）　广播、电视、报刊等新闻媒体应当无偿开展艾滋病、性病防治知识的宣传，
无偿办理
-/
def check_dad72953b103_9 : Rule := ⟨.free, "广播、电视、报刊等新闻媒体", "无偿", "开展艾滋病、性病防治知识的宣传"⟩
theorem rule_dad72953b103_9 (e : Evidence) :
    review check_dad72953b103_9 e = .complete ↔ fulfilled check_dad72953b103_9 e :=
  complete_iff check_dad72953b103_9 e
example : tests check_dad72953b103_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第十一条（节选）　卫生计生行政部门应当会同公安、食品药品监督管理部门依照国家有关规定逐步推广医用针具市场营销、对吸毒人员的药品维持治疗及其他有效预防措施。
会同办理
-/
def check_dad72953b103_11 : Rule := ⟨.joint, "卫生计生行政部门", "会同公安、食品药品监督管理部门", "依照国家有关规定逐步推广医用针具市场营销、对吸毒人员的药品维持治疗及其他有效预防措施"⟩
theorem rule_dad72953b103_11 (e : Evidence) :
    review check_dad72953b103_11 e = .complete ↔ fulfilled check_dad72953b103_11 e :=
  complete_iff check_dad72953b103_11 e
example : tests check_dad72953b103_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第五条（节选）　学校应当定期开展道路交通安全教育活动，
周期办理
-/
def check_58a46af76686_5 : Rule := ⟨.period, "学校", "定期", "开展道路交通安全教育活动"⟩
theorem rule_58a46af76686_5 (e : Evidence) :
    review check_58a46af76686_5 e = .complete ↔ fulfilled check_58a46af76686_5 e :=
  complete_iff check_58a46af76686_5 e
example : tests check_58a46af76686_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第七条（节选）　公安机关交通管理部门应当会同城乡规划、交通运输、城乡管理等部门编制道路交通安全管理规划。
会同办理
-/
def check_58a46af76686_7 : Rule := ⟨.joint, "公安机关交通管理部门", "会同城乡规划、交通运输、城乡管理等部门", "编制道路交通安全管理规划"⟩
theorem rule_58a46af76686_7 (e : Evidence) :
    review check_58a46af76686_7 e = .complete ↔ fulfilled check_58a46af76686_7 e :=
  complete_iff check_58a46af76686_7 e
example : tests check_58a46af76686_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第四十条（节选）　公安机关交通管理部门应当定期对城市道路施划设置停车泊位路段的交通状况进行评估，
周期办理
-/
def check_58a46af76686_40 : Rule := ⟨.period, "公安机关交通管理部门", "定期", "对城市道路施划设置停车泊位路段的交通状况进行评估"⟩
theorem rule_58a46af76686_40 (e : Evidence) :
    review check_58a46af76686_40 e = .complete ↔ fulfilled check_58a46af76686_40 e :=
  complete_iff check_58a46af76686_40 e
example : tests check_58a46af76686_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第四十七条（节选）　遇有自然灾害、恶劣天气、突发事件或者重大交通事故等严重影响道路交通安全的情形，市公安机关交通管理部门依法决定实行道路交通管制的，应当及时通过广播、电视、互联网等媒体发布信息。
及时办理
-/
def check_58a46af76686_47 : Rule := ⟨.time, "遇有自然灾害、恶劣天气、突发事件或者重大交通事故等严重影响道路交通安全的情形，市公安机关交通管理部门依法决定实行道路交通管制的，", "及时", "通过广播、电视、互联网等媒体发布信息"⟩
theorem rule_58a46af76686_47 (e : Evidence) :
    review check_58a46af76686_47 e = .complete ↔ fulfilled check_58a46af76686_47 e :=
  complete_iff check_58a46af76686_47 e
example : tests check_58a46af76686_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第二十条（节选）　防雷装置应当每年检测一次，
逐年办理
-/
def check_16545f4b3045_20 : Rule := ⟨.period, "防雷装置", "每年", "检测一次"⟩
theorem rule_16545f4b3045_20 (e : Evidence) :
    review check_16545f4b3045_20 e = .complete ↔ fulfilled check_16545f4b3045_20 e :=
  complete_iff check_16545f4b3045_20 e
example : tests check_16545f4b3045_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第二十三条（节选）　雷电灾害发生后，市、县（市、区）人民政府应当立即采取措施，
立即办理
-/
def check_16545f4b3045_23 : Rule := ⟨.time, "雷电灾害发生后，市、县（市、区）人民政府", "立即", "采取措施"⟩
theorem rule_16545f4b3045_23 (e : Evidence) :
    review check_16545f4b3045_23 e = .complete ↔ fulfilled check_16545f4b3045_23 e :=
  complete_iff check_16545f4b3045_23 e
example : tests check_16545f4b3045_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第二十四条（节选）　市、县（市、区）人民政府和气象主管机构应当及时组织雷电灾害调查、鉴定，
及时办理
-/
def check_16545f4b3045_24 : Rule := ⟨.time, "市、县（市、区）人民政府和气象主管机构", "及时", "组织雷电灾害调查、鉴定"⟩
theorem rule_16545f4b3045_24 (e : Evidence) :
    review check_16545f4b3045_24 e = .complete ↔ fulfilled check_16545f4b3045_24 e :=
  complete_iff check_16545f4b3045_24 e
example : tests check_16545f4b3045_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
