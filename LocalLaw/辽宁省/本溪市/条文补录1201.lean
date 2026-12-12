import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第十三条（节选）　对社会关注度高的重大事项，应当向社会公开征求意见。
社会公开
-/
def check_e38eebb4a9e8_13 : Rule := ⟨.publicNotice, "对社会关注度高的重大事项，", "向社会", "公开征求意见"⟩
theorem rule_e38eebb4a9e8_13 (e : Evidence) :
    review check_e38eebb4a9e8_13 e = .complete ↔ fulfilled check_e38eebb4a9e8_13 e :=
  complete_iff check_e38eebb4a9e8_13 e
example : tests check_e38eebb4a9e8_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第七条（节选）　遇有突发事件发生，应当立即启动应急预案，
立即办理
-/
def check_2e50890532d3_7 : Rule := ⟨.time, "遇有突发事件发生，", "立即", "启动应急预案"⟩
theorem rule_2e50890532d3_7 (e : Evidence) :
    review check_2e50890532d3_7 e = .complete ↔ fulfilled check_2e50890532d3_7 e :=
  complete_iff check_2e50890532d3_7 e
example : tests check_2e50890532d3_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第二十四条（节选）　市价格主管部门应当会同供热行政主管部门根据煤炭市场价格变动情况，
会同办理
-/
def check_d01c37a854c2_24 : Rule := ⟨.joint, "市价格主管部门", "会同供热行政主管部门", "根据煤炭市场价格变动情况"⟩
theorem rule_d01c37a854c2_24 (e : Evidence) :
    review check_d01c37a854c2_24 e = .complete ↔ fulfilled check_d01c37a854c2_24 e :=
  complete_iff check_d01c37a854c2_24 e
example : tests check_d01c37a854c2_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第二十八条（节选）　受自然灾害等不可抗力因素影响，公共汽车暂时不能营运的，公共交通经营者应当及时向市交通运输行政主管部门报告，
及时办理
-/
def check_85417078c8b3_28 : Rule := ⟨.time, "受自然灾害等不可抗力因素影响，公共汽车暂时不能营运的，公共交通经营者", "及时", "向市交通运输行政主管部门报告"⟩
theorem rule_85417078c8b3_28 (e : Evidence) :
    review check_85417078c8b3_28 e = .complete ↔ fulfilled check_85417078c8b3_28 e :=
  complete_iff check_85417078c8b3_28 e
example : tests check_85417078c8b3_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第三十四条（节选）　管理单位应当定期维护环境卫生设施，
周期办理
-/
def check_706c2240a204_34 : Rule := ⟨.period, "管理单位", "定期", "维护环境卫生设施"⟩
theorem rule_706c2240a204_34 (e : Evidence) :
    review check_706c2240a204_34 e = .complete ↔ fulfilled check_706c2240a204_34 e :=
  complete_iff check_706c2240a204_34 e
example : tests check_706c2240a204_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第十八条（节选）　房地产开发企业应当如实申报商品房预售情况。
如实提供
-/
def check_20d1ccc376ad_18 : Rule := ⟨.truthful, "房地产开发企业", "如实", "申报商品房预售情况"⟩
theorem rule_20d1ccc376ad_18 (e : Evidence) :
    review check_20d1ccc376ad_18 e = .complete ↔ fulfilled check_20d1ccc376ad_18 e :=
  complete_iff check_20d1ccc376ad_18 e
example : tests check_20d1ccc376ad_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第十四条（节选）　城市绿化行政主管部门应当会同规划、土地等部门对绿地进行普查和登记造册，
会同办理
-/
def check_ccc165c7283c_14 : Rule := ⟨.joint, "城市绿化行政主管部门", "会同规划、土地等部门", "对绿地进行普查和登记造册"⟩
theorem rule_ccc165c7283c_14 (e : Evidence) :
    review check_ccc165c7283c_14 e = .complete ↔ fulfilled check_ccc165c7283c_14 e :=
  complete_iff check_ccc165c7283c_14 e
example : tests check_ccc165c7283c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第二十一条（节选）　居住区内的树木生长影响居民采光、通风和居住安全，居民提出修剪请求的，保护管理单位或者个人应当及时组织修剪。
及时办理
-/
def check_ccc165c7283c_21 : Rule := ⟨.time, "居住区内的树木生长影响居民采光、通风和居住安全，居民提出修剪请求的，保护管理单位或者个人", "及时", "组织修剪"⟩
theorem rule_ccc165c7283c_21 (e : Evidence) :
    review check_ccc165c7283c_21 e = .complete ↔ fulfilled check_ccc165c7283c_21 e :=
  complete_iff check_ccc165c7283c_21 e
example : tests check_ccc165c7283c_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第二十三条（节选）　确实无法避让的，相关单位在施工前应当会同城市绿化行政主管部门确定保护措施。
会同办理
-/
def check_ccc165c7283c_23 : Rule := ⟨.joint, "确实无法避让的，相关单位在施工前", "会同城市绿化行政主管部门", "确定保护措施"⟩
theorem rule_ccc165c7283c_23 (e : Evidence) :
    review check_ccc165c7283c_23 e = .complete ↔ fulfilled check_ccc165c7283c_23 e :=
  complete_iff check_ccc165c7283c_23 e
example : tests check_ccc165c7283c_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第三十四条（节选）　公安、消防、卫生及有关部门应当定期向应急管理部门抄送生产安全事故情况。
周期办理
-/
def check_65ffe5cd980a_34 : Rule := ⟨.period, "公安、消防、卫生及有关部门", "定期", "向应急管理部门抄送生产安全事故情况"⟩
theorem rule_65ffe5cd980a_34 (e : Evidence) :
    review check_65ffe5cd980a_34 e = .complete ↔ fulfilled check_65ffe5cd980a_34 e :=
  complete_iff check_65ffe5cd980a_34 e
example : tests check_65ffe5cd980a_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第十五条（节选）　造成市政设施损坏的，当事人应当立即向市政设施行政主管部门报告，
立即办理
-/
def check_e302e78354fc_15 : Rule := ⟨.time, "造成市政设施损坏的，当事人", "立即", "向市政设施行政主管部门报告"⟩
theorem rule_e302e78354fc_15 (e : Evidence) :
    review check_e302e78354fc_15 e = .complete ↔ fulfilled check_e302e78354fc_15 e :=
  complete_iff check_e302e78354fc_15 e
example : tests check_e302e78354fc_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第十四条（节选）　县（区）人民政府及林草、文化旅游行政部门应当定期实施调查核准，
周期办理
-/
def check_3a9ad7149e42_14 : Rule := ⟨.period, "县（区）人民政府及林草、文化旅游行政部门", "定期", "实施调查核准"⟩
theorem rule_3a9ad7149e42_14 (e : Evidence) :
    review check_3a9ad7149e42_14 e = .complete ↔ fulfilled check_3a9ad7149e42_14 e :=
  complete_iff check_3a9ad7149e42_14 e
example : tests check_3a9ad7149e42_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第十三条（节选）　残疾人联合会应当会同有关部门建立健全残疾人统计调查制度，
会同办理
-/
def check_c08150552c65_13 : Rule := ⟨.joint, "残疾人联合会", "会同有关部门", "建立健全残疾人统计调查制度"⟩
theorem rule_c08150552c65_13 (e : Evidence) :
    review check_c08150552c65_13 e = .complete ↔ fulfilled check_c08150552c65_13 e :=
  complete_iff check_c08150552c65_13 e
example : tests check_c08150552c65_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第十七条（节选）　卫生、教育行政部门和残疾人联合会应当免费开展0至6周岁残疾儿童早期筛查、诊断、康复训练、辅助器具适配等抢救性康复工作。
免费办理
-/
def check_c08150552c65_17 : Rule := ⟨.free, "卫生、教育行政部门和残疾人联合会", "免费", "开展0至6周岁残疾儿童早期筛查、诊断、康复训练、辅助器具适配等抢救性康复工作"⟩
theorem rule_c08150552c65_17 (e : Evidence) :
    review check_c08150552c65_17 e = .complete ↔ fulfilled check_c08150552c65_17 e :=
  complete_iff check_c08150552c65_17 e
example : tests check_c08150552c65_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第三十二条（节选）　有关部门和单位应当按照国家无障碍设施建设标准和有关规定进行无障碍设施的规划、设计、施工和验收。
依指定依据办理
-/
def check_c08150552c65_32 : Rule := ⟨.basis, "有关部门和单位", "按照国家无障碍设施建设标准和有关规定", "进行无障碍设施的规划、设计、施工和验收"⟩
theorem rule_c08150552c65_32 (e : Evidence) :
    review check_c08150552c65_32 e = .complete ↔ fulfilled check_c08150552c65_32 e :=
  complete_iff check_c08150552c65_32 e
example : tests check_c08150552c65_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第十八条（节选）　在家中、医院或其他地方死亡的，丧事承办人应当及时通知殡仪服务中心（殡仪馆）接运遗体。
及时办理
-/
def check_8e4aec44149c_18 : Rule := ⟨.time, "在家中、医院或其他地方死亡的，丧事承办人", "及时", "通知殡仪服务中心（殡仪馆）接运遗体"⟩
theorem rule_8e4aec44149c_18 (e : Evidence) :
    review check_8e4aec44149c_18 e = .complete ↔ fulfilled check_8e4aec44149c_18 e :=
  complete_iff check_8e4aec44149c_18 e
example : tests check_8e4aec44149c_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第二十二条（节选）　丧事承办人在30日内无正当理由不办理火化的，殡仪馆应当书面通知丧事承办人限期办理。
书面方式
-/
def check_8e4aec44149c_22 : Rule := ⟨.written, "丧事承办人在30日内无正当理由不办理火化的，殡仪馆", "书面", "通知丧事承办人限期办理"⟩
theorem rule_8e4aec44149c_22 (e : Evidence) :
    review check_8e4aec44149c_22 e = .complete ↔ fulfilled check_8e4aec44149c_22 e :=
  complete_iff check_8e4aec44149c_22 e
example : tests check_8e4aec44149c_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第二十五条（节选）　广播、电视、报纸、电信、信息网络等新闻媒体和信息服务单位，应当及时向社会播发或者刊登灾害性天气预报、警报和预警信号，
及时办理
-/
def check_85c3ef75d930_25 : Rule := ⟨.time, "广播、电视、报纸、电信、信息网络等新闻媒体和信息服务单位，", "及时", "向社会播发或者刊登灾害性天气预报、警报和预警信号"⟩
theorem rule_85c3ef75d930_25 (e : Evidence) :
    review check_85c3ef75d930_25 e = .complete ↔ fulfilled check_85c3ef75d930_25 e :=
  complete_iff check_85c3ef75d930_25 e
example : tests check_85c3ef75d930_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第二十七条（节选）　气象灾害应急预案的启动和终止，应当及时向社会公布，
及时办理
-/
def check_85c3ef75d930_27 : Rule := ⟨.time, "气象灾害应急预案的启动和终止，", "及时", "向社会公布"⟩
theorem rule_85c3ef75d930_27 (e : Evidence) :
    review check_85c3ef75d930_27 e = .complete ↔ fulfilled check_85c3ef75d930_27 e :=
  complete_iff check_85c3ef75d930_27 e
example : tests check_85c3ef75d930_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第十四条（节选）　水利工程应当按照国家和省关于水利工程验收的规定进行验收。
依指定依据办理
-/
def check_7c9f19a6f197_14 : Rule := ⟨.basis, "水利工程", "按照国家和省关于水利工程验收的规定", "进行验收"⟩
theorem rule_7c9f19a6f197_14 (e : Evidence) :
    review check_7c9f19a6f197_14 e = .complete ↔ fulfilled check_7c9f19a6f197_14 e :=
  complete_iff check_7c9f19a6f197_14 e
example : tests check_7c9f19a6f197_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第十六条（节选）　水行政主管部门、水利工程所有者、管理者、经营者应当定期对水利工程进行安全检查，
周期办理
-/
def check_7c9f19a6f197_16 : Rule := ⟨.period, "水行政主管部门、水利工程所有者、管理者、经营者", "定期", "对水利工程进行安全检查"⟩
theorem rule_7c9f19a6f197_16 (e : Evidence) :
    review check_7c9f19a6f197_16 e = .complete ↔ fulfilled check_7c9f19a6f197_16 e :=
  complete_iff check_7c9f19a6f197_16 e
example : tests check_7c9f19a6f197_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第二十五条（节选）　业主大会和业主委员会工作经费的使用情况应当定期在物业管理区域内公告，
周期办理
-/
def check_aebbb4524b01_25 : Rule := ⟨.period, "业主大会和业主委员会工作经费的使用情况", "定期", "在物业管理区域内公告"⟩
theorem rule_aebbb4524b01_25 (e : Evidence) :
    review check_aebbb4524b01_25 e = .complete ↔ fulfilled check_aebbb4524b01_25 e :=
  complete_iff check_aebbb4524b01_25 e
example : tests check_aebbb4524b01_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第五十四条（节选）　物业产权发生转移时，专项维修资金随之转移，业主应当及时办理更名过户手续，
及时办理
-/
def check_aebbb4524b01_54 : Rule := ⟨.time, "物业产权发生转移时，专项维修资金随之转移，业主", "及时", "办理更名过户手续"⟩
theorem rule_aebbb4524b01_54 (e : Evidence) :
    review check_aebbb4524b01_54 e = .complete ↔ fulfilled check_aebbb4524b01_54 e :=
  complete_iff check_aebbb4524b01_54 e
example : tests check_aebbb4524b01_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第四十八条（节选）　市、县（区）人民政府应当每年向同级人民代表大会常务委员会报告生态立市工作。
逐年办理
-/
def check_bc8565d3c73d_48 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向同级人民代表大会常务委员会报告生态立市工作"⟩
theorem rule_bc8565d3c73d_48 (e : Evidence) :
    review check_bc8565d3c73d_48 e = .complete ↔ fulfilled check_bc8565d3c73d_48 e :=
  complete_iff check_bc8565d3c73d_48 e
example : tests check_bc8565d3c73d_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第三条（节选）　医疗废物、工业固体废物、建筑垃圾、危险废物、绿化作业垃圾、动物尸体、粪便等，应当按照法律、法规和其他有关规定进行管理，
依指定依据办理
-/
def check_b347e2929cd9_3 : Rule := ⟨.basis, "医疗废物、工业固体废物、建筑垃圾、危险废物、绿化作业垃圾、动物尸体、粪便等，", "按照法律、法规和其他有关规定", "进行管理"⟩
theorem rule_b347e2929cd9_3 (e : Evidence) :
    review check_b347e2929cd9_3 e = .complete ↔ fulfilled check_b347e2929cd9_3 e :=
  complete_iff check_b347e2929cd9_3 e
example : tests check_b347e2929cd9_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第二十七条（节选）　商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业应当按照国家有关规定向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_b347e2929cd9_27 : Rule := ⟨.basis, "商品零售场所开办单位、电子商务平台企业和快递企业、外卖企业", "按照国家有关规定", "向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_b347e2929cd9_27 (e : Evidence) :
    review check_b347e2929cd9_27 e = .complete ↔ fulfilled check_b347e2929cd9_27 e :=
  complete_iff check_b347e2929cd9_27 e
example : tests check_b347e2929cd9_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第十六条（节选）　水源保护区、准保护区内的各级河长湖长，应当按照河长湖长制的有关规定组织领导水源地保护、水域岸线管理、水污染防治、水环境治理等工作。
依指定依据办理
-/
def check_ddc9b75de941_16 : Rule := ⟨.basis, "水源保护区、准保护区内的各级河长湖长，", "按照河长湖长制的有关规定", "组织领导水源地保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_ddc9b75de941_16 (e : Evidence) :
    review check_ddc9b75de941_16 e = .complete ↔ fulfilled check_ddc9b75de941_16 e :=
  complete_iff check_ddc9b75de941_16 e
example : tests check_ddc9b75de941_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第二十九条（节选）　发生或者可能发生水源污染事故时，应当立即启动应急预案，
立即办理
-/
def check_ddc9b75de941_29 : Rule := ⟨.time, "发生或者可能发生水源污染事故时，", "立即", "启动应急预案"⟩
theorem rule_ddc9b75de941_29 (e : Evidence) :
    review check_ddc9b75de941_29 e = .complete ↔ fulfilled check_ddc9b75de941_29 e :=
  complete_iff check_ddc9b75de941_29 e
example : tests check_ddc9b75de941_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第七条（节选）　执收单位应当向社会公示由本执收单位负责征收的非税收入项目及其依据、对象、范围、标准、时间、程序等信息。
社会公开
-/
def check_2626df5d829c_7 : Rule := ⟨.publicNotice, "执收单位", "向社会", "公示由本执收单位负责征收的非税收入项目及其依据、对象、范围、标准、时间、程序等信息"⟩
theorem rule_2626df5d829c_7 (e : Evidence) :
    review check_2626df5d829c_7 e = .complete ↔ fulfilled check_2626df5d829c_7 e :=
  complete_iff check_2626df5d829c_7 e
example : tests check_2626df5d829c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
