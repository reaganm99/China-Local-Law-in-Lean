import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第十八条（节选）　重点管理区的养犬人不符合继续饲养新生犬只条件的，应当在犬只出生满三个月内，将犬只自行处置或者送到犬只留滞场所。
分句条件义务
-/
def check_4695495632b4_18 : Branch := ⟨.d, "重点管理区的养犬人不符合继续饲养新生犬只条件的", "", "在犬只出生满三个月内，将犬只自行处置或者送到犬只留滞场所", ""⟩
theorem rule_4695495632b4_18 (e) :
    evaluate check_4695495632b4_18 e = .opposed ↔ Violated check_4695495632b4_18 e :=
  conflict_iff _ _
example : tests check_4695495632b4_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第三十条（节选）　临时禁入区域划定后，应当予以公布，并设置犬只禁入标志。
条件下的两项义务
-/
def check_4695495632b4_30 : Branch := ⟨.dd, "临时禁入区域划定后", "", "予以公布", "设置犬只禁入标志"⟩
theorem rule_4695495632b4_30 (e) :
    evaluate check_4695495632b4_30 e = .opposed ↔ Violated check_4695495632b4_30 e :=
  conflict_iff _ _
example : tests check_4695495632b4_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第十五条（节选）　整改期限届满后，市建设行政主管部门应当会同市自然资源和规划主管部门、市文物主管部门组织专家进行审核；
分句条件义务
-/
def check_35a9ae37604f_15 : Branch := ⟨.d, "整改期限届满后", "市建设行政主管部门", "会同市自然资源和规划主管部门、市文物主管部门组织专家进行审核", ""⟩
theorem rule_35a9ae37604f_15 (e) :
    evaluate check_35a9ae37604f_15 e = .opposed ↔ Violated check_35a9ae37604f_15 e :=
  conflict_iff _ _
example : tests check_35a9ae37604f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第二十四条（节选）　任何单位和个人不得冒用历史文化名城、名镇、名村和传统村落称号，不得擅自设置、移动、遮挡、涂改或者损毁标志牌。
两项禁止
-/
def check_35a9ae37604f_24 : Branch := ⟨.bb, "", "任何单位和个人", "冒用历史文化名城、名镇、名村和传统村落称号", "擅自设置、移动、遮挡、涂改或者损毁标志牌"⟩
theorem rule_35a9ae37604f_24 (e) :
    evaluate check_35a9ae37604f_24 e = .opposed ↔ Violated check_35a9ae37604f_24 e :=
  conflict_iff _ _
example : tests check_35a9ae37604f_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第十八条（节选）　承担起草职责的有关机关和部门不能按照立法计划提请审议的，应当按照规定向市委报告，并向主任会议报告未提请审议的原因和有关情况。
条件下的两项义务
-/
def check_578ea3df8164_18 : Branch := ⟨.dd, "承担起草职责的有关机关和部门不能按照立法计划提请审议的", "", "按照规定向市委报告", "向主任会议报告未提请审议的原因和有关情况"⟩
theorem rule_578ea3df8164_18 (e) :
    evaluate check_578ea3df8164_18 e = .opposed ↔ Violated check_578ea3df8164_18 e :=
  conflict_iff _ _
example : tests check_578ea3df8164_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第二十四条（节选）　城市规划行政主管部门在核定建设用地界限时，应当将相邻规划道路宽度一半的土地、滨河道及其绿化防护带用地、公用环卫设施用地等，同时划入建设单位征地范围作为城市市政公用设施用地。
分句条件义务
-/
def check_9bed9089730c_24 : Branch := ⟨.d, "城市规划行政主管部门在核定建设用地界限时", "", "将相邻规划道路宽度一半的土地、滨河道及其绿化防护带用地、公用环卫设施用地等，同时划入建设单位征地范围作为城市市政公用设施用地", ""⟩
theorem rule_9bed9089730c_24 (e) :
    evaluate check_9bed9089730c_24 e = .opposed ↔ Violated check_9bed9089730c_24 e :=
  conflict_iff _ _
example : tests check_9bed9089730c_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第二十八条（节选）　占用土地的，应当及时退回；
分句条件义务
-/
def check_9bed9089730c_28 : Branch := ⟨.d, "占用土地的", "", "及时退回", ""⟩
theorem rule_9bed9089730c_28 (e) :
    evaluate check_9bed9089730c_28 e = .opposed ↔ Violated check_9bed9089730c_28 e :=
  conflict_iff _ _
example : tests check_9bed9089730c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第四十六条（节选）　在城乡规划区内开发矿产资源、挖取砂石、凿井取水的，应当符合城乡规划管理要求，并按有关规定办理相关手续。
条件下的两项义务
-/
def check_9bed9089730c_46 : Branch := ⟨.dd, "在城乡规划区内开发矿产资源、挖取砂石、凿井取水的", "", "符合城乡规划管理要求", "按有关规定办理相关手续"⟩
theorem rule_9bed9089730c_46 (e) :
    evaluate check_9bed9089730c_46 e = .opposed ↔ Violated check_9bed9089730c_46 e :=
  conflict_iff _ _
example : tests check_9bed9089730c_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第六十八条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_9bed9089730c_68 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_9bed9089730c_68 (e) :
    evaluate check_9bed9089730c_68 e = .opposed ↔ Violated check_9bed9089730c_68 e :=
  conflict_iff _ _
example : tests check_9bed9089730c_68 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第二十八条（节选）　在供水输配水管道及其附属设施的上下或者两侧埋设其他地下管线的，应当符合国家、地方技术标准和规范，并遵守管线工程规划和施工管理的有关规定。
条件下的两项义务
-/
def check_fa176c358cbc_28 : Branch := ⟨.dd, "在供水输配水管道及其附属设施的上下或者两侧埋设其他地下管线的", "", "符合国家、地方技术标准和规范", "遵守管线工程规划和施工管理的有关规定"⟩
theorem rule_fa176c358cbc_28 (e) :
    evaluate check_fa176c358cbc_28 e = .opposed ↔ Violated check_fa176c358cbc_28 e :=
  conflict_iff _ _
example : tests check_fa176c358cbc_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第二十一条（节选）　供热单位工作人员在入户抄表和对热用户室内供热设施进行检查、维修时，应当向热用户出示有效证件，文明服务。
分句条件义务
-/
def check_f0c5a083d1f8_21 : Branch := ⟨.d, "供热单位工作人员在入户抄表和对热用户室内供热设施进行检查、维修时", "", "向热用户出示有效证件，文明服务", ""⟩
theorem rule_f0c5a083d1f8_21 (e) :
    evaluate check_f0c5a083d1f8_21 e = .opposed ↔ Violated check_f0c5a083d1f8_21 e :=
  conflict_iff _ _
example : tests check_f0c5a083d1f8_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第三十九条（节选）　已经具备按热量计量收费条件的，应当按热量计量收费；
分句条件义务
-/
def check_f0c5a083d1f8_39 : Branch := ⟨.d, "已经具备按热量计量收费条件的", "", "按热量计量收费", ""⟩
theorem rule_f0c5a083d1f8_39 (e) :
    evaluate check_f0c5a083d1f8_39 e = .opposed ↔ Violated check_f0c5a083d1f8_39 e :=
  conflict_iff _ _
example : tests check_f0c5a083d1f8_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第三十四条（节选）　乘坐无人售票车时，应当按规定的票价投币入箱或者刷卡；
分句条件义务
-/
def check_ff77a28c0f33_34 : Branch := ⟨.d, "乘坐无人售票车时", "", "按规定的票价投币入箱或者刷卡", ""⟩
theorem rule_ff77a28c0f33_34 (e) :
    evaluate check_ff77a28c0f33_34 e = .opposed ↔ Violated check_ff77a28c0f33_34 e :=
  conflict_iff _ _
example : tests check_ff77a28c0f33_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第三十一条（节选）　从事车辆清洗、维修、保养等经营活动的，应当在封闭的场院内或者面积不小于三十平方米的室内进行，不得占用城市道路、消防通道、绿地等公共场所。
条件下的义务与禁止
-/
def check_2b7615f24642_31 : Branch := ⟨.db, "从事车辆清洗、维修、保养等经营活动的", "", "在封闭的场院内或者面积不小于三十平方米的室内进行", "占用城市道路、消防通道、绿地等公共场所"⟩
theorem rule_2b7615f24642_31 (e) :
    evaluate check_2b7615f24642_31 e = .opposed ↔ Violated check_2b7615f24642_31 e :=
  conflict_iff _ _
example : tests check_2b7615f24642_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第十九条（节选）　涉及既有建筑结构改造或者改变建筑设计用途的，应当开展质量安全鉴定；
分句条件义务
-/
def check_6e7ba13f4f1d_19 : Branch := ⟨.d, "涉及既有建筑结构改造或者改变建筑设计用途的", "", "开展质量安全鉴定", ""⟩
theorem rule_6e7ba13f4f1d_19 (e) :
    evaluate check_6e7ba13f4f1d_19 e = .opposed ↔ Violated check_6e7ba13f4f1d_19 e :=
  conflict_iff _ _
example : tests check_6e7ba13f4f1d_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第十一条（节选）　在城市中心区危旧房改造、产业结构调整、城市环境综合整治拆迁后，应当根据绿化用地需要，置换出一定的敞开空间进行绿化建设。
分句条件义务
-/
def check_1639ddf492bc_11 : Branch := ⟨.d, "在城市中心区危旧房改造、产业结构调整、城市环境综合整治拆迁后", "", "根据绿化用地需要，置换出一定的敞开空间进行绿化建设", ""⟩
theorem rule_1639ddf492bc_11 (e) :
    evaluate check_1639ddf492bc_11 e = .opposed ↔ Violated check_1639ddf492bc_11 e :=
  conflict_iff _ _
example : tests check_1639ddf492bc_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第三十一条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_1639ddf492bc_31 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_1639ddf492bc_31 (e) :
    evaluate check_1639ddf492bc_31 e = .opposed ↔ Violated check_1639ddf492bc_31 e :=
  conflict_iff _ _
example : tests check_1639ddf492bc_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第三十八条（节选）　对当事人罚款时，应当执行罚缴分离的制度，并出具财政部门统一印制的罚款票据。
条件下的两项义务
-/
def check_1639ddf492bc_38 : Branch := ⟨.dd, "对当事人罚款时", "", "执行罚缴分离的制度", "出具财政部门统一印制的罚款票据"⟩
theorem rule_1639ddf492bc_38 (e) :
    evaluate check_1639ddf492bc_38 e = .opposed ↔ Violated check_1639ddf492bc_38 e :=
  conflict_iff _ _
example : tests check_1639ddf492bc_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第九条（节选）　父母或者其他监护人必须保障适龄女性未成年人接受并完成义务教育，不得强迫其辍学。
义务与禁止
-/
def check_b5fa0ed35a9c_9 : Branch := ⟨.db, "", "父母或者其他监护人", "保障适龄女性未成年人接受并完成义务教育", "强迫其辍学"⟩
theorem rule_b5fa0ed35a9c_9 (e) :
    evaluate check_b5fa0ed35a9c_9 e = .opposed ↔ Violated check_b5fa0ed35a9c_9 e :=
  conflict_iff _ _
example : tests check_b5fa0ed35a9c_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第十八条（节选）　学校在进行物理、化学、生物等实验、教学演习、实训课和体育课教学前，应当对仪器、电路、化学试剂、药品、体育活动设施、场所进行检查，确保其安全。
分句条件义务
-/
def check_a968ed3179a0_18 : Branch := ⟨.d, "学校在进行物理、化学、生物等实验、教学演习、实训课和体育课教学前", "", "对仪器、电路、化学试剂、药品、体育活动设施、场所进行检查，确保其安全", ""⟩
theorem rule_a968ed3179a0_18 (e) :
    evaluate check_a968ed3179a0_18 e = .opposed ↔ Violated check_a968ed3179a0_18 e :=
  conflict_iff _ _
example : tests check_a968ed3179a0_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第三十二条（节选）　发现学生行为具有危险性的，应当及时告诫、制止，并告知学校及学生监护人。
条件下的两项义务
-/
def check_a968ed3179a0_32 : Branch := ⟨.dd, "发现学生行为具有危险性的", "", "及时告诫、制止", "告知学校及学生监护人"⟩
theorem rule_a968ed3179a0_32 (e) :
    evaluate check_a968ed3179a0_32 e = .opposed ↔ Violated check_a968ed3179a0_32 e :=
  conflict_iff _ _
example : tests check_a968ed3179a0_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第十一条（节选）　国家对市政设施工程有资质规定的，承担市政设施工程设计和施工的单位应当具有相应的资质等级，并且按照国家有关技术标准、规范进行设计和施工。
条件下的两项义务
-/
def check_5357dddde63f_11 : Branch := ⟨.dd, "国家对市政设施工程有资质规定的", "承担市政设施工程设计和施工的单位", "具有相应的资质等级", "按照国家有关技术标准、规范进行设计和施工"⟩
theorem rule_5357dddde63f_11 (e) :
    evaluate check_5357dddde63f_11 e = .opposed ↔ Violated check_5357dddde63f_11 e :=
  conflict_iff _ _
example : tests check_5357dddde63f_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第二十四条（节选）　需要临时封闭交通的，公安机关交通管理部门应当依法采取相应措施，并且向社会公告。
条件下的两项义务
-/
def check_5357dddde63f_24 : Branch := ⟨.dd, "需要临时封闭交通的", "公安机关交通管理部门", "依法采取相应措施", "向社会公告"⟩
theorem rule_5357dddde63f_24 (e) :
    evaluate check_5357dddde63f_24 e = .opposed ↔ Violated check_5357dddde63f_24 e :=
  conflict_iff _ _
example : tests check_5357dddde63f_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第二十七条（节选）　以市政设施为载体发布广告或者信息的，应当经市政设施产权单位同意，并且符合国家法律法规的相关规定。
条件下的两项义务
-/
def check_5357dddde63f_27 : Branch := ⟨.dd, "以市政设施为载体发布广告或者信息的", "", "经市政设施产权单位同意", "符合国家法律法规的相关规定"⟩
theorem rule_5357dddde63f_27 (e) :
    evaluate check_5357dddde63f_27 e = .opposed ↔ Violated check_5357dddde63f_27 e :=
  conflict_iff _ _
example : tests check_5357dddde63f_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第十六条（节选）　任何组织和个人不得强行指派或者要求志愿者、志愿服务组织提供志愿服务，不得以志愿服务的名义进行非法、营利、违背社会公德以及与志愿服务无关的活动。
两项禁止
-/
def check_b4b6f1ff7d0c_16 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派或者要求志愿者、志愿服务组织提供志愿服务", "以志愿服务的名义进行非法、营利、违背社会公德以及与志愿服务无关的活动"⟩
theorem rule_b4b6f1ff7d0c_16 (e) :
    evaluate check_b4b6f1ff7d0c_16 e = .opposed ↔ Violated check_b4b6f1ff7d0c_16 e :=
  conflict_iff _ _
example : tests check_b4b6f1ff7d0c_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第七条（节选）　林业行政主管部门批准采伐方案后，应当在采伐实施前将采伐区水土保持措施抄送水行政主管部门，共同监督实施采伐区水土保持措施。
分句条件义务
-/
def check_77b68d9072af_7 : Branch := ⟨.d, "林业行政主管部门批准采伐方案后", "", "在采伐实施前将采伐区水土保持措施抄送水行政主管部门，共同监督实施采伐区水土保持措施", ""⟩
theorem rule_77b68d9072af_7 (e) :
    evaluate check_77b68d9072af_7 e = .opposed ↔ Violated check_77b68d9072af_7 e :=
  conflict_iff _ _
example : tests check_77b68d9072af_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第十一条（节选）　需从水网区域外调入水源的，市人民政府水行政主管部门应当制定外调水源方案，并组织实施。
条件下的两项义务
-/
def check_f6018a5a9fe2_11 : Branch := ⟨.dd, "需从水网区域外调入水源的", "市人民政府水行政主管部门", "制定外调水源方案", "组织实施"⟩
theorem rule_f6018a5a9fe2_11 (e) :
    evaluate check_f6018a5a9fe2_11 e = .opposed ↔ Violated check_f6018a5a9fe2_11 e :=
  conflict_iff _ _
example : tests check_f6018a5a9fe2_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第十六条（节选）　任何单位和个人不得擅自改变水网河渠走势，不得填堵、挖掘、取土、围垦或占用河流故道、旧堤、原有工程设施等。
两项禁止
-/
def check_f6018a5a9fe2_16 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变水网河渠走势", "填堵、挖掘、取土、围垦或占用河流故道、旧堤、原有工程设施等"⟩
theorem rule_f6018a5a9fe2_16 (e) :
    evaluate check_f6018a5a9fe2_16 e = .opposed ↔ Violated check_f6018a5a9fe2_16 e :=
  conflict_iff _ _
example : tests check_f6018a5a9fe2_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第十二条（节选）　取水工程或者设施竣工后，申请取水单位或者个人应当按照国家有关规定向水行政主管部门报送相关资料；
分句条件义务
-/
def check_f0d16e0372f3_12 : Branch := ⟨.d, "取水工程或者设施竣工后", "申请取水单位或者个人", "按照国家有关规定向水行政主管部门报送相关资料", ""⟩
theorem rule_f0d16e0372f3_12 (e) :
    evaluate check_f0d16e0372f3_12 e = .opposed ↔ Violated check_f0d16e0372f3_12 e :=
  conflict_iff _ _
example : tests check_f0d16e0372f3_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第三十二条（节选）　对他人生活和生产造成损失的，应当依法给予补偿。
分句条件义务
-/
def check_f0d16e0372f3_32 : Branch := ⟨.d, "对他人生活和生产造成损失的", "", "依法给予补偿", ""⟩
theorem rule_f0d16e0372f3_32 (e) :
    evaluate check_f0d16e0372f3_32 e = .opposed ↔ Violated check_f0d16e0372f3_32 e :=
  conflict_iff _ _
example : tests check_f0d16e0372f3_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第三十四条（节选）　取水单位或者个人应当按照规定缴纳水资源费，不得拖欠、拒缴。
义务与禁止
-/
def check_f0d16e0372f3_34 : Branch := ⟨.db, "", "取水单位或者个人", "按照规定缴纳水资源费", "拖欠、拒缴"⟩
theorem rule_f0d16e0372f3_34 (e) :
    evaluate check_f0d16e0372f3_34 e = .opposed ↔ Violated check_f0d16e0372f3_34 e :=
  conflict_iff _ _
example : tests check_f0d16e0372f3_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第十四条（节选）　同一建筑物有两个以上管理人或者使用人的，应当明确各方的消防安全责任，并协商确定责任人对共用的消防车通道实施统一管理。
条件下的两项义务
-/
def check_27c0784fdc5b_14 : Branch := ⟨.dd, "同一建筑物有两个以上管理人或者使用人的", "", "明确各方的消防安全责任", "协商确定责任人对共用的消防车通道实施统一管理"⟩
theorem rule_27c0784fdc5b_14 (e) :
    evaluate check_27c0784fdc5b_14 e = .opposed ↔ Violated check_27c0784fdc5b_14 e :=
  conflict_iff _ _
example : tests check_27c0784fdc5b_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第十八条（节选）　任何组织或者个人不得侵占烈士纪念设施保护范围内的土地和设施，不得破坏、污损烈士纪念设施。
两项禁止
-/
def check_25cd46befd3f_18 : Branch := ⟨.bb, "", "任何组织或者个人", "侵占烈士纪念设施保护范围内的土地和设施", "破坏、污损烈士纪念设施"⟩
theorem rule_25cd46befd3f_18 (e) :
    evaluate check_25cd46befd3f_18 e = .opposed ↔ Violated check_25cd46befd3f_18 e :=
  conflict_iff _ _
example : tests check_25cd46befd3f_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第八条（节选）　新区建设和旧区改造时，应当依照国土空间规划、燃气专项规划，配套建设燃气设施或者预留燃气设施建设用地。
分句条件义务
-/
def check_d2e797ab5d2c_8 : Branch := ⟨.d, "新区建设和旧区改造时", "", "依照国土空间规划、燃气专项规划，配套建设燃气设施或者预留燃气设施建设用地", ""⟩
theorem rule_d2e797ab5d2c_8 (e) :
    evaluate check_d2e797ab5d2c_8 e = .opposed ↔ Violated check_d2e797ab5d2c_8 e :=
  conflict_iff _ _
example : tests check_d2e797ab5d2c_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第十一条（节选）　未经监督检验或者监督检验不合格的，不得交付使用。
分句条件禁止
-/
def check_d2e797ab5d2c_11 : Branch := ⟨.b, "未经监督检验或者监督检验不合格的", "", "交付使用", ""⟩
theorem rule_d2e797ab5d2c_11 (e) :
    evaluate check_d2e797ab5d2c_11 e = .opposed ↔ Violated check_d2e797ab5d2c_11 e :=
  conflict_iff _ _
example : tests check_d2e797ab5d2c_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第二十五条（节选）　燃气计量装置安装使用前，应当依法经过法定计量检定机构的首次强制性检定，并粘贴检定合格标识。
条件下的两项义务
-/
def check_d2e797ab5d2c_25 : Branch := ⟨.dd, "燃气计量装置安装使用前", "", "依法经过法定计量检定机构的首次强制性检定", "粘贴检定合格标识"⟩
theorem rule_d2e797ab5d2c_25 (e) :
    evaluate check_d2e797ab5d2c_25 e = .opposed ↔ Violated check_d2e797ab5d2c_25 e :=
  conflict_iff _ _
example : tests check_d2e797ab5d2c_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第二十三条（节选）　参加技能培训的，应当给予职业培训补贴。
分句条件义务
-/
def check_4c1e339b97ca_23 : Branch := ⟨.d, "参加技能培训的", "", "给予职业培训补贴", ""⟩
theorem rule_4c1e339b97ca_23 (e) :
    evaluate check_4c1e339b97ca_23 e = .opposed ↔ Violated check_4c1e339b97ca_23 e :=
  conflict_iff _ _
example : tests check_4c1e339b97ca_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第二十四条（节选）　见义勇为人员家庭符合农村危房改造条件的，应当优先予以安排。
分句条件义务
-/
def check_4c1e339b97ca_24 : Branch := ⟨.d, "见义勇为人员家庭符合农村危房改造条件的", "", "优先予以安排", ""⟩
theorem rule_4c1e339b97ca_24 (e) :
    evaluate check_4c1e339b97ca_24 e = .opposed ↔ Violated check_4c1e339b97ca_24 e :=
  conflict_iff _ _
example : tests check_4c1e339b97ca_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第二十六条（节选）　依法承接行政处罚权的，应当按照规定范围、依照法定程序实施行政处罚。
分句条件义务
-/
def check_caa4d2abf55d_26 : Branch := ⟨.d, "依法承接行政处罚权的", "", "按照规定范围、依照法定程序实施行政处罚", ""⟩
theorem rule_caa4d2abf55d_26 (e) :
    evaluate check_caa4d2abf55d_26 e = .opposed ↔ Violated check_caa4d2abf55d_26 e :=
  conflict_iff _ _
example : tests check_caa4d2abf55d_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
