import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第六十三条（节选）　可能发生水污染事故的企业事业单位，应当按照国家和本市有关规定制定应急预案，
依指定依据办理
-/
def check_6796228f520e_63 : Rule := ⟨.basis, "可能发生水污染事故的企业事业单位，", "按照国家和本市有关规定", "制定应急预案"⟩
theorem rule_6796228f520e_63 (e : Evidence) :
    review check_6796228f520e_63 e = .complete ↔ fulfilled check_6796228f520e_63 e :=
  complete_iff check_6796228f520e_63 e
example : tests check_6796228f520e_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第六十四条（节选）　企业事业单位发生或者可能发生水污染事故时，应当立即启动应急预案，
立即办理
-/
def check_6796228f520e_64 : Rule := ⟨.time, "企业事业单位发生或者可能发生水污染事故时，", "立即", "启动应急预案"⟩
theorem rule_6796228f520e_64 (e : Evidence) :
    review check_6796228f520e_64 e = .complete ↔ fulfilled check_6796228f520e_64 e :=
  complete_iff check_6796228f520e_64 e
example : tests check_6796228f520e_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第二十一条（节选）　山区河道易于发生山体滑坡、崩岸、泥石流等灾害的河段，水行政主管部门应当会同地质等管理部门加强监测。
会同办理
-/
def check_f3f9cd133403_21 : Rule := ⟨.joint, "山区河道易于发生山体滑坡、崩岸、泥石流等灾害的河段，水行政主管部门", "会同地质等管理部门", "加强监测"⟩
theorem rule_f3f9cd133403_21 (e : Evidence) :
    review check_f3f9cd133403_21 e = .complete ↔ fulfilled check_f3f9cd133403_21 e :=
  complete_iff check_f3f9cd133403_21 e
example : tests check_f3f9cd133403_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第十八条（节选）　客船、游船的经营者应当如实登记出海旅客、游客的身份信息，
如实提供
-/
def check_93b9635b56c0_18 : Rule := ⟨.truthful, "客船、游船的经营者", "如实", "登记出海旅客、游客的身份信息"⟩
theorem rule_93b9635b56c0_18 (e : Evidence) :
    review check_93b9635b56c0_18 e = .complete ↔ fulfilled check_93b9635b56c0_18 e :=
  complete_iff check_93b9635b56c0_18 e
example : tests check_93b9635b56c0_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第二十一条（节选）　船舶发生失踪、被盗、被劫持、沉没、毁损等情况，船舶所有人或者船长应当立即向公安边防部门报告。
立即办理
-/
def check_93b9635b56c0_21 : Rule := ⟨.time, "船舶发生失踪、被盗、被劫持、沉没、毁损等情况，船舶所有人或者船长", "立即", "向公安边防部门报告"⟩
theorem rule_93b9635b56c0_21 (e : Evidence) :
    review check_93b9635b56c0_21 e = .complete ↔ fulfilled check_93b9635b56c0_21 e :=
  complete_iff check_93b9635b56c0_21 e
example : tests check_93b9635b56c0_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第三十三条（节选）　司法行政部门、法律援助机构应当定期向社会公布法律援助资金使用、案件办理、质量考核结果等情况，
周期办理
-/
def check_8a4910fa2c92_33 : Rule := ⟨.period, "司法行政部门、法律援助机构", "定期", "向社会公布法律援助资金使用、案件办理、质量考核结果等情况"⟩
theorem rule_8a4910fa2c92_33 (e : Evidence) :
    review check_8a4910fa2c92_33 e = .complete ↔ fulfilled check_8a4910fa2c92_33 e :=
  complete_iff check_8a4910fa2c92_33 e
example : tests check_8a4910fa2c92_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第十三条（节选）　行政执法机关应当定期组织行政执法人员进行法律知识培训考试。
周期办理
-/
def check_aac27703cae1_13 : Rule := ⟨.period, "行政执法机关", "定期", "组织行政执法人员进行法律知识培训考试"⟩
theorem rule_aac27703cae1_13 (e : Evidence) :
    review check_aac27703cae1_13 e = .complete ↔ fulfilled check_aac27703cae1_13 e :=
  complete_iff check_aac27703cae1_13 e
example : tests check_aac27703cae1_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第二十条（节选）　在本市从事测绘活动的单位，应当按照国家有关规定使用经计量检定合格的测绘仪器和设备。
依指定依据办理
-/
def check_fdd73ddfb5d6_20 : Rule := ⟨.basis, "在本市从事测绘活动的单位，", "按照国家有关规定", "使用经计量检定合格的测绘仪器和设备"⟩
theorem rule_fdd73ddfb5d6_20 (e : Evidence) :
    review check_fdd73ddfb5d6_20 e = .complete ↔ fulfilled check_fdd73ddfb5d6_20 e :=
  complete_iff check_fdd73ddfb5d6_20 e
example : tests check_fdd73ddfb5d6_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第三十一条（节选）　有关部门和单位应当按照国家和本市有关规定向公益性地图编制单位提供编制所需的相关更新资料。
依指定依据办理
-/
def check_fdd73ddfb5d6_31 : Rule := ⟨.basis, "有关部门和单位", "按照国家和本市有关规定", "向公益性地图编制单位提供编制所需的相关更新资料"⟩
theorem rule_fdd73ddfb5d6_31 (e : Evidence) :
    review check_fdd73ddfb5d6_31 e = .complete ↔ fulfilled check_fdd73ddfb5d6_31 e :=
  complete_iff check_fdd73ddfb5d6_31 e
example : tests check_fdd73ddfb5d6_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第三十九条（节选）　规划资源部门接到举报后应当及时依法处理。
及时办理
-/
def check_fdd73ddfb5d6_39 : Rule := ⟨.time, "规划资源部门接到举报后", "及时", "依法处理"⟩
theorem rule_fdd73ddfb5d6_39 (e : Evidence) :
    review check_fdd73ddfb5d6_39 e = .complete ↔ fulfilled check_fdd73ddfb5d6_39 e :=
  complete_iff check_fdd73ddfb5d6_39 e
example : tests check_fdd73ddfb5d6_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第二十二条（节选）　因公共利益、国家安全需要，提前收回海域使用权的，应当按照国家和本市有关规定对海域使用权人给予补偿。
依指定依据办理
-/
def check_8d1b01266d62_22 : Rule := ⟨.basis, "因公共利益、国家安全需要，提前收回海域使用权的，", "按照国家和本市有关规定", "对海域使用权人给予补偿"⟩
theorem rule_8d1b01266d62_22 (e : Evidence) :
    review check_8d1b01266d62_22 e = .complete ↔ fulfilled check_8d1b01266d62_22 e :=
  complete_iff check_8d1b01266d62_22 e
example : tests check_8d1b01266d62_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第二十九条（节选）　依法取得海域使用权的单位和个人，应当按照国家和本市有关规定缴纳海域使用金。
依指定依据办理
-/
def check_8d1b01266d62_29 : Rule := ⟨.basis, "依法取得海域使用权的单位和个人，", "按照国家和本市有关规定", "缴纳海域使用金"⟩
theorem rule_8d1b01266d62_29 (e : Evidence) :
    review check_8d1b01266d62_29 e = .complete ↔ fulfilled check_8d1b01266d62_29 e :=
  complete_iff check_8d1b01266d62_29 e
example : tests check_8d1b01266d62_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第九条（节选）　经营者发现提供的商品或者服务存在可能造成消费者人身、财产安全危害的缺陷，应当立即停止提供商品或者服务，
立即办理
-/
def check_25aa9dd86caf_9 : Rule := ⟨.time, "经营者发现提供的商品或者服务存在可能造成消费者人身、财产安全危害的缺陷，", "立即", "停止提供商品或者服务"⟩
theorem rule_25aa9dd86caf_9 (e : Evidence) :
    review check_25aa9dd86caf_9 e = .complete ↔ fulfilled check_25aa9dd86caf_9 e :=
  complete_iff check_25aa9dd86caf_9 e
example : tests check_25aa9dd86caf_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第二十八条（节选）　职业介绍、婚姻介绍和房屋买卖租赁、出国留学、出国劳务等中介服务的经营者，应当如实发布广告，
如实提供
-/
def check_25aa9dd86caf_28 : Rule := ⟨.truthful, "职业介绍、婚姻介绍和房屋买卖租赁、出国留学、出国劳务等中介服务的经营者，", "如实", "发布广告"⟩
theorem rule_25aa9dd86caf_28 (e : Evidence) :
    review check_25aa9dd86caf_28 e = .complete ↔ fulfilled check_25aa9dd86caf_28 e :=
  complete_iff check_25aa9dd86caf_28 e
example : tests check_25aa9dd86caf_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第八条（节选）　对在消防工作中有突出贡献的单位和个人，应当按照国家和本市有关规定给予表彰和奖励。
依指定依据办理
-/
def check_cc42897975d9_8 : Rule := ⟨.basis, "对在消防工作中有突出贡献的单位和个人，", "按照国家和本市有关规定", "给予表彰和奖励"⟩
theorem rule_cc42897975d9_8 (e : Evidence) :
    review check_cc42897975d9_8 e = .complete ↔ fulfilled check_cc42897975d9_8 e :=
  complete_iff check_cc42897975d9_8 e
example : tests check_cc42897975d9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第二十二条（节选）　按照国家工程建设消防技术标准配置火灾自动报警系统、固定灭火系统和防排烟系统等消防设施的单位，应当按照有关规定设置消防设施物联网系统，
依指定依据办理
-/
def check_cc42897975d9_22 : Rule := ⟨.basis, "按照国家工程建设消防技术标准配置火灾自动报警系统、固定灭火系统和防排烟系统等消防设施的单位，", "按照有关规定", "设置消防设施物联网系统"⟩
theorem rule_cc42897975d9_22 (e : Evidence) :
    review check_cc42897975d9_22 e = .complete ↔ fulfilled check_cc42897975d9_22 e :=
  complete_iff check_cc42897975d9_22 e
example : tests check_cc42897975d9_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第四十三条（节选）　单位专职消防队、志愿消防队应当定期进行灭火训练，
周期办理
-/
def check_cc42897975d9_43 : Rule := ⟨.period, "单位专职消防队、志愿消防队", "定期", "进行灭火训练"⟩
theorem rule_cc42897975d9_43 (e : Evidence) :
    review check_cc42897975d9_43 e = .complete ↔ fulfilled check_cc42897975d9_43 e :=
  complete_iff check_cc42897975d9_43 e
example : tests check_cc42897975d9_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第四十四条（节选）　消防队接到火警或者调派，必须立即赶赴火灾现场，
立即办理
-/
def check_cc42897975d9_44 : Rule := ⟨.time, "消防队接到火警或者调派，", "立即", "赶赴火灾现场"⟩
theorem rule_cc42897975d9_44 (e : Evidence) :
    review check_cc42897975d9_44 e = .complete ↔ fulfilled check_cc42897975d9_44 e :=
  complete_iff check_cc42897975d9_44 e
example : tests check_cc42897975d9_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第四十六条（节选）　对较大以上火灾事故整改措施落实情况，由消防救援机构会同有关部门进行评估，评估结果应当及时向社会公开。
及时办理
-/
def check_cc42897975d9_46 : Rule := ⟨.time, "对较大以上火灾事故整改措施落实情况，由消防救援机构会同有关部门进行评估，评估结果", "及时", "向社会公开"⟩
theorem rule_cc42897975d9_46 (e : Evidence) :
    review check_cc42897975d9_46 e = .complete ↔ fulfilled check_cc42897975d9_46 e :=
  complete_iff check_cc42897975d9_46 e
example : tests check_cc42897975d9_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第三十五条（节选）　医院、药店、饮食服务业等生产经营单位和个人，经营利用人工繁殖水生野生动植物子代及其产品的，必须依照国务院渔业行政主管部门的规定办理经营利用证。
依指定依据办理
-/
def check_d30e0f7c973c_35 : Rule := ⟨.basis, "医院、药店、饮食服务业等生产经营单位和个人，经营利用人工繁殖水生野生动植物子代及其产品的，", "依照国务院渔业行政主管部门的规定", "办理经营利用证"⟩
theorem rule_d30e0f7c973c_35 (e : Evidence) :
    review check_d30e0f7c973c_35 e = .complete ↔ fulfilled check_d30e0f7c973c_35 e :=
  complete_iff check_d30e0f7c973c_35 e
example : tests check_d30e0f7c973c_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第四十九条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营企业，
立即办理
-/
def check_df29656f29ec_49 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营企业"⟩
theorem rule_df29656f29ec_49 (e : Evidence) :
    review check_df29656f29ec_49 e = .complete ↔ fulfilled check_df29656f29ec_49 e :=
  complete_iff check_df29656f29ec_49 e
example : tests check_df29656f29ec_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第五十一条（节选）　燃气安全事故发生后，燃气经营企业应当立即启动本单位燃气安全事故应急预案，
立即办理
-/
def check_df29656f29ec_51 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营企业", "立即", "启动本单位燃气安全事故应急预案"⟩
theorem rule_df29656f29ec_51 (e : Evidence) :
    review check_df29656f29ec_51 e = .complete ↔ fulfilled check_df29656f29ec_51 e :=
  complete_iff check_df29656f29ec_51 e
example : tests check_df29656f29ec_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第二十六条（节选）　各单位应当定期组织本单位职工参加爱国卫生义务劳动。
周期办理
-/
def check_cdf1fbc5e57d_26 : Rule := ⟨.period, "各单位", "定期", "组织本单位职工参加爱国卫生义务劳动"⟩
theorem rule_cdf1fbc5e57d_26 (e : Evidence) :
    review check_cdf1fbc5e57d_26 e = .complete ↔ fulfilled check_cdf1fbc5e57d_26 e :=
  complete_iff check_cdf1fbc5e57d_26 e
example : tests check_cdf1fbc5e57d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第三十五条（节选）　市和区爱卫会办公室应当及时了解相关行政部门执行爱国卫生相关法律、法规的情况，
及时办理
-/
def check_cdf1fbc5e57d_35 : Rule := ⟨.time, "市和区爱卫会办公室", "及时", "了解相关行政部门执行爱国卫生相关法律、法规的情况"⟩
theorem rule_cdf1fbc5e57d_35 (e : Evidence) :
    review check_cdf1fbc5e57d_35 e = .complete ↔ fulfilled check_cdf1fbc5e57d_35 e :=
  complete_iff check_cdf1fbc5e57d_35 e
example : tests check_cdf1fbc5e57d_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第十二条（节选）　特种设备生产、经营、使用单位应当按照国家有关规定配备取得相应资格的人员，
依指定依据办理
-/
def check_d171608ee244_12 : Rule := ⟨.basis, "特种设备生产、经营、使用单位", "按照国家有关规定", "配备取得相应资格的人员"⟩
theorem rule_d171608ee244_12 (e : Evidence) :
    review check_d171608ee244_12 e = .complete ↔ fulfilled check_d171608ee244_12 e :=
  complete_iff check_d171608ee244_12 e
example : tests check_d171608ee244_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第十三条（节选）　因生产原因造成特种设备存在危及安全的同一性缺陷的，特种设备生产单位应当立即停止生产、停止交付，
立即办理
-/
def check_d171608ee244_13 : Rule := ⟨.time, "因生产原因造成特种设备存在危及安全的同一性缺陷的，特种设备生产单位", "立即", "停止生产、停止交付"⟩
theorem rule_d171608ee244_13 (e : Evidence) :
    review check_d171608ee244_13 e = .complete ↔ fulfilled check_d171608ee244_13 e :=
  complete_iff check_d171608ee244_13 e
example : tests check_d171608ee244_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第五十一条（节选）　特种设备安全监督管理部门接到涉及特种设备安全的举报或者投诉后，应当及时调查处理，
及时办理
-/
def check_d171608ee244_51 : Rule := ⟨.time, "特种设备安全监督管理部门接到涉及特种设备安全的举报或者投诉后，", "及时", "调查处理"⟩
theorem rule_d171608ee244_51 (e : Evidence) :
    review check_d171608ee244_51 e = .complete ↔ fulfilled check_d171608ee244_51 e :=
  complete_iff check_d171608ee244_51 e
example : tests check_d171608ee244_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第二十二条（节选）　实行排污许可管理的企业事业单位和其他生产经营者，应当按照国家和本市有关规定向所在地的区排污许可证核发机关申请核发排污许可证，
依指定依据办理
-/
def check_bff3b40f8659_22 : Rule := ⟨.basis, "实行排污许可管理的企业事业单位和其他生产经营者，", "按照国家和本市有关规定", "向所在地的区排污许可证核发机关申请核发排污许可证"⟩
theorem rule_bff3b40f8659_22 (e : Evidence) :
    review check_bff3b40f8659_22 e = .complete ↔ fulfilled check_bff3b40f8659_22 e :=
  complete_iff check_bff3b40f8659_22 e
example : tests check_bff3b40f8659_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第二十五条（节选）　市和区人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况，
逐年办理
-/
def check_bff3b40f8659_25 : Rule := ⟨.period, "市和区人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况"⟩
theorem rule_bff3b40f8659_25 (e : Evidence) :
    review check_bff3b40f8659_25 e = .complete ↔ fulfilled check_bff3b40f8659_25 e :=
  complete_iff check_bff3b40f8659_25 e
example : tests check_bff3b40f8659_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第五十条（节选）　排放污染物的企业事业单位和其他生产经营者，应当按照国家和本市有关规定设置规范化排污口，
依指定依据办理
-/
def check_bff3b40f8659_50 : Rule := ⟨.basis, "排放污染物的企业事业单位和其他生产经营者，", "按照国家和本市有关规定", "设置规范化排污口"⟩
theorem rule_bff3b40f8659_50 (e : Evidence) :
    review check_bff3b40f8659_50 e = .complete ↔ fulfilled check_bff3b40f8659_50 e :=
  complete_iff check_bff3b40f8659_50 e
example : tests check_bff3b40f8659_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第五十七条（节选）　产生危险废物的单位，应当按照国家有关规定制定危险废物管理计划，
依指定依据办理
-/
def check_bff3b40f8659_57 : Rule := ⟨.basis, "产生危险废物的单位，", "按照国家有关规定", "制定危险废物管理计划"⟩
theorem rule_bff3b40f8659_57 (e : Evidence) :
    review check_bff3b40f8659_57 e = .complete ↔ fulfilled check_bff3b40f8659_57 e :=
  complete_iff check_bff3b40f8659_57 e
example : tests check_bff3b40f8659_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第六十一条（节选）　企业事业单位造成或者可能造成突发环境事件时，应当立即启动应急预案，
立即办理
-/
def check_bff3b40f8659_61 : Rule := ⟨.time, "企业事业单位造成或者可能造成突发环境事件时，", "立即", "启动应急预案"⟩
theorem rule_bff3b40f8659_61 (e : Evidence) :
    review check_bff3b40f8659_61 e = .complete ↔ fulfilled check_bff3b40f8659_61 e :=
  complete_iff check_bff3b40f8659_61 e
example : tests check_bff3b40f8659_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第十七条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家有关规定向商务、邮政等部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_97e8557f0368_17 : Rule := ⟨.basis, "商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家有关规定", "向商务、邮政等部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_97e8557f0368_17 (e : Evidence) :
    review check_97e8557f0368_17 e = .complete ↔ fulfilled check_97e8557f0368_17 e :=
  complete_iff check_97e8557f0368_17 e
example : tests check_97e8557f0368_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第五十一条（节选）　接到举报的部门应当及时处理并对举报人的相关信息予以保密。
及时办理
-/
def check_97e8557f0368_51 : Rule := ⟨.time, "接到举报的部门", "及时", "处理并对举报人的相关信息予以保密"⟩
theorem rule_97e8557f0368_51 (e : Evidence) :
    review check_97e8557f0368_51 e = .complete ↔ fulfilled check_97e8557f0368_51 e :=
  complete_iff check_97e8557f0368_51 e
example : tests check_97e8557f0368_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第十九条（节选）　尚未实行集中无害化处理的区域，畜禽养殖者应当按照法律、法规和相关技术标准的规定对病死畜禽进行无害化处理。
依指定依据办理
-/
def check_51f6bbf57ecc_19 : Rule := ⟨.basis, "尚未实行集中无害化处理的区域，畜禽养殖者", "按照法律、法规和相关技术标准的规定", "对病死畜禽进行无害化处理"⟩
theorem rule_51f6bbf57ecc_19 (e : Evidence) :
    review check_51f6bbf57ecc_19 e = .complete ↔ fulfilled check_51f6bbf57ecc_19 e :=
  complete_iff check_51f6bbf57ecc_19 e
example : tests check_51f6bbf57ecc_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第三十四条（节选）　根据风险分析结果，需要制定或者修订畜禽和畜禽产品质量安全地方标准的，有关部门应当及时制定或者修订。
及时办理
-/
def check_51f6bbf57ecc_34 : Rule := ⟨.time, "根据风险分析结果，需要制定或者修订畜禽和畜禽产品质量安全地方标准的，有关部门", "及时", "制定或者修订"⟩
theorem rule_51f6bbf57ecc_34 (e : Evidence) :
    review check_51f6bbf57ecc_34 e = .complete ↔ fulfilled check_51f6bbf57ecc_34 e :=
  complete_iff check_51f6bbf57ecc_34 e
example : tests check_51f6bbf57ecc_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第十六条（节选）　承担矛盾纠纷化解职能的相关单位应当定期召开联席会议，
周期办理
-/
def check_2aa8d306f41a_16 : Rule := ⟨.period, "承担矛盾纠纷化解职能的相关单位", "定期", "召开联席会议"⟩
theorem rule_2aa8d306f41a_16 (e : Evidence) :
    review check_2aa8d306f41a_16 e = .complete ↔ fulfilled check_2aa8d306f41a_16 e :=
  complete_iff check_2aa8d306f41a_16 e
example : tests check_2aa8d306f41a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第十七条（节选）　市和区社会治安综合治理中心应当定期汇总、分析、通报矛盾纠纷调处化解情况，
周期办理
-/
def check_2aa8d306f41a_17 : Rule := ⟨.period, "市和区社会治安综合治理中心", "定期", "汇总、分析、通报矛盾纠纷调处化解情况"⟩
theorem rule_2aa8d306f41a_17 (e : Evidence) :
    review check_2aa8d306f41a_17 e = .complete ↔ fulfilled check_2aa8d306f41a_17 e :=
  complete_iff check_2aa8d306f41a_17 e
example : tests check_2aa8d306f41a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第四十四条（节选）　调解组织和调解员在调解过程中，发现矛盾纠纷可能引发治安案件、刑事案件或者群体性事件的，应当及时向公安机关报告，
及时办理
-/
def check_2aa8d306f41a_44 : Rule := ⟨.time, "调解组织和调解员在调解过程中，发现矛盾纠纷可能引发治安案件、刑事案件或者群体性事件的，", "及时", "向公安机关报告"⟩
theorem rule_2aa8d306f41a_44 (e : Evidence) :
    review check_2aa8d306f41a_44 e = .complete ↔ fulfilled check_2aa8d306f41a_44 e :=
  complete_iff check_2aa8d306f41a_44 e
example : tests check_2aa8d306f41a_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第十八条（节选）　管道企业应当定期对管道进行检测、维修，
周期办理
-/
def check_90dd59f693af_18 : Rule := ⟨.period, "管道企业", "定期", "对管道进行检测、维修"⟩
theorem rule_90dd59f693af_18 (e : Evidence) :
    review check_90dd59f693af_18 e = .complete ↔ fulfilled check_90dd59f693af_18 e :=
  complete_iff check_90dd59f693af_18 e
example : tests check_90dd59f693af_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第二十七条（节选）　发生管道事故，管道企业应当立即启动本企业管道事故应急预案，
立即办理
-/
def check_90dd59f693af_27 : Rule := ⟨.time, "发生管道事故，管道企业", "立即", "启动本企业管道事故应急预案"⟩
theorem rule_90dd59f693af_27 (e : Evidence) :
    review check_90dd59f693af_27 e = .complete ↔ fulfilled check_90dd59f693af_27 e :=
  complete_iff check_90dd59f693af_27 e
example : tests check_90dd59f693af_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第四条（节选）　市和区人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告碳达峰、碳中和工作情况，
逐年办理
-/
def check_c4127df071bb_4 : Rule := ⟨.period, "市和区人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告碳达峰、碳中和工作情况"⟩
theorem rule_c4127df071bb_4 (e : Evidence) :
    review check_c4127df071bb_4 e = .complete ↔ fulfilled check_c4127df071bb_4 e :=
  complete_iff check_c4127df071bb_4 e
example : tests check_c4127df071bb_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第五十五条（节选）　市规划资源部门应当定期开展重要湿地保护情况的监测和评估，
周期办理
-/
def check_c4127df071bb_55 : Rule := ⟨.period, "市规划资源部门", "定期", "开展重要湿地保护情况的监测和评估"⟩
theorem rule_c4127df071bb_55 (e : Evidence) :
    review check_c4127df071bb_55 e = .complete ↔ fulfilled check_c4127df071bb_55 e :=
  complete_iff check_c4127df071bb_55 e
example : tests check_c4127df071bb_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第十条（节选）　市发展改革部门会同有关部门按照国家规定编制本市公共信用信息目录，在编制过程中应当向社会公开征求意见，
社会公开
-/
def check_3f085cebdfae_10 : Rule := ⟨.publicNotice, "市发展改革部门会同有关部门按照国家规定编制本市公共信用信息目录，在编制过程中", "向社会", "公开征求意见"⟩
theorem rule_3f085cebdfae_10 (e : Evidence) :
    review check_3f085cebdfae_10 e = .complete ↔ fulfilled check_3f085cebdfae_10 e :=
  complete_iff check_3f085cebdfae_10 e
example : tests check_3f085cebdfae_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第十六条（节选）　市、区建立的禁毒宣传教育基地，应当免费向社会提供禁毒宣传教育服务。
免费办理
-/
def check_059695ed251c_16 : Rule := ⟨.free, "市、区建立的禁毒宣传教育基地，", "免费", "向社会提供禁毒宣传教育服务"⟩
theorem rule_059695ed251c_16 (e : Evidence) :
    review check_059695ed251c_16 e = .complete ↔ fulfilled check_059695ed251c_16 e :=
  complete_iff check_059695ed251c_16 e
example : tests check_059695ed251c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第二十三条（节选）　应急避难场所管理单位应当按照国家和本市有关规定对应急避难场所进行维护和管理，
依指定依据办理
-/
def check_17aebc376d83_23 : Rule := ⟨.basis, "应急避难场所管理单位", "按照国家和本市有关规定", "对应急避难场所进行维护和管理"⟩
theorem rule_17aebc376d83_23 (e : Evidence) :
    review check_17aebc376d83_23 e = .complete ↔ fulfilled check_17aebc376d83_23 e :=
  complete_iff check_17aebc376d83_23 e
example : tests check_17aebc376d83_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第二十九条（节选）　专业应急救援队伍、基层应急救援队伍所在单位，应当按照国家和本市有关规定组织开展应急救援培训。
依指定依据办理
-/
def check_17aebc376d83_29 : Rule := ⟨.basis, "专业应急救援队伍、基层应急救援队伍所在单位，", "按照国家和本市有关规定", "组织开展应急救援培训"⟩
theorem rule_17aebc376d83_29 (e : Evidence) :
    review check_17aebc376d83_29 e = .complete ↔ fulfilled check_17aebc376d83_29 e :=
  complete_iff check_17aebc376d83_29 e
example : tests check_17aebc376d83_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第三十二条（节选）　接受捐赠的单位应当及时公开接受捐赠的情况和受赠财产的来源、数量、发放、使用和管理情况，
及时办理
-/
def check_17aebc376d83_32 : Rule := ⟨.time, "接受捐赠的单位", "及时", "公开接受捐赠的情况和受赠财产的来源、数量、发放、使用和管理情况"⟩
theorem rule_17aebc376d83_32 (e : Evidence) :
    review check_17aebc376d83_32 e = .complete ↔ fulfilled check_17aebc376d83_32 e :=
  complete_iff check_17aebc376d83_32 e
example : tests check_17aebc376d83_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第四十二条（节选）　公民、法人或者其他组织发现发生突发事件，或者发现可能发生突发事件的异常情况，应当立即通过报警电话、政务服务便民热线、安全生产举报投诉电话等渠道向当地人民政府、有关主管部门或者指定的专业机构报告。
立即办理
-/
def check_17aebc376d83_42 : Rule := ⟨.time, "公民、法人或者其他组织发现发生突发事件，或者发现可能发生突发事件的异常情况，", "立即", "通过报警电话、政务服务便民热线、安全生产举报投诉电话等渠道向当地人民政府、有关主管部门或者指定的专业机构报告"⟩
theorem rule_17aebc376d83_42 (e : Evidence) :
    review check_17aebc376d83_42 e = .complete ↔ fulfilled check_17aebc376d83_42 e :=
  complete_iff check_17aebc376d83_42 e
example : tests check_17aebc376d83_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第四十四条（节选）　认为可能发生重大或者特别重大突发事件的，应当立即向上级人民政府报告，
立即办理
-/
def check_17aebc376d83_44 : Rule := ⟨.time, "认为可能发生重大或者特别重大突发事件的，", "立即", "向上级人民政府报告"⟩
theorem rule_17aebc376d83_44 (e : Evidence) :
    review check_17aebc376d83_44 e = .complete ↔ fulfilled check_17aebc376d83_44 e :=
  complete_iff check_17aebc376d83_44 e
example : tests check_17aebc376d83_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第四十九条（节选）　有事实证明不可能发生突发事件或者危险已经解除的，发布突发事件警报的人民政府应当立即宣布解除警报，
立即办理
-/
def check_17aebc376d83_49 : Rule := ⟨.time, "有事实证明不可能发生突发事件或者危险已经解除的，发布突发事件警报的人民政府", "立即", "宣布解除警报"⟩
theorem rule_17aebc376d83_49 (e : Evidence) :
    review check_17aebc376d83_49 e = .complete ↔ fulfilled check_17aebc376d83_49 e :=
  complete_iff check_17aebc376d83_49 e
example : tests check_17aebc376d83_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第五十四条（节选）　受到自然灾害危害或者发生事故灾难、公共卫生事件的单位，应当立即组织本单位应急救援队伍和工作人员营救受害人员，
立即办理
-/
def check_17aebc376d83_54 : Rule := ⟨.time, "受到自然灾害危害或者发生事故灾难、公共卫生事件的单位，", "立即", "组织本单位应急救援队伍和工作人员营救受害人员"⟩
theorem rule_17aebc376d83_54 (e : Evidence) :
    review check_17aebc376d83_54 e = .complete ↔ fulfilled check_17aebc376d83_54 e :=
  complete_iff check_17aebc376d83_54 e
example : tests check_17aebc376d83_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第五十八条（节选）　履行统一领导职责或者组织处置突发事件的人民政府及其应急管理、商务、卫生健康等有关主管部门，应当及时向受到突发事件危害的人员提供食品、饮用水、临时住所等基本生活保障，
及时办理
-/
def check_17aebc376d83_58 : Rule := ⟨.time, "履行统一领导职责或者组织处置突发事件的人民政府及其应急管理、商务、卫生健康等有关主管部门，", "及时", "向受到突发事件危害的人员提供食品、饮用水、临时住所等基本生活保障"⟩
theorem rule_17aebc376d83_58 (e : Evidence) :
    review check_17aebc376d83_58 e = .complete ↔ fulfilled check_17aebc376d83_58 e :=
  complete_iff check_17aebc376d83_58 e
example : tests check_17aebc376d83_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第六十五条（节选）　突发事件应急处置工作结束后，履行统一领导职责的人民政府应当立即组织有关部门和专业技术人员，
立即办理
-/
def check_17aebc376d83_65 : Rule := ⟨.time, "突发事件应急处置工作结束后，履行统一领导职责的人民政府", "立即", "组织有关部门和专业技术人员"⟩
theorem rule_17aebc376d83_65 (e : Evidence) :
    review check_17aebc376d83_65 e = .complete ↔ fulfilled check_17aebc376d83_65 e :=
  complete_iff check_17aebc376d83_65 e
example : tests check_17aebc376d83_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第七十一条（节选）　履行统一领导职责的人民政府在突发事件应对工作结束后，应当及时查明突发事件的发生经过和原因，
及时办理
-/
def check_17aebc376d83_71 : Rule := ⟨.time, "履行统一领导职责的人民政府在突发事件应对工作结束后，", "及时", "查明突发事件的发生经过和原因"⟩
theorem rule_17aebc376d83_71 (e : Evidence) :
    review check_17aebc376d83_71 e = .complete ↔ fulfilled check_17aebc376d83_71 e :=
  complete_iff check_17aebc376d83_71 e
example : tests check_17aebc376d83_71 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第四十四条（节选）　应当及时向售粮者支付售粮款，
及时办理
-/
def check_23a30bbbffe6_44 : Rule := ⟨.time, "", "及时", "向售粮者支付售粮款"⟩
theorem rule_23a30bbbffe6_44 (e : Evidence) :
    review check_23a30bbbffe6_44 e = .complete ↔ fulfilled check_23a30bbbffe6_44 e :=
  complete_iff check_23a30bbbffe6_44 e
example : tests check_23a30bbbffe6_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第五十五条（节选）　发生突发事件，引起粮食市场供求关系和价格异常波动时，发展改革、农业农村、粮食和储备、市场监管等部门应当及时将粮食市场有关情况向本级人民政府和上一级人民政府主管部门报告。
及时办理
-/
def check_23a30bbbffe6_55 : Rule := ⟨.time, "发生突发事件，引起粮食市场供求关系和价格异常波动时，发展改革、农业农村、粮食和储备、市场监管等部门", "及时", "将粮食市场有关情况向本级人民政府和上一级人民政府主管部门报告"⟩
theorem rule_23a30bbbffe6_55 (e : Evidence) :
    review check_23a30bbbffe6_55 e = .complete ↔ fulfilled check_23a30bbbffe6_55 e :=
  complete_iff check_23a30bbbffe6_55 e
example : tests check_23a30bbbffe6_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第十三条（节选）　市党史研究机构以及档案、文化和旅游、退役军人事务、规划资源、住房城乡建设等部门，应当定期组织开展红色资源的调查工作，
周期办理
-/
def check_73ae437a02ae_13 : Rule := ⟨.period, "市党史研究机构以及档案、文化和旅游、退役军人事务、规划资源、住房城乡建设等部门，", "定期", "组织开展红色资源的调查工作"⟩
theorem rule_73ae437a02ae_13 (e : Evidence) :
    review check_73ae437a02ae_13 e = .complete ↔ fulfilled check_73ae437a02ae_13 e :=
  complete_iff check_73ae437a02ae_13 e
example : tests check_73ae437a02ae_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第二十六条（节选）　接到报告的部门应当及时赶赴现场，
及时办理
-/
def check_73ae437a02ae_26 : Rule := ⟨.time, "接到报告的部门", "及时", "赶赴现场"⟩
theorem rule_73ae437a02ae_26 (e : Evidence) :
    review check_73ae437a02ae_26 e = .complete ↔ fulfilled check_73ae437a02ae_26 e :=
  complete_iff check_73ae437a02ae_26 e
example : tests check_73ae437a02ae_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第三十三条（节选）　具备开放条件的红色资源中的旧址、遗址或者场所，以及英雄烈士纪念设施和其他纪念设施，应当按照有关规定向社会公众开放。
依指定依据办理
-/
def check_73ae437a02ae_33 : Rule := ⟨.basis, "具备开放条件的红色资源中的旧址、遗址或者场所，以及英雄烈士纪念设施和其他纪念设施，", "按照有关规定", "向社会公众开放"⟩
theorem rule_73ae437a02ae_33 (e : Evidence) :
    review check_73ae437a02ae_33 e = .complete ↔ fulfilled check_73ae437a02ae_33 e :=
  complete_iff check_73ae437a02ae_33 e
example : tests check_73ae437a02ae_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第八条（节选）　机关、团体、企事业单位、部队、基层群众性自治组织应当按照有关规定组织本单位、本区域人员履行植树等绿化义务，
依指定依据办理
-/
def check_99faa2112e8c_8 : Rule := ⟨.basis, "机关、团体、企事业单位、部队、基层群众性自治组织", "按照有关规定", "组织本单位、本区域人员履行植树等绿化义务"⟩
theorem rule_99faa2112e8c_8 (e : Evidence) :
    review check_99faa2112e8c_8 e = .complete ↔ fulfilled check_99faa2112e8c_8 e :=
  complete_iff check_99faa2112e8c_8 e
example : tests check_99faa2112e8c_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第四十六条（节选）　城市管理主管部门、林业行政主管部门应当按照国家和本市有关规定对古树名木建立档案、设置标志，
依指定依据办理
-/
def check_99faa2112e8c_46 : Rule := ⟨.basis, "城市管理主管部门、林业行政主管部门", "按照国家和本市有关规定", "对古树名木建立档案、设置标志"⟩
theorem rule_99faa2112e8c_46 (e : Evidence) :
    review check_99faa2112e8c_46 e = .complete ↔ fulfilled check_99faa2112e8c_46 e :=
  complete_iff check_99faa2112e8c_46 e
example : tests check_99faa2112e8c_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第五十条（节选）　市和区城市管理主管部门、林业行政主管部门应当定期开展绿化资源清查，
周期办理
-/
def check_99faa2112e8c_50 : Rule := ⟨.period, "市和区城市管理主管部门、林业行政主管部门", "定期", "开展绿化资源清查"⟩
theorem rule_99faa2112e8c_50 (e : Evidence) :
    review check_99faa2112e8c_50 e = .complete ↔ fulfilled check_99faa2112e8c_50 e :=
  complete_iff check_99faa2112e8c_50 e
example : tests check_99faa2112e8c_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第十二条（节选）　发现其网络产品、服务存在安全缺陷、漏洞等风险时，应当立即采取补救措施，
立即办理
-/
def check_b60a6dd5fd31_12 : Rule := ⟨.time, "发现其网络产品、服务存在安全缺陷、漏洞等风险时，", "立即", "采取补救措施"⟩
theorem rule_b60a6dd5fd31_12 (e : Evidence) :
    review check_b60a6dd5fd31_12 e = .complete ↔ fulfilled check_b60a6dd5fd31_12 e :=
  complete_iff check_b60a6dd5fd31_12 e
example : tests check_b60a6dd5fd31_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第二十五条（节选）　发生或者可能发生个人信息泄露、篡改、丢失的，应当立即采取补救措施，
立即办理
-/
def check_b60a6dd5fd31_25 : Rule := ⟨.time, "发生或者可能发生个人信息泄露、篡改、丢失的，", "立即", "采取补救措施"⟩
theorem rule_b60a6dd5fd31_25 (e : Evidence) :
    review check_b60a6dd5fd31_25 e = .complete ↔ fulfilled check_b60a6dd5fd31_25 e :=
  complete_iff check_b60a6dd5fd31_25 e
example : tests check_b60a6dd5fd31_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第三十八条（节选）　职业学校应当定期安排教师到企业实践；
周期办理
-/
def check_8b2b9d4ca953_38 : Rule := ⟨.period, "职业学校", "定期", "安排教师到企业实践"⟩
theorem rule_8b2b9d4ca953_38 (e : Evidence) :
    review check_8b2b9d4ca953_38 e = .complete ↔ fulfilled check_8b2b9d4ca953_38 e :=
  complete_iff check_8b2b9d4ca953_38 e
example : tests check_8b2b9d4ca953_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第八条（节选）　市节水主管部门应当会同有关部门根据当年地表水、地下水、矿泉水、地热水、地下咸水、再生水和淡化后海水的可利用量编制全市年度供水计划，
会同办理
-/
def check_4d01c3ceb63c_8 : Rule := ⟨.joint, "市节水主管部门", "会同有关部门", "根据当年地表水、地下水、矿泉水、地热水、地下咸水、再生水和淡化后海水的可利用量编制全市年度供水计划"⟩
theorem rule_4d01c3ceb63c_8 (e : Evidence) :
    review check_4d01c3ceb63c_8 e = .complete ↔ fulfilled check_4d01c3ceb63c_8 e :=
  complete_iff check_4d01c3ceb63c_8 e
example : tests check_4d01c3ceb63c_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第六条（节选）　区、县人民政府和市人民政府有关部门应当每年向市人民政府报告节能目标责任的落实情况。
逐年办理
-/
def check_bd5974a5473a_6 : Rule := ⟨.period, "区、县人民政府和市人民政府有关部门", "每年", "向市人民政府报告节能目标责任的落实情况"⟩
theorem rule_bd5974a5473a_6 (e : Evidence) :
    review check_bd5974a5473a_6 e = .complete ↔ fulfilled check_bd5974a5473a_6 e :=
  complete_iff check_bd5974a5473a_6 e
example : tests check_bd5974a5473a_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第十一条（节选）　接受举荐或者自荐的区公安机关应当及时调查取证，
及时办理
-/
def check_43572fc1f7f1_11 : Rule := ⟨.time, "接受举荐或者自荐的区公安机关", "及时", "调查取证"⟩
theorem rule_43572fc1f7f1_11 (e : Evidence) :
    review check_43572fc1f7f1_11 e = .complete ↔ fulfilled check_43572fc1f7f1_11 e :=
  complete_iff check_43572fc1f7f1_11 e
example : tests check_43572fc1f7f1_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第十七条（节选）　任何单位和个人对正在实施见义勇为的人员，应当及时予以援助和保护；
及时办理
-/
def check_43572fc1f7f1_17 : Rule := ⟨.time, "任何单位和个人对正在实施见义勇为的人员，", "及时", "予以援助和保护"⟩
theorem rule_43572fc1f7f1_17 (e : Evidence) :
    review check_43572fc1f7f1_17 e = .complete ↔ fulfilled check_43572fc1f7f1_17 e :=
  complete_iff check_43572fc1f7f1_17 e
example : tests check_43572fc1f7f1_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第二十四条（节选）　法律援助机构对见义勇为人员及其家属因见义勇为引起的民事权益纠纷，符合法律援助条件的，应当及时安排法律援助。
及时办理
-/
def check_43572fc1f7f1_24 : Rule := ⟨.time, "法律援助机构对见义勇为人员及其家属因见义勇为引起的民事权益纠纷，符合法律援助条件的，", "及时", "安排法律援助"⟩
theorem rule_43572fc1f7f1_24 (e : Evidence) :
    review check_43572fc1f7f1_24 e = .complete ↔ fulfilled check_43572fc1f7f1_24 e :=
  complete_iff check_43572fc1f7f1_24 e
example : tests check_43572fc1f7f1_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第三十八条（节选）　因客流激增可能影响运营安全的，应当及时调整运营组织方案，
及时办理
-/
def check_c1d7edb43805_38 : Rule := ⟨.time, "因客流激增可能影响运营安全的，", "及时", "调整运营组织方案"⟩
theorem rule_c1d7edb43805_38 (e : Evidence) :
    review check_c1d7edb43805_38 e = .complete ↔ fulfilled check_c1d7edb43805_38 e :=
  complete_iff check_c1d7edb43805_38 e
example : tests check_c1d7edb43805_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第十九条（节选）　公安机关交通管理、交通运输、公用事业管理等部门应当及时研究公众意见，
及时办理
-/
def check_a97898b6f428_19 : Rule := ⟨.time, "公安机关交通管理、交通运输、公用事业管理等部门", "及时", "研究公众意见"⟩
theorem rule_a97898b6f428_19 (e : Evidence) :
    review check_a97898b6f428_19 e = .complete ↔ fulfilled check_a97898b6f428_19 e :=
  complete_iff check_a97898b6f428_19 e
example : tests check_a97898b6f428_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第三十七条（节选）　机动车用作警车、消防车、救护车、工程救险车的，在机动车登记时，应当按照国家规定向公安机关交通管理部门提供车辆使用性质证明。
依指定依据办理
-/
def check_a97898b6f428_37 : Rule := ⟨.basis, "机动车用作警车、消防车、救护车、工程救险车的，在机动车登记时，", "按照国家规定", "向公安机关交通管理部门提供车辆使用性质证明"⟩
theorem rule_a97898b6f428_37 (e : Evidence) :
    review check_a97898b6f428_37 e = .complete ↔ fulfilled check_a97898b6f428_37 e :=
  complete_iff check_a97898b6f428_37 e
example : tests check_a97898b6f428_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第十八条（节选）　任何组织和个人发现受伤、病弱、受困、迷途、搁浅等需要救护的野生动物时，应当及时报告市或者区野生动物保护主管部门、野生动物收容救护机构，
及时办理
-/
def check_898ca07b41fa_18 : Rule := ⟨.time, "任何组织和个人发现受伤、病弱、受困、迷途、搁浅等需要救护的野生动物时，", "及时", "报告市或者区野生动物保护主管部门、野生动物收容救护机构"⟩
theorem rule_898ca07b41fa_18 (e : Evidence) :
    review check_898ca07b41fa_18 e = .complete ↔ fulfilled check_898ca07b41fa_18 e :=
  complete_iff check_898ca07b41fa_18 e
example : tests check_898ca07b41fa_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第十一条（节选）　已投入使用的防洪抗旱工程设施的管理责任人，应当按照有关规定对工程设施进行维护管理，
依指定依据办理
-/
def check_9a1738c56eb8_11 : Rule := ⟨.basis, "已投入使用的防洪抗旱工程设施的管理责任人，", "按照有关规定", "对工程设施进行维护管理"⟩
theorem rule_9a1738c56eb8_11 (e : Evidence) :
    review check_9a1738c56eb8_11 e = .complete ↔ fulfilled check_9a1738c56eb8_11 e :=
  complete_iff check_9a1738c56eb8_11 e
example : tests check_9a1738c56eb8_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第三十五条（节选）　受灾地区的防汛抗旱指挥机构应当及时组织有关部门和单位，
及时办理
-/
def check_9a1738c56eb8_35 : Rule := ⟨.time, "受灾地区的防汛抗旱指挥机构", "及时", "组织有关部门和单位"⟩
theorem rule_9a1738c56eb8_35 (e : Evidence) :
    review check_9a1738c56eb8_35 e = .complete ↔ fulfilled check_9a1738c56eb8_35 e :=
  complete_iff check_9a1738c56eb8_35 e
example : tests check_9a1738c56eb8_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第十五条（节选）　院前医疗急救机构应当立即接听呼叫电话，
立即办理
-/
def check_846e66bfed8a_15 : Rule := ⟨.time, "院前医疗急救机构", "立即", "接听呼叫电话"⟩
theorem rule_846e66bfed8a_15 (e : Evidence) :
    review check_846e66bfed8a_15 e = .complete ↔ fulfilled check_846e66bfed8a_15 e :=
  complete_iff check_846e66bfed8a_15 e
example : tests check_846e66bfed8a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第五条（节选）　市、区人民代表大会及其常务委员会，乡镇人民代表大会开展预算审查监督工作中的重要事项和重要问题，应当及时向本级党委请示报告。
及时办理
-/
def check_83d7a4b95db2_5 : Rule := ⟨.time, "市、区人民代表大会及其常务委员会，乡镇人民代表大会开展预算审查监督工作中的重要事项和重要问题，", "及时", "向本级党委请示报告"⟩
theorem rule_83d7a4b95db2_5 (e : Evidence) :
    review check_83d7a4b95db2_5 e = .complete ↔ fulfilled check_83d7a4b95db2_5 e :=
  complete_iff check_83d7a4b95db2_5 e
example : tests check_83d7a4b95db2_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第三十一条（节选）　预算年度终了后，市、区人民政府应当及时编制本级决算草案，
及时办理
-/
def check_83d7a4b95db2_31 : Rule := ⟨.time, "预算年度终了后，市、区人民政府", "及时", "编制本级决算草案"⟩
theorem rule_83d7a4b95db2_31 (e : Evidence) :
    review check_83d7a4b95db2_31 e = .complete ↔ fulfilled check_83d7a4b95db2_31 e :=
  complete_iff check_83d7a4b95db2_31 e
example : tests check_83d7a4b95db2_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第十五条（节选）　学校应当定期开展预防校园欺凌专项调查，
周期办理
-/
def check_7c815777aa26_15 : Rule := ⟨.period, "学校", "定期", "开展预防校园欺凌专项调查"⟩
theorem rule_7c815777aa26_15 (e : Evidence) :
    review check_7c815777aa26_15 e = .complete ↔ fulfilled check_7c815777aa26_15 e :=
  complete_iff check_7c815777aa26_15 e
example : tests check_7c815777aa26_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第二十条（节选）　班主任、辅导员或者其他教职工发现学生成绩异常、行为异常或者心理异常时，应当及时调查了解原因，
及时办理
-/
def check_7c815777aa26_20 : Rule := ⟨.time, "班主任、辅导员或者其他教职工发现学生成绩异常、行为异常或者心理异常时，", "及时", "调查了解原因"⟩
theorem rule_7c815777aa26_20 (e : Evidence) :
    review check_7c815777aa26_20 e = .complete ↔ fulfilled check_7c815777aa26_20 e :=
  complete_iff check_7c815777aa26_20 e
example : tests check_7c815777aa26_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第三十四条（节选）　公安机关发现校园欺凌，应当立即采取措施防止事态扩大，
立即办理
-/
def check_7c815777aa26_34 : Rule := ⟨.time, "公安机关发现校园欺凌，", "立即", "采取措施防止事态扩大"⟩
theorem rule_7c815777aa26_34 (e : Evidence) :
    review check_7c815777aa26_34 e = .complete ↔ fulfilled check_7c815777aa26_34 e :=
  complete_iff check_7c815777aa26_34 e
example : tests check_7c815777aa26_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第二十四条（节选）　未成年人的父母或者其他监护人发现未成年人有不良行为的，应当及时制止并加强管教，
及时办理
-/
def check_7748fcb17c58_24 : Rule := ⟨.time, "未成年人的父母或者其他监护人发现未成年人有不良行为的，", "及时", "制止并加强管教"⟩
theorem rule_7748fcb17c58_24 (e : Evidence) :
    review check_7748fcb17c58_24 e = .complete ↔ fulfilled check_7748fcb17c58_24 e :=
  complete_iff check_7748fcb17c58_24 e
example : tests check_7748fcb17c58_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第七十一条（节选）　发现不符合食品安全标准的，应当立即停止销售或者采取控制措施，
立即办理
-/
def check_19272fb95564_71 : Rule := ⟨.time, "发现不符合食品安全标准的，", "立即", "停止销售或者采取控制措施"⟩
theorem rule_19272fb95564_71 (e : Evidence) :
    review check_19272fb95564_71 e = .complete ↔ fulfilled check_19272fb95564_71 e :=
  complete_iff check_19272fb95564_71 e
example : tests check_19272fb95564_71 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第七十七条（节选）　市和区食品安全监督管理部门应当会同有关部门推进食品安全信用体系建设，
会同办理
-/
def check_19272fb95564_77 : Rule := ⟨.joint, "市和区食品安全监督管理部门", "会同有关部门", "推进食品安全信用体系建设"⟩
theorem rule_19272fb95564_77 (e : Evidence) :
    review check_19272fb95564_77 e = .complete ↔ fulfilled check_19272fb95564_77 e :=
  complete_iff check_19272fb95564_77 e
example : tests check_19272fb95564_77 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第八十条（节选）　被约谈的食品安全监督管理等部门、区人民政府应当立即采取措施，
立即办理
-/
def check_19272fb95564_80 : Rule := ⟨.time, "被约谈的食品安全监督管理等部门、区人民政府", "立即", "采取措施"⟩
theorem rule_19272fb95564_80 (e : Evidence) :
    review check_19272fb95564_80 e = .complete ↔ fulfilled check_19272fb95564_80 e :=
  complete_iff check_19272fb95564_80 e
example : tests check_19272fb95564_80 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第八十三条（节选）　食品安全事故发生后，食品安全监督管理部门应当立即会同有关部门依法进行调查处理，
立即办理
-/
def check_19272fb95564_83 : Rule := ⟨.time, "食品安全事故发生后，食品安全监督管理部门", "立即", "会同有关部门依法进行调查处理"⟩
theorem rule_19272fb95564_83 (e : Evidence) :
    review check_19272fb95564_83 e = .complete ↔ fulfilled check_19272fb95564_83 e :=
  complete_iff check_19272fb95564_83 e
example : tests check_19272fb95564_83 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第二十二条（节选）　园区管委会应当定期对园区内高新技术企业进行复查，
周期办理
-/
def check_680d457bf860_22 : Rule := ⟨.period, "园区管委会", "定期", "对园区内高新技术企业进行复查"⟩
theorem rule_680d457bf860_22 (e : Evidence) :
    review check_680d457bf860_22 e = .complete ↔ fulfilled check_680d457bf860_22 e :=
  complete_iff check_680d457bf860_22 e
example : tests check_680d457bf860_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
