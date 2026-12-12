import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第六条（节选）　本市各级河长应当按照有关规定组织开展巡河工作。
依指定依据办理
-/
def check_69225fb6b000_6 : Rule := ⟨.basis, "本市各级河长", "按照有关规定", "组织开展巡河工作"⟩
theorem rule_69225fb6b000_6 (e : Evidence) :
    review check_69225fb6b000_6 e = .complete ↔ fulfilled check_69225fb6b000_6 e :=
  complete_iff check_69225fb6b000_6 e
example : tests check_69225fb6b000_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第二十一条（节选）　生态环境部门应当会同水行政主管部门开展入河排污口排查，
会同办理
-/
def check_69225fb6b000_21 : Rule := ⟨.joint, "生态环境部门", "会同水行政主管部门", "开展入河排污口排查"⟩
theorem rule_69225fb6b000_21 (e : Evidence) :
    review check_69225fb6b000_21 e = .complete ↔ fulfilled check_69225fb6b000_21 e :=
  complete_iff check_69225fb6b000_21 e
example : tests check_69225fb6b000_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市《中华人民共和国献血法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288700963e7e
原文节选
第十三条（节选）　已在本市无偿献血的公民，其父母、配偶、子女、兄弟姐妹、配偶的父母可免费享用其献血量等量的临床用血，超出部分应当按照国家规定缴纳血液费用。
依指定依据办理
-/
def check_a6da7749e7e3_13 : Rule := ⟨.basis, "已在本市无偿献血的公民，其父母、配偶、子女、兄弟姐妹、配偶的父母可免费享用其献血量等量的临床用血，超出部分", "按照国家规定", "缴纳血液费用"⟩
theorem rule_a6da7749e7e3_13 (e : Evidence) :
    review check_a6da7749e7e3_13 e = .complete ↔ fulfilled check_a6da7749e7e3_13 e :=
  complete_iff check_a6da7749e7e3_13 e
example : tests check_a6da7749e7e3_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第十九条（节选）　本市国有资产占有单位应当按照国家和本省有关规定对其专利资产进行评估，
依指定依据办理
-/
def check_44591fc634ca_19 : Rule := ⟨.basis, "本市国有资产占有单位", "按照国家和本省有关规定", "对其专利资产进行评估"⟩
theorem rule_44591fc634ca_19 (e : Evidence) :
    review check_44591fc634ca_19 e = .complete ↔ fulfilled check_44591fc634ca_19 e :=
  complete_iff check_44591fc634ca_19 e
example : tests check_44591fc634ca_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第二十三条（节选）　市人民政府及其有关部门应当及时编制公共资源交易目录，
及时办理
-/
def check_aafa900937ca_23 : Rule := ⟨.time, "市人民政府及其有关部门", "及时", "编制公共资源交易目录"⟩
theorem rule_aafa900937ca_23 (e : Evidence) :
    review check_aafa900937ca_23 e = .complete ↔ fulfilled check_aafa900937ca_23 e :=
  complete_iff check_aafa900937ca_23 e
example : tests check_aafa900937ca_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第二十四条（节选）　会展活动期间发生公共卫生事件等突发事件的，举办单位应当立即启动应急预案，
立即办理
-/
def check_4043a63a668d_24 : Rule := ⟨.time, "会展活动期间发生公共卫生事件等突发事件的，举办单位", "立即", "启动应急预案"⟩
theorem rule_4043a63a668d_24 (e : Evidence) :
    review check_4043a63a668d_24 e = .complete ↔ fulfilled check_4043a63a668d_24 e :=
  complete_iff check_4043a63a668d_24 e
example : tests check_4043a63a668d_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第三十一条（节选）　出租人、承租人未采取措施消除隐患可能造成安全事故的，相关专业经营单位应当立即依法采取措施消除隐患，
立即办理
-/
def check_5fd4f1b8ea7f_31 : Rule := ⟨.time, "出租人、承租人未采取措施消除隐患可能造成安全事故的，相关专业经营单位", "立即", "依法采取措施消除隐患"⟩
theorem rule_5fd4f1b8ea7f_31 (e : Evidence) :
    review check_5fd4f1b8ea7f_31 e = .complete ↔ fulfilled check_5fd4f1b8ea7f_31 e :=
  complete_iff check_5fd4f1b8ea7f_31 e
example : tests check_5fd4f1b8ea7f_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第十三条（节选）　市和县（市、区）体育主管部门应当会同本级卫生健康、民政、工会等单位建立健全运动促进健康工作协同机制，
会同办理
-/
def check_96e70077625b_13 : Rule := ⟨.joint, "市和县（市、区）体育主管部门", "会同本级卫生健康、民政、工会等单位", "建立健全运动促进健康工作协同机制"⟩
theorem rule_96e70077625b_13 (e : Evidence) :
    review check_96e70077625b_13 e = .complete ↔ fulfilled check_96e70077625b_13 e :=
  complete_iff check_96e70077625b_13 e
example : tests check_96e70077625b_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第二十一条（节选）　市和县（市、区）教育、体育主管部门应当每年举办一次本辖区学生（青年）运动会。
逐年办理
-/
def check_96e70077625b_21 : Rule := ⟨.period, "市和县（市、区）教育、体育主管部门", "每年", "举办一次本辖区学生（青年）运动会"⟩
theorem rule_96e70077625b_21 (e : Evidence) :
    review check_96e70077625b_21 e = .complete ↔ fulfilled check_96e70077625b_21 e :=
  complete_iff check_96e70077625b_21 e
example : tests check_96e70077625b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第二十二条（节选）　市和县（市、区）教育主管部门应当会同相关部门建立健全多方参与的学校体育安全风险管理机制，
会同办理
-/
def check_96e70077625b_22 : Rule := ⟨.joint, "市和县（市、区）教育主管部门", "会同相关部门", "建立健全多方参与的学校体育安全风险管理机制"⟩
theorem rule_96e70077625b_22 (e : Evidence) :
    review check_96e70077625b_22 e = .complete ↔ fulfilled check_96e70077625b_22 e :=
  complete_iff check_96e70077625b_22 e
example : tests check_96e70077625b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第二十七条（节选）　市和县（市、区）体育主管部门应当会同本级财政、人力资源和社会保障等部门加强对退役运动员的职业技能培训和社会保障，
会同办理
-/
def check_96e70077625b_27 : Rule := ⟨.joint, "市和县（市、区）体育主管部门", "会同本级财政、人力资源和社会保障等部门", "加强对退役运动员的职业技能培训和社会保障"⟩
theorem rule_96e70077625b_27 (e : Evidence) :
    review check_96e70077625b_27 e = .complete ↔ fulfilled check_96e70077625b_27 e :=
  complete_iff check_96e70077625b_27 e
example : tests check_96e70077625b_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第三十三条（节选）　市和县（市、区）体育主管部门应当会同本级经信、公安、交通运输、卫生健康、应急管理、消防救援等部门建立体育赛事综合服务机制、应急处置机制，
会同办理
-/
def check_96e70077625b_33 : Rule := ⟨.joint, "市和县（市、区）体育主管部门", "会同本级经信、公安、交通运输、卫生健康、应急管理、消防救援等部门", "建立体育赛事综合服务机制、应急处置机制"⟩
theorem rule_96e70077625b_33 (e : Evidence) :
    review check_96e70077625b_33 e = .complete ↔ fulfilled check_96e70077625b_33 e :=
  complete_iff check_96e70077625b_33 e
example : tests check_96e70077625b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第二十二条（节选）　市和县（市、区）旅游主管部门应当定期发布旅游业融合发展项目建设机会清单，
周期办理
-/
def check_81eb5e09953f_22 : Rule := ⟨.period, "市和县（市、区）旅游主管部门", "定期", "发布旅游业融合发展项目建设机会清单"⟩
theorem rule_81eb5e09953f_22 (e : Evidence) :
    review check_81eb5e09953f_22 e = .complete ↔ fulfilled check_81eb5e09953f_22 e :=
  complete_iff check_81eb5e09953f_22 e
example : tests check_81eb5e09953f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第十六条（节选）　城市管理部门主导建设的公厕应当免费提供擦手纸、厕纸、洗手液。
免费办理
-/
def check_a88d2e34a41d_16 : Rule := ⟨.free, "城市管理部门主导建设的公厕", "免费", "提供擦手纸、厕纸、洗手液"⟩
theorem rule_a88d2e34a41d_16 (e : Evidence) :
    review check_a88d2e34a41d_16 e = .complete ↔ fulfilled check_a88d2e34a41d_16 e :=
  complete_iff check_a88d2e34a41d_16 e
example : tests check_a88d2e34a41d_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第三十六条（节选）　对进入本市公办、公益性养老机构工作三年以上的普通高校或者职业院校的毕业生，以及在本市同一养老机构连续工作三年以上的护理人员，市和区（市）县人民政府应当按照有关规定给予奖励和补贴。
依指定依据办理
-/
def check_f429f881d0e9_36 : Rule := ⟨.basis, "对进入本市公办、公益性养老机构工作三年以上的普通高校或者职业院校的毕业生，以及在本市同一养老机构连续工作三年以上的护理人员，市和区（市）县人民政府", "按照有关规定", "给予奖励和补贴"⟩
theorem rule_f429f881d0e9_36 (e : Evidence) :
    review check_f429f881d0e9_36 e = .complete ↔ fulfilled check_f429f881d0e9_36 e :=
  complete_iff check_f429f881d0e9_36 e
example : tests check_f429f881d0e9_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第十一条（节选）　市房产、规划主管部门应当定期组织开展历史建筑和历史文化街区资源的普查工作。
周期办理
-/
def check_25e98c4a04dc_11 : Rule := ⟨.period, "市房产、规划主管部门", "定期", "组织开展历史建筑和历史文化街区资源的普查工作"⟩
theorem rule_25e98c4a04dc_11 (e : Evidence) :
    review check_25e98c4a04dc_11 e = .complete ↔ fulfilled check_25e98c4a04dc_11 e :=
  complete_iff check_25e98c4a04dc_11 e
example : tests check_25e98c4a04dc_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第三十四条（节选）　因历史建筑保护需要，对居民进行腾迁、对房屋实施征收、置换的，应当按照相关法律法规规定予以补偿。
依指定依据办理
-/
def check_25e98c4a04dc_34 : Rule := ⟨.basis, "因历史建筑保护需要，对居民进行腾迁、对房屋实施征收、置换的，", "按照相关法律法规规定", "予以补偿"⟩
theorem rule_25e98c4a04dc_34 (e : Evidence) :
    review check_25e98c4a04dc_34 e = .complete ↔ fulfilled check_25e98c4a04dc_34 e :=
  complete_iff check_25e98c4a04dc_34 e
example : tests check_25e98c4a04dc_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第十五条（节选）　古树名木主管部门应当定期组织专业技术人员或者通过购买服务的方式对古树名木进行专业养护。
周期办理
-/
def check_986f4c53a5f9_15 : Rule := ⟨.period, "古树名木主管部门", "定期", "组织专业技术人员或者通过购买服务的方式对古树名木进行专业养护"⟩
theorem rule_986f4c53a5f9_15 (e : Evidence) :
    review check_986f4c53a5f9_15 e = .complete ↔ fulfilled check_986f4c53a5f9_15 e :=
  complete_iff check_986f4c53a5f9_15 e
example : tests check_986f4c53a5f9_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第九条（节选）　园林绿化主管部门应当会同规划和自然资源主管部门建立绿地系统规划定期评估机制，
会同办理
-/
def check_09c8087cfe6e_9 : Rule := ⟨.joint, "园林绿化主管部门", "会同规划和自然资源主管部门", "建立绿地系统规划定期评估机制"⟩
theorem rule_09c8087cfe6e_9 (e : Evidence) :
    review check_09c8087cfe6e_9 e = .complete ↔ fulfilled check_09c8087cfe6e_9 e :=
  complete_iff check_09c8087cfe6e_9 e
example : tests check_09c8087cfe6e_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第二十条（节选）　园林绿化主管部门或者其委托的质量安全监督机构应当按照有关规定对竣工后的园林绿化工程进行质量监督，
依指定依据办理
-/
def check_09c8087cfe6e_20 : Rule := ⟨.basis, "园林绿化主管部门或者其委托的质量安全监督机构", "按照有关规定", "对竣工后的园林绿化工程进行质量监督"⟩
theorem rule_09c8087cfe6e_20 (e : Evidence) :
    review check_09c8087cfe6e_20 e = .complete ↔ fulfilled check_09c8087cfe6e_20 e :=
  complete_iff check_09c8087cfe6e_20 e
example : tests check_09c8087cfe6e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第二十五条（节选）　地下空间建设项目施工过程中，建设单位发现有未查明的地下管线或者因施工造成地下管线损坏的，应当及时消除安全隐患，
及时办理
-/
def check_0b453f2f8185_25 : Rule := ⟨.time, "地下空间建设项目施工过程中，建设单位发现有未查明的地下管线或者因施工造成地下管线损坏的，", "及时", "消除安全隐患"⟩
theorem rule_0b453f2f8185_25 (e : Evidence) :
    review check_0b453f2f8185_25 e = .complete ↔ fulfilled check_0b453f2f8185_25 e :=
  complete_iff check_0b453f2f8185_25 e
example : tests check_0b453f2f8185_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第二十九条（节选）　地下空间建设项目完工后，建设单位应当及时组织竣工验收，
及时办理
-/
def check_0b453f2f8185_29 : Rule := ⟨.time, "地下空间建设项目完工后，建设单位", "及时", "组织竣工验收"⟩
theorem rule_0b453f2f8185_29 (e : Evidence) :
    review check_0b453f2f8185_29 e = .complete ↔ fulfilled check_0b453f2f8185_29 e :=
  complete_iff check_0b453f2f8185_29 e
example : tests check_0b453f2f8185_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第七条（节选）　编制城市总体规划、区（市）县人民政府所在地镇的总体规划、镇（乡）总体规划应当按照国家有关法律、法规的规定进行环境影响评价。
依指定依据办理
-/
def check_e8fa2328d344_7 : Rule := ⟨.basis, "编制城市总体规划、区（市）县人民政府所在地镇的总体规划、镇（乡）总体规划", "按照国家有关法律、法规的规定", "进行环境影响评价"⟩
theorem rule_e8fa2328d344_7 (e : Evidence) :
    review check_e8fa2328d344_7 e = .complete ↔ fulfilled check_e8fa2328d344_7 e :=
  complete_iff check_e8fa2328d344_7 e
example : tests check_e8fa2328d344_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第五十一条（节选）　建设单位或者个人向城乡规划主管部门申请规划许可，应当如实提交有关材料、反映真实情况，
如实提供
-/
def check_e8fa2328d344_51 : Rule := ⟨.truthful, "建设单位或者个人向城乡规划主管部门申请规划许可，", "如实", "提交有关材料、反映真实情况"⟩
theorem rule_e8fa2328d344_51 (e : Evidence) :
    review check_e8fa2328d344_51 e = .complete ↔ fulfilled check_e8fa2328d344_51 e :=
  complete_iff check_e8fa2328d344_51 e
example : tests check_e8fa2328d344_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第十二条（节选）　公安机关交通管理部门应当会同城市公共交通主管部门根据道路条件、实际交通需求和城市公共汽车客运流量等，
会同办理
-/
def check_dcffcea8d02f_12 : Rule := ⟨.joint, "公安机关交通管理部门", "会同城市公共交通主管部门", "根据道路条件、实际交通需求和城市公共汽车客运流量等"⟩
theorem rule_dcffcea8d02f_12 (e : Evidence) :
    review check_dcffcea8d02f_12 e = .complete ↔ fulfilled check_dcffcea8d02f_12 e :=
  complete_iff check_dcffcea8d02f_12 e
example : tests check_dcffcea8d02f_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第十二条（节选）　市人民政府有关部门应当会同规划主管部门编制城市绿线、城市蓝线、城市紫线专项规划，
会同办理
-/
def check_9bd4cf5abcf3_12 : Rule := ⟨.joint, "市人民政府有关部门", "会同规划主管部门", "编制城市绿线、城市蓝线、城市紫线专项规划"⟩
theorem rule_9bd4cf5abcf3_12 (e : Evidence) :
    review check_9bd4cf5abcf3_12 e = .complete ↔ fulfilled check_9bd4cf5abcf3_12 e :=
  complete_iff check_9bd4cf5abcf3_12 e
example : tests check_9bd4cf5abcf3_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第十九条（节选）　县（市、区）人民政府城市更新部门应当会同发展改革、财政、规划和自然资源等部门对项目实施方案进行联合审查，
会同办理
-/
def check_8b551e7085db_19 : Rule := ⟨.joint, "县（市、区）人民政府城市更新部门", "会同发展改革、财政、规划和自然资源等部门", "对项目实施方案进行联合审查"⟩
theorem rule_8b551e7085db_19 (e : Evidence) :
    review check_8b551e7085db_19 e = .complete ↔ fulfilled check_8b551e7085db_19 e :=
  complete_iff check_8b551e7085db_19 e
example : tests check_8b551e7085db_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第二十六条（节选）　发生自然灾害、事故灾难等危及城市照明设施安全运行的，城市照明设施维护主体应当及时启动应急预案、采取应急措施。
及时办理
-/
def check_3c7f56a488ab_26 : Rule := ⟨.time, "发生自然灾害、事故灾难等危及城市照明设施安全运行的，城市照明设施维护主体", "及时", "启动应急预案、采取应急措施"⟩
theorem rule_3c7f56a488ab_26 (e : Evidence) :
    review check_3c7f56a488ab_26 e = .complete ↔ fulfilled check_3c7f56a488ab_26 e :=
  complete_iff check_3c7f56a488ab_26 e
example : tests check_3c7f56a488ab_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第十四条（节选）　城市管理综合行政执法部门查处综合行政执法事项范围内的违法行为，发现案件不属于本部门管辖的，应当及时移送有管辖权的城市管理综合行政执法部门。
及时办理
-/
def check_0828bd8d83dc_14 : Rule := ⟨.time, "城市管理综合行政执法部门查处综合行政执法事项范围内的违法行为，发现案件不属于本部门管辖的，", "及时", "移送有管辖权的城市管理综合行政执法部门"⟩
theorem rule_0828bd8d83dc_14 (e : Evidence) :
    review check_0828bd8d83dc_14 e = .complete ↔ fulfilled check_0828bd8d83dc_14 e :=
  complete_iff check_0828bd8d83dc_14 e
example : tests check_0828bd8d83dc_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第二十九条（节选）　在案件移送前，移送部门对发现的违法行为应当及时收集、固定证据，
及时办理
-/
def check_0828bd8d83dc_29 : Rule := ⟨.time, "在案件移送前，移送部门对发现的违法行为", "及时", "收集、固定证据"⟩
theorem rule_0828bd8d83dc_29 (e : Evidence) :
    review check_0828bd8d83dc_29 e = .complete ↔ fulfilled check_0828bd8d83dc_29 e :=
  complete_iff check_0828bd8d83dc_29 e
example : tests check_0828bd8d83dc_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第三十五条（节选）　城市轨道交通运营单位应当定期对广告设施进行安全检查。
周期办理
-/
def check_41d7b33bcc53_35 : Rule := ⟨.period, "城市轨道交通运营单位", "定期", "对广告设施进行安全检查"⟩
theorem rule_41d7b33bcc53_35 (e : Evidence) :
    review check_41d7b33bcc53_35 e = .complete ↔ fulfilled check_41d7b33bcc53_35 e :=
  complete_iff check_41d7b33bcc53_35 e
example : tests check_41d7b33bcc53_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd
原文节选
第七条（节选）　有关机关或者单位接到主管机关通知后，应当立即同申请集会、游行、示威负责人协商解决有关问题，
立即办理
-/
def check_d86a13c6cdcb_7 : Rule := ⟨.time, "有关机关或者单位接到主管机关通知后，", "立即", "同申请集会、游行、示威负责人协商解决有关问题"⟩
theorem rule_d86a13c6cdcb_7 (e : Evidence) :
    review check_d86a13c6cdcb_7 e = .complete ↔ fulfilled check_d86a13c6cdcb_7 e :=
  complete_iff check_d86a13c6cdcb_7 e
example : tests check_d86a13c6cdcb_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第十八条（节选）　市和区(市)县人力资源社会保障部门应当定期开展对适龄劳动者就业、失业状况调查，
周期办理
-/
def check_b038cac912cf_18 : Rule := ⟨.period, "市和区(市)县人力资源社会保障部门", "定期", "开展对适龄劳动者就业、失业状况调查"⟩
theorem rule_b038cac912cf_18 (e : Evidence) :
    review check_b038cac912cf_18 e = .complete ↔ fulfilled check_b038cac912cf_18 e :=
  complete_iff check_b038cac912cf_18 e
example : tests check_b038cac912cf_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第二十条（节选）　市和区(市)县人民政府应当定期开展城乡劳动者就业及失业、就业意愿等情况的普查或者抽样调查，
周期办理
-/
def check_b038cac912cf_20 : Rule := ⟨.period, "市和区(市)县人民政府", "定期", "开展城乡劳动者就业及失业、就业意愿等情况的普查或者抽样调查"⟩
theorem rule_b038cac912cf_20 (e : Evidence) :
    review check_b038cac912cf_20 e = .complete ↔ fulfilled check_b038cac912cf_20 e :=
  complete_iff check_b038cac912cf_20 e
example : tests check_b038cac912cf_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第四十二条（节选）　在城市道路、桥涵、下穿隧道内发生交通事故，对城市道路、桥涵、下穿隧道及其附属设施造成损坏的，公安机关应当及时通知管理维护机构派员到现场协助处理。
及时办理
-/
def check_9d62371b0773_42 : Rule := ⟨.time, "在城市道路、桥涵、下穿隧道内发生交通事故，对城市道路、桥涵、下穿隧道及其附属设施造成损坏的，公安机关", "及时", "通知管理维护机构派员到现场协助处理"⟩
theorem rule_9d62371b0773_42 (e : Evidence) :
    review check_9d62371b0773_42 e = .complete ↔ fulfilled check_9d62371b0773_42 e :=
  complete_iff check_9d62371b0773_42 e
example : tests check_9d62371b0773_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第五十四条（节选）　对影响城市道路照明设施的树木，市政工程设施管理维护机构应当及时通知园林绿化主管部门处理。
及时办理
-/
def check_9d62371b0773_54 : Rule := ⟨.time, "对影响城市道路照明设施的树木，市政工程设施管理维护机构", "及时", "通知园林绿化主管部门处理"⟩
theorem rule_9d62371b0773_54 (e : Evidence) :
    review check_9d62371b0773_54 e = .complete ↔ fulfilled check_9d62371b0773_54 e :=
  complete_iff check_9d62371b0773_54 e
example : tests check_9d62371b0773_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第三十八条（节选）　施工单位完成施工任务后，应当及时拆除施工临时设施，
及时办理
-/
def check_d299359a93b4_38 : Rule := ⟨.time, "施工单位完成施工任务后，", "及时", "拆除施工临时设施"⟩
theorem rule_d299359a93b4_38 (e : Evidence) :
    review check_d299359a93b4_38 e = .complete ↔ fulfilled check_d299359a93b4_38 e :=
  complete_iff check_d299359a93b4_38 e
example : tests check_d299359a93b4_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第三十三条（节选）　招牌残缺破损、污渍明显、缺笔少划的，设置人应当及时更换、修复。
及时办理
-/
def check_1d3a7abe210d_33 : Rule := ⟨.time, "招牌残缺破损、污渍明显、缺笔少划的，设置人", "及时", "更换、修复"⟩
theorem rule_1d3a7abe210d_33 (e : Evidence) :
    review check_1d3a7abe210d_33 e = .complete ↔ fulfilled check_1d3a7abe210d_33 e :=
  complete_iff check_1d3a7abe210d_33 e
example : tests check_1d3a7abe210d_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第二十七条（节选）　借用、调拨和交换馆藏文物，应当按照相关法律法规规定办理报批手续。
依指定依据办理
-/
def check_188a14e6b874_27 : Rule := ⟨.basis, "借用、调拨和交换馆藏文物，", "按照相关法律法规规定", "办理报批手续"⟩
theorem rule_188a14e6b874_27 (e : Evidence) :
    review check_188a14e6b874_27 e = .complete ↔ fulfilled check_188a14e6b874_27 e :=
  complete_iff check_188a14e6b874_27 e
example : tests check_188a14e6b874_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第四十五条（节选）　公安机关发现深夜未归的未成年人，应当及时查明情况，
及时办理
-/
def check_999769ae7558_45 : Rule := ⟨.time, "公安机关发现深夜未归的未成年人，", "及时", "查明情况"⟩
theorem rule_999769ae7558_45 (e : Evidence) :
    review check_999769ae7558_45 e = .complete ↔ fulfilled check_999769ae7558_45 e :=
  complete_iff check_999769ae7558_45 e
example : tests check_999769ae7558_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第二十三条（节选）　机动车停车场经营者、停车信息服务企业应当按照相关法律法规规定履行数据安全保护义务，
依指定依据办理
-/
def check_7ec8d810156a_23 : Rule := ⟨.basis, "机动车停车场经营者、停车信息服务企业", "按照相关法律法规规定", "履行数据安全保护义务"⟩
theorem rule_7ec8d810156a_23 (e : Evidence) :
    review check_7ec8d810156a_23 e = .complete ↔ fulfilled check_7ec8d810156a_23 e :=
  complete_iff check_7ec8d810156a_23 e
example : tests check_7ec8d810156a_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第三十六条（节选）　重大节假日、重大赛事和活动结束后应当立即自行撤除，
立即办理
-/
def check_7ec8d810156a_36 : Rule := ⟨.time, "重大节假日、重大赛事和活动结束后", "立即", "自行撤除"⟩
theorem rule_7ec8d810156a_36 (e : Evidence) :
    review check_7ec8d810156a_36 e = .complete ↔ fulfilled check_7ec8d810156a_36 e :=
  complete_iff check_7ec8d810156a_36 e
example : tests check_7ec8d810156a_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第四十三条（节选）　道路临时停车泊位经营管理者负责道路临时停车泊位收费管理，应当每年将道路临时停车泊位使用费收取情况向社会公开；
逐年办理
-/
def check_7ec8d810156a_43 : Rule := ⟨.period, "道路临时停车泊位经营管理者负责道路临时停车泊位收费管理，", "每年", "将道路临时停车泊位使用费收取情况向社会公开"⟩
theorem rule_7ec8d810156a_43 (e : Evidence) :
    review check_7ec8d810156a_43 e = .complete ↔ fulfilled check_7ec8d810156a_43 e :=
  complete_iff check_7ec8d810156a_43 e
example : tests check_7ec8d810156a_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第四条（节选）　镇人民政府、街道办事处应当依照相关法律、法规等规定履行相应的消防工作职责。
依指定依据办理
-/
def check_1fe73089caaf_4 : Rule := ⟨.basis, "镇人民政府、街道办事处", "依照相关法律、法规等规定", "履行相应的消防工作职责"⟩
theorem rule_1fe73089caaf_4 (e : Evidence) :
    review check_1fe73089caaf_4 e = .complete ↔ fulfilled check_1fe73089caaf_4 e :=
  complete_iff check_1fe73089caaf_4 e
example : tests check_1fe73089caaf_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第十七条（节选）　市和县（市、区）人民政府消防救援部门开展消防监督检查时，发现未依法办理建设工程消防设计审查、消防验收或者备案手续的，应当及时告知住建主管部门。
及时办理
-/
def check_1fe73089caaf_17 : Rule := ⟨.time, "市和县（市、区）人民政府消防救援部门开展消防监督检查时，发现未依法办理建设工程消防设计审查、消防验收或者备案手续的，", "及时", "告知住建主管部门"⟩
theorem rule_1fe73089caaf_17 (e : Evidence) :
    review check_1fe73089caaf_17 e = .complete ↔ fulfilled check_1fe73089caaf_17 e :=
  complete_iff check_1fe73089caaf_17 e
example : tests check_1fe73089caaf_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第五条（节选）　市和区（市）县烟草专卖行政主管部门应当会同有关部门加强吸烟危害健康的宣传教育，
会同办理
-/
def check_ccabcc784b16_5 : Rule := ⟨.joint, "市和区（市）县烟草专卖行政主管部门", "会同有关部门", "加强吸烟危害健康的宣传教育"⟩
theorem rule_ccabcc784b16_5 (e : Evidence) :
    review check_ccabcc784b16_5 e = .complete ↔ fulfilled check_ccabcc784b16_5 e :=
  complete_iff check_ccabcc784b16_5 e
example : tests check_ccabcc784b16_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第二十九条（节选）　燃气设施应当定期巡查、维护、更新。
周期办理
-/
def check_4188d2d5268c_29 : Rule := ⟨.period, "燃气设施", "定期", "巡查、维护、更新"⟩
theorem rule_4188d2d5268c_29 (e : Evidence) :
    review check_4188d2d5268c_29 e = .complete ↔ fulfilled check_4188d2d5268c_29 e :=
  complete_iff check_4188d2d5268c_29 e
example : tests check_4188d2d5268c_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第四十条（节选）　燃气管理部门应当会同有关部门对计划用气、节约用气实施管理，
会同办理
-/
def check_4188d2d5268c_40 : Rule := ⟨.joint, "燃气管理部门", "会同有关部门", "对计划用气、节约用气实施管理"⟩
theorem rule_4188d2d5268c_40 (e : Evidence) :
    review check_4188d2d5268c_40 e = .complete ↔ fulfilled check_4188d2d5268c_40 e :=
  complete_iff check_4188d2d5268c_40 e
example : tests check_4188d2d5268c_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第三十一条（节选）　业主大会会议未能作出决定的，或者业主就会议议题内容等存在重大意见分歧的，业主委员会应当及时向镇人民政府、街道办事处报告。
及时办理
-/
def check_82d30cd49249_31 : Rule := ⟨.time, "业主大会会议未能作出决定的，或者业主就会议议题内容等存在重大意见分歧的，业主委员会", "及时", "向镇人民政府、街道办事处报告"⟩
theorem rule_82d30cd49249_31 (e : Evidence) :
    review check_82d30cd49249_31 e = .complete ↔ fulfilled check_82d30cd49249_31 e :=
  complete_iff check_82d30cd49249_31 e
example : tests check_82d30cd49249_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第五十一条（节选）　物业服务人应当按照有关规定向市或者区（市）县住建主管部门定期报送和更新真实、完整、准确的信用信息、统计报表、物业服务项目负责人以及主要管理人员名册等相关信息。
依指定依据办理
-/
def check_82d30cd49249_51 : Rule := ⟨.basis, "物业服务人", "按照有关规定", "向市或者区（市）县住建主管部门定期报送和更新真实、完整、准确的信用信息、统计报表、物业服务项目负责人以及主要管理人员名册等相关信息"⟩
theorem rule_82d30cd49249_51 (e : Evidence) :
    review check_82d30cd49249_51 e = .complete ↔ fulfilled check_82d30cd49249_51 e :=
  complete_iff check_82d30cd49249_51 e
example : tests check_82d30cd49249_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第七十一条（节选）　制止无效的，应当及时向相关部门、镇人民政府、街道办事处报告，
及时办理
-/
def check_82d30cd49249_71 : Rule := ⟨.time, "制止无效的，", "及时", "向相关部门、镇人民政府、街道办事处报告"⟩
theorem rule_82d30cd49249_71 (e : Evidence) :
    review check_82d30cd49249_71 e = .complete ↔ fulfilled check_82d30cd49249_71 e :=
  complete_iff check_82d30cd49249_71 e
example : tests check_82d30cd49249_71 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第二十四条（节选）　未经规划许可或者违反规划许可进行违法建设的，所在地镇（乡）人民政府、街道办事处应当及时予以劝阻，
及时办理
-/
def check_ab30fc61aa5b_24 : Rule := ⟨.time, "未经规划许可或者违反规划许可进行违法建设的，所在地镇（乡）人民政府、街道办事处", "及时", "予以劝阻"⟩
theorem rule_ab30fc61aa5b_24 (e : Evidence) :
    review check_ab30fc61aa5b_24 e = .complete ↔ fulfilled check_ab30fc61aa5b_24 e :=
  complete_iff check_ab30fc61aa5b_24 e
example : tests check_ab30fc61aa5b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第二十二条（节选）　120救护车救护途中遇道路交通拥堵等特殊情况的，社会急救医疗人员应当立即向社会急救医疗指挥机构报告，
立即办理
-/
def check_584a32c36a02_22 : Rule := ⟨.time, "120救护车救护途中遇道路交通拥堵等特殊情况的，社会急救医疗人员", "立即", "向社会急救医疗指挥机构报告"⟩
theorem rule_584a32c36a02_22 (e : Evidence) :
    review check_584a32c36a02_22 e = .complete ↔ fulfilled check_584a32c36a02_22 e :=
  complete_iff check_584a32c36a02_22 e
example : tests check_584a32c36a02_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第二十六条（节选）　110、119、122等应急系统接警时，得知有急危重症患者的，应当及时通知社会急救医疗指挥机构。
及时办理
-/
def check_584a32c36a02_26 : Rule := ⟨.time, "110、119、122等应急系统接警时，得知有急危重症患者的，", "及时", "通知社会急救医疗指挥机构"⟩
theorem rule_584a32c36a02_26 (e : Evidence) :
    review check_584a32c36a02_26 e = .complete ↔ fulfilled check_584a32c36a02_26 e :=
  complete_iff check_584a32c36a02_26 e
example : tests check_584a32c36a02_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第二十二条（节选）　供水企业应当定期向水行政主管部门提供用户的准确用水水量。
周期办理
-/
def check_62f076ed3d17_22 : Rule := ⟨.period, "供水企业", "定期", "向水行政主管部门提供用户的准确用水水量"⟩
theorem rule_62f076ed3d17_22 (e : Evidence) :
    review check_62f076ed3d17_22 e = .complete ↔ fulfilled check_62f076ed3d17_22 e :=
  complete_iff check_62f076ed3d17_22 e
example : tests check_62f076ed3d17_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第十四条（节选）　违法建设引发或者可能引发危害社会公共安全等突发事件的，查处机关应当立即采取应急措施，
立即办理
-/
def check_f71d83d87f9e_14 : Rule := ⟨.time, "违法建设引发或者可能引发危害社会公共安全等突发事件的，查处机关", "立即", "采取应急措施"⟩
theorem rule_f71d83d87f9e_14 (e : Evidence) :
    review check_f71d83d87f9e_14 e = .complete ↔ fulfilled check_f71d83d87f9e_14 e :=
  complete_iff check_f71d83d87f9e_14 e
example : tests check_f71d83d87f9e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第二十九条（节选）　查处机关应当及时将当事人拒不自行拆除违法建设的信息、物业服务企业或者其他管理人不履行协助查处义务的信息纳入信用管理，
及时办理
-/
def check_f71d83d87f9e_29 : Rule := ⟨.time, "查处机关", "及时", "将当事人拒不自行拆除违法建设的信息、物业服务企业或者其他管理人不履行协助查处义务的信息纳入信用管理"⟩
theorem rule_f71d83d87f9e_29 (e : Evidence) :
    review check_f71d83d87f9e_29 e = .complete ↔ fulfilled check_f71d83d87f9e_29 e :=
  complete_iff check_f71d83d87f9e_29 e
example : tests check_f71d83d87f9e_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第十一条（节选）　岷江紫坪铺水库是本市主要河流水源，应当按照国家和四川省有关规定加强保护。
依指定依据办理
-/
def check_316db6803b46_11 : Rule := ⟨.basis, "岷江紫坪铺水库是本市主要河流水源，", "按照国家和四川省有关规定", "加强保护"⟩
theorem rule_316db6803b46_11 (e : Evidence) :
    review check_316db6803b46_11 e = .complete ↔ fulfilled check_316db6803b46_11 e :=
  complete_iff check_316db6803b46_11 e
example : tests check_316db6803b46_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第六条（节选）　有关主管部门应当及时受理举报并依法处理。
及时办理
-/
def check_e581c3678186_6 : Rule := ⟨.time, "有关主管部门", "及时", "受理举报并依法处理"⟩
theorem rule_e581c3678186_6 (e : Evidence) :
    review check_e581c3678186_6 e = .complete ↔ fulfilled check_e581c3678186_6 e :=
  complete_iff check_e581c3678186_6 e
example : tests check_e581c3678186_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
