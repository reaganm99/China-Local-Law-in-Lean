import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第三十一条（节选）　高新区内的企业和科研机构引进的留学人员以及市外科技、管理和经营人才，有关部门应当及时办理录用、社会保险、户籍登记等有关手续。
及时办理
-/
def check_97021d2cfcef_31 : Rule := ⟨.time, "高新区内的企业和科研机构引进的留学人员以及市外科技、管理和经营人才，有关部门", "及时", "办理录用、社会保险、户籍登记等有关手续"⟩
theorem rule_97021d2cfcef_31 (e : Evidence) :
    review check_97021d2cfcef_31 e = .complete ↔ fulfilled check_97021d2cfcef_31 e :=
  complete_iff check_97021d2cfcef_31 e
example : tests check_97021d2cfcef_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第十八条（节选）　开发区内的企业应当依照国家和省、市有关规定实行社会保险制度。
依指定依据办理
-/
def check_aaf19dfc6b17_18 : Rule := ⟨.basis, "开发区内的企业", "依照国家和省、市有关规定", "实行社会保险制度"⟩
theorem rule_aaf19dfc6b17_18 (e : Evidence) :
    review check_aaf19dfc6b17_18 e = .complete ↔ fulfilled check_aaf19dfc6b17_18 e :=
  complete_iff check_aaf19dfc6b17_18 e
example : tests check_aaf19dfc6b17_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第三十二条（节选）　被测评单位应当及时向市人大常委会报告评议意见的研究处理情况。
及时办理
-/
def check_254a9fbecb2d_32 : Rule := ⟨.time, "被测评单位", "及时", "向市人大常委会报告评议意见的研究处理情况"⟩
theorem rule_254a9fbecb2d_32 (e : Evidence) :
    review check_254a9fbecb2d_32 e = .complete ↔ fulfilled check_254a9fbecb2d_32 e :=
  complete_iff check_254a9fbecb2d_32 e
example : tests check_254a9fbecb2d_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第三十三条（节选）　市人民政府和市中级人民法院、市人民检察院、宁波海事法院应当每年向市人大常委会报告代表建议、批评和意见办理工作情况。
逐年办理
-/
def check_254a9fbecb2d_33 : Rule := ⟨.period, "市人民政府和市中级人民法院、市人民检察院、宁波海事法院", "每年", "向市人大常委会报告代表建议、批评和意见办理工作情况"⟩
theorem rule_254a9fbecb2d_33 (e : Evidence) :
    review check_254a9fbecb2d_33 e = .complete ↔ fulfilled check_254a9fbecb2d_33 e :=
  complete_iff check_254a9fbecb2d_33 e
example : tests check_254a9fbecb2d_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第十五条（节选）　人民法院、人民检察院等单位应当及时总结技术秘密保护案件中反映的普遍性、规律性问题，
及时办理
-/
def check_5bdcca577067_15 : Rule := ⟨.time, "人民法院、人民检察院等单位", "及时", "总结技术秘密保护案件中反映的普遍性、规律性问题"⟩
theorem rule_5bdcca577067_15 (e : Evidence) :
    review check_5bdcca577067_15 e = .complete ↔ fulfilled check_5bdcca577067_15 e :=
  complete_iff check_5bdcca577067_15 e
example : tests check_5bdcca577067_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第十八条（节选）　由业主共同决定的事项，应当依照《中华人民共和国民法典》关于业主人数、专有部分面积比例的规定进行表决。
依指定依据办理
-/
def check_b4d71d310d83_18 : Rule := ⟨.basis, "由业主共同决定的事项，", "依照《中华人民共和国民法典》关于业主人数、专有部分面积比例的规定", "进行表决"⟩
theorem rule_b4d71d310d83_18 (e : Evidence) :
    review check_b4d71d310d83_18 e = .complete ↔ fulfilled check_b4d71d310d83_18 e :=
  complete_iff check_b4d71d310d83_18 e
example : tests check_b4d71d310d83_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第十九条（节选）　物业管理区域具备法律、法规规定的业主大会成立条件的，所在地的镇（乡）人民政府、街道办事处，应当及时指导业主成立业主大会筹备组（以下称筹备组），
及时办理
-/
def check_b4d71d310d83_19 : Rule := ⟨.time, "物业管理区域具备法律、法规规定的业主大会成立条件的，所在地的镇（乡）人民政府、街道办事处，", "及时", "指导业主成立业主大会筹备组（以下称筹备组）"⟩
theorem rule_b4d71d310d83_19 (e : Evidence) :
    review check_b4d71d310d83_19 e = .complete ↔ fulfilled check_b4d71d310d83_19 e :=
  complete_iff check_b4d71d310d83_19 e
example : tests check_b4d71d310d83_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第二十五条（节选）　市物业管理综合信息平台应当免费提供业主大会会议系统供业主使用。
免费办理
-/
def check_b4d71d310d83_25 : Rule := ⟨.free, "市物业管理综合信息平台", "免费", "提供业主大会会议系统供业主使用"⟩
theorem rule_b4d71d310d83_25 (e : Evidence) :
    review check_b4d71d310d83_25 e = .complete ↔ fulfilled check_b4d71d310d83_25 e :=
  complete_iff check_b4d71d310d83_25 e
example : tests check_b4d71d310d83_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第五十一条（节选）　物业管理行业协会应当定期监测并发布物业服务项目成本信息和计价规则，
周期办理
-/
def check_b4d71d310d83_51 : Rule := ⟨.period, "物业管理行业协会", "定期", "监测并发布物业服务项目成本信息和计价规则"⟩
theorem rule_b4d71d310d83_51 (e : Evidence) :
    review check_b4d71d310d83_51 e = .complete ↔ fulfilled check_b4d71d310d83_51 e :=
  complete_iff check_b4d71d310d83_51 e
example : tests check_b4d71d310d83_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第七十三条（节选）　专项维修资金的收取、存储、使用情况应当每年定期在物业管理区域内公共信息宣传栏等显著位置向全体业主及时公开。
逐年办理
-/
def check_b4d71d310d83_73 : Rule := ⟨.period, "专项维修资金的收取、存储、使用情况", "每年", "定期在物业管理区域内公共信息宣传栏等显著位置向全体业主及时公开"⟩
theorem rule_b4d71d310d83_73 (e : Evidence) :
    review check_b4d71d310d83_73 e = .complete ↔ fulfilled check_b4d71d310d83_73 e :=
  complete_iff check_b4d71d310d83_73 e
example : tests check_b4d71d310d83_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第七十五条（节选）　市和区（县、市）物业主管部门应当会同有关行政主管部门建立建设单位、物业服务企业信用监管制度，
会同办理
-/
def check_b4d71d310d83_75 : Rule := ⟨.joint, "市和区（县、市）物业主管部门", "会同有关行政主管部门", "建立建设单位、物业服务企业信用监管制度"⟩
theorem rule_b4d71d310d83_75 (e : Evidence) :
    review check_b4d71d310d83_75 e = .complete ↔ fulfilled check_b4d71d310d83_75 e :=
  complete_iff check_b4d71d310d83_75 e
example : tests check_b4d71d310d83_75 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第二十四条（节选）　有关区（县、市）、乡镇人民政府、街道办事处应当定期组织清理辖区内余姚江水面漂浮物和水下沉积物。
周期办理
-/
def check_9ffaadf3ac04_24 : Rule := ⟨.period, "有关区（县、市）、乡镇人民政府、街道办事处", "定期", "组织清理辖区内余姚江水面漂浮物和水下沉积物"⟩
theorem rule_9ffaadf3ac04_24 (e : Evidence) :
    review check_9ffaadf3ac04_24 e = .complete ↔ fulfilled check_9ffaadf3ac04_24 e :=
  complete_iff check_9ffaadf3ac04_24 e
example : tests check_9ffaadf3ac04_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第二十五条（节选）　排污单位发生水污染事故，应当立即启动本单位的应急方案，
立即办理
-/
def check_9ffaadf3ac04_25 : Rule := ⟨.time, "排污单位发生水污染事故，", "立即", "启动本单位的应急方案"⟩
theorem rule_9ffaadf3ac04_25 (e : Evidence) :
    review check_9ffaadf3ac04_25 e = .complete ↔ fulfilled check_9ffaadf3ac04_25 e :=
  complete_iff check_9ffaadf3ac04_25 e
example : tests check_9ffaadf3ac04_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第二十三条（节选）　消防救援机构负责监督检查，发现公共消火栓不能正常使用的，应当及时通知维护管理单位采取措施，
及时办理
-/
def check_6a34b440c0dd_23 : Rule := ⟨.time, "消防救援机构负责监督检查，发现公共消火栓不能正常使用的，", "及时", "通知维护管理单位采取措施"⟩
theorem rule_6a34b440c0dd_23 (e : Evidence) :
    review check_6a34b440c0dd_23 e = .complete ↔ fulfilled check_6a34b440c0dd_23 e :=
  complete_iff check_6a34b440c0dd_23 e
example : tests check_6a34b440c0dd_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第二十四条（节选）　市、区（县、市）供水主管部门应当会同同级应急管理、卫生健康等主管部门编制供水应急预案，
会同办理
-/
def check_6a34b440c0dd_24 : Rule := ⟨.joint, "市、区（县、市）供水主管部门", "会同同级应急管理、卫生健康等主管部门", "编制供水应急预案"⟩
theorem rule_6a34b440c0dd_24 (e : Evidence) :
    review check_6a34b440c0dd_24 e = .complete ↔ fulfilled check_6a34b440c0dd_24 e :=
  complete_iff check_6a34b440c0dd_24 e
example : tests check_6a34b440c0dd_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第十六条（节选）　市建设主管部门应当会同有关部门制定具体优惠措施，
会同办理
-/
def check_26dac7a75827_16 : Rule := ⟨.joint, "市建设主管部门", "会同有关部门", "制定具体优惠措施"⟩
theorem rule_26dac7a75827_16 (e : Evidence) :
    review check_26dac7a75827_16 e = .complete ↔ fulfilled check_26dac7a75827_16 e :=
  complete_iff check_26dac7a75827_16 e
example : tests check_26dac7a75827_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第十九条（节选）　新闻出版主管部门应当会同文联等单位建立优秀本地出版物创作扶持机制，
会同办理
-/
def check_5d7c07634606_19 : Rule := ⟨.joint, "新闻出版主管部门", "会同文联等单位", "建立优秀本地出版物创作扶持机制"⟩
theorem rule_5d7c07634606_19 (e : Evidence) :
    review check_5d7c07634606_19 e = .complete ↔ fulfilled check_5d7c07634606_19 e :=
  complete_iff check_5d7c07634606_19 e
example : tests check_5d7c07634606_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第六条（节选）　市、县（市）交通运输主管部门应当会同规划、建设、公安、城市管理等部门编制公共汽车客运规划，
会同办理
-/
def check_0c395085d9ab_6 : Rule := ⟨.joint, "市、县（市）交通运输主管部门", "会同规划、建设、公安、城市管理等部门", "编制公共汽车客运规划"⟩
theorem rule_0c395085d9ab_6 (e : Evidence) :
    review check_0c395085d9ab_6 e = .complete ↔ fulfilled check_0c395085d9ab_6 e :=
  complete_iff check_0c395085d9ab_6 e
example : tests check_0c395085d9ab_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第十七条（节选）　各区县（市）公安机关应当会同农业农村部门建立统一的养犬管理服务场所，
会同办理
-/
def check_7b35da58f37a_17 : Rule := ⟨.joint, "各区县（市）公安机关", "会同农业农村部门", "建立统一的养犬管理服务场所"⟩
theorem rule_7b35da58f37a_17 (e : Evidence) :
    review check_7b35da58f37a_17 e = .complete ↔ fulfilled check_7b35da58f37a_17 e :=
  complete_iff check_7b35da58f37a_17 e
example : tests check_7b35da58f37a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第二十六条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_7b35da58f37a_26 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_7b35da58f37a_26 (e : Evidence) :
    review check_7b35da58f37a_26 e = .complete ↔ fulfilled check_7b35da58f37a_26 e :=
  complete_iff check_7b35da58f37a_26 e
example : tests check_7b35da58f37a_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第二十一条（节选）　市再生资源回收主管部门应当根据有关规定制定并公布低附加值再生资源目录。
依指定依据办理
-/
def check_d560f8826a40_21 : Rule := ⟨.basis, "市再生资源回收主管部门", "根据有关规定", "制定并公布低附加值再生资源目录"⟩
theorem rule_d560f8826a40_21 (e : Evidence) :
    review check_d560f8826a40_21 e = .complete ↔ fulfilled check_d560f8826a40_21 e :=
  complete_iff check_d560f8826a40_21 e
example : tests check_d560f8826a40_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第三十九条（节选）　有关部门和单位应当及时受理、依法处理投诉和举报，
及时办理
-/
def check_51ede8742c23_39 : Rule := ⟨.time, "有关部门和单位", "及时", "受理、依法处理投诉和举报"⟩
theorem rule_51ede8742c23_39 (e : Evidence) :
    review check_51ede8742c23_39 e = .complete ↔ fulfilled check_51ede8742c23_39 e :=
  complete_iff check_51ede8742c23_39 e
example : tests check_51ede8742c23_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第二十五条（节选）　退出营运的车辆，出租汽车经营者应当及时拆除计价器、顶灯等出租汽车专用装置，
及时办理
-/
def check_3235b669d0ec_25 : Rule := ⟨.time, "退出营运的车辆，出租汽车经营者", "及时", "拆除计价器、顶灯等出租汽车专用装置"⟩
theorem rule_3235b669d0ec_25 (e : Evidence) :
    review check_3235b669d0ec_25 e = .complete ↔ fulfilled check_3235b669d0ec_25 e :=
  complete_iff check_3235b669d0ec_25 e
example : tests check_3235b669d0ec_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第六条（节选）　立法规划项目库和年度立法计划应当及时向社会公布。
及时办理
-/
def check_ff1c158752a9_6 : Rule := ⟨.time, "立法规划项目库和年度立法计划", "及时", "向社会公布"⟩
theorem rule_ff1c158752a9_6 (e : Evidence) :
    review check_ff1c158752a9_6 e = .complete ↔ fulfilled check_ff1c158752a9_6 e :=
  complete_iff check_ff1c158752a9_6 e
example : tests check_ff1c158752a9_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第六十三条（节选）　有关机关和单位为执行地方性法规而制定的实施办法等，应当及时报常务委员会备案。
及时办理
-/
def check_ff1c158752a9_63 : Rule := ⟨.time, "有关机关和单位为执行地方性法规而制定的实施办法等，", "及时", "报常务委员会备案"⟩
theorem rule_ff1c158752a9_63 (e : Evidence) :
    review check_ff1c158752a9_63 e = .complete ↔ fulfilled check_ff1c158752a9_63 e :=
  complete_iff check_ff1c158752a9_63 e
example : tests check_ff1c158752a9_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第七条（节选）　公立医疗机构应当按照国家、省和本市有关规定参加医疗责任保险,鼓励其他医疗机构自愿参加医疗责任保险。
依指定依据办理
-/
def check_50d1ce11ad48_7 : Rule := ⟨.basis, "公立医疗机构", "按照国家、省和本市有关规定", "参加医疗责任保险,鼓励其他医疗机构自愿参加医疗责任保险"⟩
theorem rule_50d1ce11ad48_7 (e : Evidence) :
    review check_50d1ce11ad48_7 e = .complete ↔ fulfilled check_50d1ce11ad48_7 e :=
  complete_iff check_50d1ce11ad48_7 e
example : tests check_50d1ce11ad48_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第十三条（节选）　市住房和城乡建设、文物等主管部门应当定期普查本市历史文化遗产，
周期办理
-/
def check_584f3ba643b1_13 : Rule := ⟨.period, "市住房和城乡建设、文物等主管部门", "定期", "普查本市历史文化遗产"⟩
theorem rule_584f3ba643b1_13 (e : Evidence) :
    review check_584f3ba643b1_13 e = .complete ↔ fulfilled check_584f3ba643b1_13 e :=
  complete_iff check_584f3ba643b1_13 e
example : tests check_584f3ba643b1_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第四十六条（节选）　市和区（县、市）历史建筑保护主管部门应当会同同级文物主管部门对具有保护价值的建（构）筑物进行定期普查，
会同办理
-/
def check_584f3ba643b1_46 : Rule := ⟨.joint, "市和区（县、市）历史建筑保护主管部门", "会同同级文物主管部门", "对具有保护价值的建（构）筑物进行定期普查"⟩
theorem rule_584f3ba643b1_46 (e : Evidence) :
    review check_584f3ba643b1_46 e = .complete ↔ fulfilled check_584f3ba643b1_46 e :=
  complete_iff check_584f3ba643b1_46 e
example : tests check_584f3ba643b1_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第五十条（节选）　市和区（县、市）住房和城乡建设主管部门应当会同教育、人力社保、农业农村等主管部门组织传统工匠和基层管理人员专业培训，
会同办理
-/
def check_584f3ba643b1_50 : Rule := ⟨.joint, "市和区（县、市）住房和城乡建设主管部门", "会同教育、人力社保、农业农村等主管部门", "组织传统工匠和基层管理人员专业培训"⟩
theorem rule_584f3ba643b1_50 (e : Evidence) :
    review check_584f3ba643b1_50 e = .complete ↔ fulfilled check_584f3ba643b1_50 e :=
  complete_iff check_584f3ba643b1_50 e
example : tests check_584f3ba643b1_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第二十二条（节选）　古树名木疑似死亡的，古树名木主管部门应当及时组织专家进行核实，
及时办理
-/
def check_e3bf2e6c2ac3_22 : Rule := ⟨.time, "古树名木疑似死亡的，古树名木主管部门", "及时", "组织专家进行核实"⟩
theorem rule_e3bf2e6c2ac3_22 (e : Evidence) :
    review check_e3bf2e6c2ac3_22 e = .complete ↔ fulfilled check_e3bf2e6c2ac3_22 e :=
  complete_iff check_e3bf2e6c2ac3_22 e
example : tests check_e3bf2e6c2ac3_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第十六条（节选）　市人民政府应当根据法律、法规和国家、省有关规定建立相关专项规划的目录清单管理制度。
依指定依据办理
-/
def check_b3a1bd18e58b_16 : Rule := ⟨.basis, "市人民政府", "根据法律、法规和国家、省有关规定", "建立相关专项规划的目录清单管理制度"⟩
theorem rule_b3a1bd18e58b_16 (e : Evidence) :
    review check_b3a1bd18e58b_16 e = .complete ↔ fulfilled check_b3a1bd18e58b_16 e :=
  complete_iff check_b3a1bd18e58b_16 e
example : tests check_b3a1bd18e58b_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第三十三条（节选）　生态修复情况应当及时向社会公开。
及时办理
-/
def check_b3a1bd18e58b_33 : Rule := ⟨.time, "生态修复情况", "及时", "向社会公开"⟩
theorem rule_b3a1bd18e58b_33 (e : Evidence) :
    review check_b3a1bd18e58b_33 e = .complete ↔ fulfilled check_b3a1bd18e58b_33 e :=
  complete_iff check_b3a1bd18e58b_33 e
example : tests check_b3a1bd18e58b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第六十条（节选）　自然资源和规划主管部门和镇（乡）人民政府、街道办事处应当及时将违法建筑处置决定及其执行情况，
及时办理
-/
def check_b3a1bd18e58b_60 : Rule := ⟨.time, "自然资源和规划主管部门和镇（乡）人民政府、街道办事处", "及时", "将违法建筑处置决定及其执行情况"⟩
theorem rule_b3a1bd18e58b_60 (e : Evidence) :
    review check_b3a1bd18e58b_60 e = .complete ↔ fulfilled check_b3a1bd18e58b_60 e :=
  complete_iff check_b3a1bd18e58b_60 e
example : tests check_b3a1bd18e58b_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第二十九条（节选）　地名行政主管部门应当会同文广旅游等相关主管部门建立历史地名标识系统，
会同办理
-/
def check_f0863ea7d5ca_29 : Rule := ⟨.joint, "地名行政主管部门", "会同文广旅游等相关主管部门", "建立历史地名标识系统"⟩
theorem rule_f0863ea7d5ca_29 (e : Evidence) :
    review check_f0863ea7d5ca_29 e = .complete ↔ fulfilled check_f0863ea7d5ca_29 e :=
  complete_iff check_f0863ea7d5ca_29 e
example : tests check_f0863ea7d5ca_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第十条（节选）　有关部门和单位应当依照法律、法规的规定向公民、法人和其他组织采集地理信息数据；
依指定依据办理
-/
def check_e85c6ecd56fb_10 : Rule := ⟨.basis, "有关部门和单位", "依照法律、法规的规定", "向公民、法人和其他组织采集地理信息数据"⟩
theorem rule_e85c6ecd56fb_10 (e : Evidence) :
    review check_e85c6ecd56fb_10 e = .complete ↔ fulfilled check_e85c6ecd56fb_10 e :=
  complete_iff check_e85c6ecd56fb_10 e
example : tests check_e85c6ecd56fb_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第二十八条（节选）　接到举报的政府和有关部门应当及时依法处理。
及时办理
-/
def check_e85c6ecd56fb_28 : Rule := ⟨.time, "接到举报的政府和有关部门", "及时", "依法处理"⟩
theorem rule_e85c6ecd56fb_28 (e : Evidence) :
    review check_e85c6ecd56fb_28 e = .complete ↔ fulfilled check_e85c6ecd56fb_28 e :=
  complete_iff check_e85c6ecd56fb_28 e
example : tests check_e85c6ecd56fb_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第十七条（节选）　市和区（县、市）网格化主管单位应当会同同级大数据等部门加强基层智治综合应用建设。
会同办理
-/
def check_17b46ae77474_17 : Rule := ⟨.joint, "市和区（县、市）网格化主管单位", "会同同级大数据等部门", "加强基层智治综合应用建设"⟩
theorem rule_17b46ae77474_17 (e : Evidence) :
    review check_17b46ae77474_17 e = .complete ↔ fulfilled check_17b46ae77474_17 e :=
  complete_iff check_17b46ae77474_17 e
example : tests check_17b46ae77474_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第十七条（节选）　对房屋使用安全责任人查阅、利用与其房屋相关的档案资料，应当免费提供服务。
免费办理
-/
def check_2106932b6914_17 : Rule := ⟨.free, "对房屋使用安全责任人查阅、利用与其房屋相关的档案资料，", "免费", "提供服务"⟩
theorem rule_2106932b6914_17 (e : Evidence) :
    review check_2106932b6914_17 e = .complete ↔ fulfilled check_2106932b6914_17 e :=
  complete_iff check_2106932b6914_17 e
example : tests check_2106932b6914_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第三十三条（节选）　因突发事件或者自然灾害导致房屋处于危险状态的，县（市）区住房和城乡建设行政主管部门或者镇（乡）人民政府、街道办事处应当及时组织房屋安全鉴定机构进行鉴定。
及时办理
-/
def check_2106932b6914_33 : Rule := ⟨.time, "因突发事件或者自然灾害导致房屋处于危险状态的，县（市）区住房和城乡建设行政主管部门或者镇（乡）人民政府、街道办事处", "及时", "组织房屋安全鉴定机构进行鉴定"⟩
theorem rule_2106932b6914_33 (e : Evidence) :
    review check_2106932b6914_33 e = .complete ↔ fulfilled check_2106932b6914_33 e :=
  complete_iff check_2106932b6914_33 e
example : tests check_2106932b6914_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第四十七条（节选）　对在应急检查中发现房屋存在重大险情，随时可能丧失结构稳定和承载能力、出现房屋坍塌等情形的，相关县（市）区住房和城乡建设行政主管部门、镇（乡）人民政府、街道办事处应当立即采取设置警示标志等安全防范措施，
立即办理
-/
def check_2106932b6914_47 : Rule := ⟨.time, "对在应急检查中发现房屋存在重大险情，随时可能丧失结构稳定和承载能力、出现房屋坍塌等情形的，相关县（市）区住房和城乡建设行政主管部门、镇（乡）人民政府、街道办事处", "立即", "采取设置警示标志等安全防范措施"⟩
theorem rule_2106932b6914_47 (e : Evidence) :
    review check_2106932b6914_47 e = .complete ↔ fulfilled check_2106932b6914_47 e :=
  complete_iff check_2106932b6914_47 e
example : tests check_2106932b6914_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第三十九条（节选）　排水主管部门、综合行政执法部门应当会同生态环境、公安等部门建立共同参与、协同配合、信息共享的排水执法协作机制，
会同办理
-/
def check_6ce645655e0c_39 : Rule := ⟨.joint, "排水主管部门、综合行政执法部门", "会同生态环境、公安等部门", "建立共同参与、协同配合、信息共享的排水执法协作机制"⟩
theorem rule_6ce645655e0c_39 (e : Evidence) :
    review check_6ce645655e0c_39 e = .complete ↔ fulfilled check_6ce645655e0c_39 e :=
  complete_iff check_6ce645655e0c_39 e
example : tests check_6ce645655e0c_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第四十条（节选）　有关方面接到投诉、举报后,应当及时受理、处理并将处理结果向投诉人、举报人反馈。
及时办理
-/
def check_6ce645655e0c_40 : Rule := ⟨.time, "有关方面接到投诉、举报后,", "及时", "受理、处理并将处理结果向投诉人、举报人反馈"⟩
theorem rule_6ce645655e0c_40 (e : Evidence) :
    review check_6ce645655e0c_40 e = .complete ↔ fulfilled check_6ce645655e0c_40 e :=
  complete_iff check_6ce645655e0c_40 e
example : tests check_6ce645655e0c_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第十四条（节选）　市和区（县、市）卫生健康主管部门应当每年向全社会公布基本公共卫生服务项目和相关内容。
逐年办理
-/
def check_13ec7d6d111d_14 : Rule := ⟨.period, "市和区（县、市）卫生健康主管部门", "每年", "向全社会公布基本公共卫生服务项目和相关内容"⟩
theorem rule_13ec7d6d111d_14 (e : Evidence) :
    review check_13ec7d6d111d_14 e = .complete ↔ fulfilled check_13ec7d6d111d_14 e :=
  complete_iff check_13ec7d6d111d_14 e
example : tests check_13ec7d6d111d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第十三条（节选）　市环境保护主管部门应当会同相关部门建立本市重点大气污染物排放总量指标交易制度。
会同办理
-/
def check_32273f68a95a_13 : Rule := ⟨.joint, "市环境保护主管部门", "会同相关部门", "建立本市重点大气污染物排放总量指标交易制度"⟩
theorem rule_32273f68a95a_13 (e : Evidence) :
    review check_32273f68a95a_13 e = .complete ↔ fulfilled check_32273f68a95a_13 e :=
  complete_iff check_32273f68a95a_13 e
example : tests check_32273f68a95a_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第二十条（节选）　在发生或者可能发生大气污染事故时，有关单位应当立即启动具体应急预案，
立即办理
-/
def check_32273f68a95a_20 : Rule := ⟨.time, "在发生或者可能发生大气污染事故时，有关单位", "立即", "启动具体应急预案"⟩
theorem rule_32273f68a95a_20 (e : Evidence) :
    review check_32273f68a95a_20 e = .complete ↔ fulfilled check_32273f68a95a_20 e :=
  complete_iff check_32273f68a95a_20 e
example : tests check_32273f68a95a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第二十九条（节选）　储油储气库、加油加气站、油品运输车辆、原油和成品油码头等，在不影响油品质量和安全的情况下，应当按照国家有关规定配备相应的油气回收装置并保持正常使用。
依指定依据办理
-/
def check_32273f68a95a_29 : Rule := ⟨.basis, "储油储气库、加油加气站、油品运输车辆、原油和成品油码头等，在不影响油品质量和安全的情况下，", "按照国家有关规定", "配备相应的油气回收装置并保持正常使用"⟩
theorem rule_32273f68a95a_29 (e : Evidence) :
    review check_32273f68a95a_29 e = .complete ↔ fulfilled check_32273f68a95a_29 e :=
  complete_iff check_32273f68a95a_29 e
example : tests check_32273f68a95a_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第四十七条（节选）　矿山关闭后应当及时进行生态修复。
及时办理
-/
def check_32273f68a95a_47 : Rule := ⟨.time, "矿山关闭后", "及时", "进行生态修复"⟩
theorem rule_32273f68a95a_47 (e : Evidence) :
    review check_32273f68a95a_47 e = .complete ↔ fulfilled check_32273f68a95a_47 e :=
  complete_iff check_32273f68a95a_47 e
example : tests check_32273f68a95a_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第十二条（节选）　申请筹设民办学前教育机构的，还应当依照有关法律、法规的规定办理筹设手续。
依指定依据办理
-/
def check_7fec29b3729d_12 : Rule := ⟨.basis, "申请筹设民办学前教育机构的，还", "依照有关法律、法规的规定", "办理筹设手续"⟩
theorem rule_7fec29b3729d_12 (e : Evidence) :
    review check_7fec29b3729d_12 e = .complete ↔ fulfilled check_7fec29b3729d_12 e :=
  complete_iff check_7fec29b3729d_12 e
example : tests check_7fec29b3729d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第二十八条（节选）　文广旅游主管部门应当会同有关部门对在上述范围内已设立的相关场所依法进行清理。
会同办理
-/
def check_d0bbd11e06a9_28 : Rule := ⟨.joint, "文广旅游主管部门", "会同有关部门", "对在上述范围内已设立的相关场所依法进行清理"⟩
theorem rule_d0bbd11e06a9_28 (e : Evidence) :
    review check_d0bbd11e06a9_28 e = .complete ↔ fulfilled check_d0bbd11e06a9_28 e :=
  complete_iff check_d0bbd11e06a9_28 e
example : tests check_d0bbd11e06a9_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第三十九条（节选）　在学校安全事故处理期间，公安机关接到报警后，应当及时组织警力赶赴现场，
及时办理
-/
def check_d0bbd11e06a9_39 : Rule := ⟨.time, "在学校安全事故处理期间，公安机关接到报警后，", "及时", "组织警力赶赴现场"⟩
theorem rule_d0bbd11e06a9_39 (e : Evidence) :
    review check_d0bbd11e06a9_39 e = .complete ↔ fulfilled check_d0bbd11e06a9_39 e :=
  complete_iff check_d0bbd11e06a9_39 e
example : tests check_d0bbd11e06a9_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第三十四条（节选）　城乡规划、民政、财政等部门应当及时对居家养老服务用房的配置及利用状况、政府提供居家养老服务项目的绩效状况、社会满意度等进行全面评估，
及时办理
-/
def check_ee6df81f37b6_34 : Rule := ⟨.time, "城乡规划、民政、财政等部门", "及时", "对居家养老服务用房的配置及利用状况、政府提供居家养老服务项目的绩效状况、社会满意度等进行全面评估"⟩
theorem rule_ee6df81f37b6_34 (e : Evidence) :
    review check_ee6df81f37b6_34 e = .complete ↔ fulfilled check_ee6df81f37b6_34 e :=
  complete_iff check_ee6df81f37b6_34 e
example : tests check_ee6df81f37b6_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第二十条（节选）　被调查的用人单位有关负责人及其他有关人员应当如实回答询问，
如实提供
-/
def check_832f856add25_20 : Rule := ⟨.truthful, "被调查的用人单位有关负责人及其他有关人员", "如实", "回答询问"⟩
theorem rule_832f856add25_20 (e : Evidence) :
    review check_832f856add25_20 e = .complete ↔ fulfilled check_832f856add25_20 e :=
  complete_iff check_832f856add25_20 e
example : tests check_832f856add25_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第二十四条（节选）　对严重侵犯职工合法权益的事件，应当及时向上级工会及其劳动保障法律监督委员会和当地有管辖权的政府部门报告，
及时办理
-/
def check_832f856add25_24 : Rule := ⟨.time, "对严重侵犯职工合法权益的事件，", "及时", "向上级工会及其劳动保障法律监督委员会和当地有管辖权的政府部门报告"⟩
theorem rule_832f856add25_24 (e : Evidence) :
    review check_832f856add25_24 e = .complete ↔ fulfilled check_832f856add25_24 e :=
  complete_iff check_832f856add25_24 e
example : tests check_832f856add25_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第十七条（节选）　主要街道和重点区域建筑物、构筑物的所有者、使用者或者管理者应当定期对建筑物、构筑物的外立面进行清洗、修饰，
周期办理
-/
def check_df9634484fae_17 : Rule := ⟨.period, "主要街道和重点区域建筑物、构筑物的所有者、使用者或者管理者", "定期", "对建筑物、构筑物的外立面进行清洗、修饰"⟩
theorem rule_df9634484fae_17 (e : Evidence) :
    review check_df9634484fae_17 e = .complete ↔ fulfilled check_df9634484fae_17 e :=
  complete_iff check_df9634484fae_17 e
example : tests check_df9634484fae_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第二十一条（节选）　主要街道两侧和重要景观区域内的建筑物、构筑物和公共设施应当按照市、县（市）人民政府的规定设置景观灯光设施。
依指定依据办理
-/
def check_df9634484fae_21 : Rule := ⟨.basis, "主要街道两侧和重要景观区域内的建筑物、构筑物和公共设施", "按照市、县（市）人民政府的规定", "设置景观灯光设施"⟩
theorem rule_df9634484fae_21 (e : Evidence) :
    review check_df9634484fae_21 e = .complete ↔ fulfilled check_df9634484fae_21 e :=
  complete_iff check_df9634484fae_21 e
example : tests check_df9634484fae_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第十二条（节选）　市政设施工程的勘察、设计、施工、监理、检测应当按照有关规定进行招标投标，
依指定依据办理
-/
def check_d9814042bbfa_12 : Rule := ⟨.basis, "市政设施工程的勘察、设计、施工、监理、检测", "按照有关规定", "进行招标投标"⟩
theorem rule_d9814042bbfa_12 (e : Evidence) :
    review check_d9814042bbfa_12 e = .complete ↔ fulfilled check_d9814042bbfa_12 e :=
  complete_iff check_d9814042bbfa_12 e
example : tests check_d9814042bbfa_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第十四条（节选）　政府投资和社会捐赠建设的市政设施，建设单位应当及时移交市政设施主管部门管理。
及时办理
-/
def check_d9814042bbfa_14 : Rule := ⟨.time, "政府投资和社会捐赠建设的市政设施，建设单位", "及时", "移交市政设施主管部门管理"⟩
theorem rule_d9814042bbfa_14 (e : Evidence) :
    review check_d9814042bbfa_14 e = .complete ↔ fulfilled check_d9814042bbfa_14 e :=
  complete_iff check_d9814042bbfa_14 e
example : tests check_d9814042bbfa_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第三十九条（节选）　因城市桥涵改建、扩建、维修需要拆除、迁移各种附属设施的，产权人应当及时拆除、迁移，
及时办理
-/
def check_d9814042bbfa_39 : Rule := ⟨.time, "因城市桥涵改建、扩建、维修需要拆除、迁移各种附属设施的，产权人", "及时", "拆除、迁移"⟩
theorem rule_d9814042bbfa_39 (e : Evidence) :
    review check_d9814042bbfa_39 e = .complete ↔ fulfilled check_d9814042bbfa_39 e :=
  complete_iff check_d9814042bbfa_39 e
example : tests check_d9814042bbfa_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第二十一条（节选）　发现错误播放或者非法信息侵入的，应当立即停止播放，
立即办理
-/
def check_645e77e2a964_21 : Rule := ⟨.time, "发现错误播放或者非法信息侵入的，", "立即", "停止播放"⟩
theorem rule_645e77e2a964_21 (e : Evidence) :
    review check_645e77e2a964_21 e = .complete ↔ fulfilled check_645e77e2a964_21 e :=
  complete_iff check_645e77e2a964_21 e
example : tests check_645e77e2a964_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第十八条（节选）　施工单位应当及时分拣、组织清运建设工程垃圾，
及时办理
-/
def check_4308aac2db1e_18 : Rule := ⟨.time, "施工单位", "及时", "分拣、组织清运建设工程垃圾"⟩
theorem rule_4308aac2db1e_18 (e : Evidence) :
    review check_4308aac2db1e_18 e = .complete ↔ fulfilled check_4308aac2db1e_18 e :=
  complete_iff check_4308aac2db1e_18 e
example : tests check_4308aac2db1e_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第三十一条（节选）　直接利用、资源化利用企业应当及时将相关协议信息在建筑垃圾管理服务信息平台登记。
及时办理
-/
def check_4308aac2db1e_31 : Rule := ⟨.time, "直接利用、资源化利用企业", "及时", "将相关协议信息在建筑垃圾管理服务信息平台登记"⟩
theorem rule_4308aac2db1e_31 (e : Evidence) :
    review check_4308aac2db1e_31 e = .complete ↔ fulfilled check_4308aac2db1e_31 e :=
  complete_iff check_4308aac2db1e_31 e
example : tests check_4308aac2db1e_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第三十六条（节选）　住房和城乡建设、交通运输、水利等主管部门在依法履行施工质量安全检查职责时，发现建筑垃圾违法行为的，应当及时处理或者通报市容环境卫生主管部门处理。
及时办理
-/
def check_4308aac2db1e_36 : Rule := ⟨.time, "住房和城乡建设、交通运输、水利等主管部门在依法履行施工质量安全检查职责时，发现建筑垃圾违法行为的，", "及时", "处理或者通报市容环境卫生主管部门处理"⟩
theorem rule_4308aac2db1e_36 (e : Evidence) :
    review check_4308aac2db1e_36 e = .complete ↔ fulfilled check_4308aac2db1e_36 e :=
  complete_iff check_4308aac2db1e_36 e
example : tests check_4308aac2db1e_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第十五条（节选）　征收土地申请经依法批准并发布征收土地公告后，对个别未达成征地房屋补偿安置协议的，市、区（县、市）人民政府应当根据国家和省有关规定作出征地补偿安置决定。
依指定依据办理
-/
def check_1c9aab94460e_15 : Rule := ⟨.basis, "征收土地申请经依法批准并发布征收土地公告后，对个别未达成征地房屋补偿安置协议的，市、区（县、市）人民政府", "根据国家和省有关规定", "作出征地补偿安置决定"⟩
theorem rule_1c9aab94460e_15 (e : Evidence) :
    review check_1c9aab94460e_15 e = .complete ↔ fulfilled check_1c9aab94460e_15 e :=
  complete_iff check_1c9aab94460e_15 e
example : tests check_1c9aab94460e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第二十四条（节选）　市民政部门应当会同财政部门设立慈善事业引导资金，
会同办理
-/
def check_f432637d663b_24 : Rule := ⟨.joint, "市民政部门", "会同财政部门", "设立慈善事业引导资金"⟩
theorem rule_f432637d663b_24 (e : Evidence) :
    review check_f432637d663b_24 e = .complete ↔ fulfilled check_f432637d663b_24 e :=
  complete_iff check_f432637d663b_24 e
example : tests check_f432637d663b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第二十五条（节选）　市民政部门应当会同人力资源和社会保障等部门加强对慈善从业人员的职业教育和技能培训，
会同办理
-/
def check_f432637d663b_25 : Rule := ⟨.joint, "市民政部门", "会同人力资源和社会保障等部门", "加强对慈善从业人员的职业教育和技能培训"⟩
theorem rule_f432637d663b_25 (e : Evidence) :
    review check_f432637d663b_25 e = .complete ↔ fulfilled check_f432637d663b_25 e :=
  complete_iff check_f432637d663b_25 e
example : tests check_f432637d663b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第二十九条（节选）　市民政部门应当定期向社会发布本市慈善事业发展指数。
周期办理
-/
def check_f432637d663b_29 : Rule := ⟨.period, "市民政部门", "定期", "向社会发布本市慈善事业发展指数"⟩
theorem rule_f432637d663b_29 (e : Evidence) :
    review check_f432637d663b_29 e = .complete ↔ fulfilled check_f432637d663b_29 e :=
  complete_iff check_f432637d663b_29 e
example : tests check_f432637d663b_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第三十条（节选）　市和区（县、市）民政部门应当会同公安、财政、税务、金融监管等部门加强对慈善组织和慈善活动的日常监督检查，
会同办理
-/
def check_f432637d663b_30 : Rule := ⟨.joint, "市和区（县、市）民政部门", "会同公安、财政、税务、金融监管等部门", "加强对慈善组织和慈善活动的日常监督检查"⟩
theorem rule_f432637d663b_30 (e : Evidence) :
    review check_f432637d663b_30 e = .complete ↔ fulfilled check_f432637d663b_30 e :=
  complete_iff check_f432637d663b_30 e
example : tests check_f432637d663b_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第四十条（节选）　市和区（县、市）人力资源和社会保障部门应当会同有关部门完善数据领域人才专业技术职称评审制度，
会同办理
-/
def check_17a0f069791d_40 : Rule := ⟨.joint, "市和区（县、市）人力资源和社会保障部门", "会同有关部门", "完善数据领域人才专业技术职称评审制度"⟩
theorem rule_17a0f069791d_40 (e : Evidence) :
    review check_17a0f069791d_40 e = .complete ↔ fulfilled check_17a0f069791d_40 e :=
  complete_iff check_17a0f069791d_40 e
example : tests check_17a0f069791d_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第四十二条（节选）　市和区（县、市）市场监督管理部门应当会同有关部门建立健全数据相关知识产权协同保护机制，
会同办理
-/
def check_17a0f069791d_42 : Rule := ⟨.joint, "市和区（县、市）市场监督管理部门", "会同有关部门", "建立健全数据相关知识产权协同保护机制"⟩
theorem rule_17a0f069791d_42 (e : Evidence) :
    review check_17a0f069791d_42 e = .complete ↔ fulfilled check_17a0f069791d_42 e :=
  complete_iff check_17a0f069791d_42 e
example : tests check_17a0f069791d_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第十八条（节选）　符合相关标准条件的机场、车站、码头、医疗机构、大型商场等公共场所和女职工集中的国家机关、企业事业单位，应当按照有关规定配备独立的母婴室。
依指定依据办理
-/
def check_c76c2ac3b521_18 : Rule := ⟨.basis, "符合相关标准条件的机场、车站、码头、医疗机构、大型商场等公共场所和女职工集中的国家机关、企业事业单位，", "按照有关规定", "配备独立的母婴室"⟩
theorem rule_c76c2ac3b521_18 (e : Evidence) :
    review check_c76c2ac3b521_18 e = .complete ↔ fulfilled check_c76c2ac3b521_18 e :=
  complete_iff check_c76c2ac3b521_18 e
example : tests check_c76c2ac3b521_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第五条（节选）　对需要更名的不可移动文物，应当及时做好更名工作。
及时办理
-/
def check_0620c51a80d2_5 : Rule := ⟨.time, "对需要更名的不可移动文物，", "及时", "做好更名工作"⟩
theorem rule_0620c51a80d2_5 (e : Evidence) :
    review check_0620c51a80d2_5 e = .complete ↔ fulfilled check_0620c51a80d2_5 e :=
  complete_iff check_0620c51a80d2_5 e
example : tests check_0620c51a80d2_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文节选
第十条（节选）　生态环境主管部门应当会同住房和城乡建设、公安、交通运输、水利、综合执法等部门建立健全信息共享和执法协作机制，
会同办理
-/
def check_ded307e0fa1f_10 : Rule := ⟨.joint, "生态环境主管部门", "会同住房和城乡建设、公安、交通运输、水利、综合执法等部门", "建立健全信息共享和执法协作机制"⟩
theorem rule_ded307e0fa1f_10 (e : Evidence) :
    review check_ded307e0fa1f_10 e = .complete ↔ fulfilled check_ded307e0fa1f_10 e :=
  complete_iff check_ded307e0fa1f_10 e
example : tests check_ded307e0fa1f_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第二十六条（节选）　档案馆和其他档案工作机构要定期对档案进行检查，对破损、霉变、褪色或者字迹模糊的档案，应当及时采取修补、复制等补救措施。
及时办理
-/
def check_3cae32e0732e_26 : Rule := ⟨.time, "档案馆和其他档案工作机构要定期对档案进行检查，对破损、霉变、褪色或者字迹模糊的档案，", "及时", "采取修补、复制等补救措施"⟩
theorem rule_3cae32e0732e_26 (e : Evidence) :
    review check_3cae32e0732e_26 e = .complete ↔ fulfilled check_3cae32e0732e_26 e :=
  complete_iff check_3cae32e0732e_26 e
example : tests check_3cae32e0732e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第十条（节选）　气候资源监测活动所获得的气象探测资料，应当按照国家规定向有关气象主管机构汇交。
依指定依据办理
-/
def check_ef22c24a3374_10 : Rule := ⟨.basis, "气候资源监测活动所获得的气象探测资料，", "按照国家规定", "向有关气象主管机构汇交"⟩
theorem rule_ef22c24a3374_10 (e : Evidence) :
    review check_ef22c24a3374_10 e = .complete ↔ fulfilled check_ef22c24a3374_10 e :=
  complete_iff check_ef22c24a3374_10 e
example : tests check_ef22c24a3374_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第二十九条（节选）　城乡规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目应当按照国家和省有关规定开展气候可行性论证，
依指定依据办理
-/
def check_ef22c24a3374_29 : Rule := ⟨.basis, "城乡规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目", "按照国家和省有关规定", "开展气候可行性论证"⟩
theorem rule_ef22c24a3374_29 (e : Evidence) :
    review check_ef22c24a3374_29 e = .complete ↔ fulfilled check_ef22c24a3374_29 e :=
  complete_iff check_ef22c24a3374_29 e
example : tests check_ef22c24a3374_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第十条（节选）　水行政主管部门应当会同有关部门确定地下水年度可开采总量、井点总体布局和取水层位，
会同办理
-/
def check_684860845023_10 : Rule := ⟨.joint, "水行政主管部门", "会同有关部门", "确定地下水年度可开采总量、井点总体布局和取水层位"⟩
theorem rule_684860845023_10 (e : Evidence) :
    review check_684860845023_10 e = .complete ↔ fulfilled check_684860845023_10 e :=
  complete_iff check_684860845023_10 e
example : tests check_684860845023_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第二十二条（节选）　区县（市）司法行政部门应当会同同级财政部门建立健全政府购买公共法律服务制度，
会同办理
-/
def check_baaeaea0ec70_22 : Rule := ⟨.joint, "区县（市）司法行政部门", "会同同级财政部门", "建立健全政府购买公共法律服务制度"⟩
theorem rule_baaeaea0ec70_22 (e : Evidence) :
    review check_baaeaea0ec70_22 e = .complete ↔ fulfilled check_baaeaea0ec70_22 e :=
  complete_iff check_baaeaea0ec70_22 e
example : tests check_baaeaea0ec70_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第五十条（节选）　任何单位和个人发现燃气事故或者可能引发燃气事故的预兆和隐患，应当立即向燃气主管部门或者消防救援机构报告。
立即办理
-/
def check_96e9ff15fea7_50 : Rule := ⟨.time, "任何单位和个人发现燃气事故或者可能引发燃气事故的预兆和隐患，", "立即", "向燃气主管部门或者消防救援机构报告"⟩
theorem rule_96e9ff15fea7_50 (e : Evidence) :
    review check_96e9ff15fea7_50 e = .complete ↔ fulfilled check_96e9ff15fea7_50 e :=
  complete_iff check_96e9ff15fea7_50 e
example : tests check_96e9ff15fea7_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第五十三条（节选）　燃气事故发生后，燃气经营者应当立即启动本单位燃气安全事故应急预案，
立即办理
-/
def check_96e9ff15fea7_53 : Rule := ⟨.time, "燃气事故发生后，燃气经营者", "立即", "启动本单位燃气安全事故应急预案"⟩
theorem rule_96e9ff15fea7_53 (e : Evidence) :
    review check_96e9ff15fea7_53 e = .complete ↔ fulfilled check_96e9ff15fea7_53 e :=
  complete_iff check_96e9ff15fea7_53 e
example : tests check_96e9ff15fea7_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第二十三条（节选）　对已经授予卫生城市（城镇）、卫生街道、卫生村、卫生单位等荣誉称号的，市和县（市）、区爱卫会应当根据有关规定进行暗访和定期复查，
依指定依据办理
-/
def check_6189c2d16e07_23 : Rule := ⟨.basis, "对已经授予卫生城市（城镇）、卫生街道、卫生村、卫生单位等荣誉称号的，市和县（市）、区爱卫会", "根据有关规定", "进行暗访和定期复查"⟩
theorem rule_6189c2d16e07_23 (e : Evidence) :
    review check_6189c2d16e07_23 e = .complete ↔ fulfilled check_6189c2d16e07_23 e :=
  complete_iff check_6189c2d16e07_23 e
example : tests check_6189c2d16e07_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第二十条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_2acdb610d04e_20 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_2acdb610d04e_20 (e : Evidence) :
    review check_2acdb610d04e_20 e = .complete ↔ fulfilled check_2acdb610d04e_20 e :=
  complete_iff check_2acdb610d04e_20 e
example : tests check_2acdb610d04e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第九条（节选）　企业生产、销售、进口被列入强制回收目录的产品和包装物，应当按照国家有关规定进行回收。
依指定依据办理
-/
def check_1532cc55f251_9 : Rule := ⟨.basis, "企业生产、销售、进口被列入强制回收目录的产品和包装物，", "按照国家有关规定", "进行回收"⟩
theorem rule_1532cc55f251_9 (e : Evidence) :
    review check_1532cc55f251_9 e = .complete ↔ fulfilled check_1532cc55f251_9 e :=
  complete_iff check_1532cc55f251_9 e
example : tests check_1532cc55f251_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第二十九条（节选）　海事法院应当会同有关部门完善涉外海事纠纷多元化解机制，
会同办理
-/
def check_0e4e72e7324c_29 : Rule := ⟨.joint, "海事法院", "会同有关部门", "完善涉外海事纠纷多元化解机制"⟩
theorem rule_0e4e72e7324c_29 (e : Evidence) :
    review check_0e4e72e7324c_29 e = .complete ↔ fulfilled check_0e4e72e7324c_29 e :=
  complete_iff check_0e4e72e7324c_29 e
example : tests check_0e4e72e7324c_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第十一条（节选）　拟定市公共信用信息补充目录草案，应当向社会公开征求意见。
社会公开
-/
def check_ad1ef6f1b9bd_11 : Rule := ⟨.publicNotice, "拟定市公共信用信息补充目录草案，", "向社会", "公开征求意见"⟩
theorem rule_ad1ef6f1b9bd_11 (e : Evidence) :
    review check_ad1ef6f1b9bd_11 e = .complete ↔ fulfilled check_ad1ef6f1b9bd_11 e :=
  complete_iff check_ad1ef6f1b9bd_11 e
example : tests check_ad1ef6f1b9bd_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第二十三条（节选）　拟定本市失信惩戒措施补充清单草案，应当向社会公开征求意见，
社会公开
-/
def check_ad1ef6f1b9bd_23 : Rule := ⟨.publicNotice, "拟定本市失信惩戒措施补充清单草案，", "向社会", "公开征求意见"⟩
theorem rule_ad1ef6f1b9bd_23 (e : Evidence) :
    review check_ad1ef6f1b9bd_23 e = .complete ↔ fulfilled check_ad1ef6f1b9bd_23 e :=
  complete_iff check_ad1ef6f1b9bd_23 e
example : tests check_ad1ef6f1b9bd_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第二十六条（节选）　行业信用指标体系、评价模型和评价结果等应当按照有关规定向社会公开。
依指定依据办理
-/
def check_ad1ef6f1b9bd_26 : Rule := ⟨.basis, "行业信用指标体系、评价模型和评价结果等", "按照有关规定", "向社会公开"⟩
theorem rule_ad1ef6f1b9bd_26 (e : Evidence) :
    review check_ad1ef6f1b9bd_26 e = .complete ↔ fulfilled check_ad1ef6f1b9bd_26 e :=
  complete_iff check_ad1ef6f1b9bd_26 e
example : tests check_ad1ef6f1b9bd_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第三十九条（节选）　市和区（县、市）人民政府应当定期组织对公共管理机构政务诚信建设以及落实行业信用建设管理职责等情况进行监督检查，
周期办理
-/
def check_ad1ef6f1b9bd_39 : Rule := ⟨.period, "市和区（县、市）人民政府", "定期", "组织对公共管理机构政务诚信建设以及落实行业信用建设管理职责等情况进行监督检查"⟩
theorem rule_ad1ef6f1b9bd_39 (e : Evidence) :
    review check_ad1ef6f1b9bd_39 e = .complete ↔ fulfilled check_ad1ef6f1b9bd_39 e :=
  complete_iff check_ad1ef6f1b9bd_39 e
example : tests check_ad1ef6f1b9bd_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第十五条（节选）　科普设施的管理者应当定期检查科普设施，
周期办理
-/
def check_60c958db5407_15 : Rule := ⟨.period, "科普设施的管理者", "定期", "检查科普设施"⟩
theorem rule_60c958db5407_15 (e : Evidence) :
    review check_60c958db5407_15 e = .complete ↔ fulfilled check_60c958db5407_15 e :=
  complete_iff check_60c958db5407_15 e
example : tests check_60c958db5407_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第二十一条（节选）　市和区县（市）广播电台、电视台、综合类报刊等媒体应当每年制作并免费发布一定比例的公益性科普广告。
逐年办理
-/
def check_60c958db5407_21 : Rule := ⟨.period, "市和区县（市）广播电台、电视台、综合类报刊等媒体", "每年", "制作并免费发布一定比例的公益性科普广告"⟩
theorem rule_60c958db5407_21 (e : Evidence) :
    review check_60c958db5407_21 e = .complete ↔ fulfilled check_60c958db5407_21 e :=
  complete_iff check_60c958db5407_21 e
example : tests check_60c958db5407_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第四十条（节选）　市和区（县、市）科技主管部门应当会同农业等相关部门建立健全科技特派员制度，
会同办理
-/
def check_934c12544aa9_40 : Rule := ⟨.joint, "市和区（县、市）科技主管部门", "会同农业等相关部门", "建立健全科技特派员制度"⟩
theorem rule_934c12544aa9_40 (e : Evidence) :
    review check_934c12544aa9_40 e = .complete ↔ fulfilled check_934c12544aa9_40 e :=
  complete_iff check_934c12544aa9_40 e
example : tests check_934c12544aa9_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第四十七条（节选）　市和区（县、市）投资促进主管部门应当会同科技、经济和信息化等部门完善招引政策措施，
会同办理
-/
def check_934c12544aa9_47 : Rule := ⟨.joint, "市和区（县、市）投资促进主管部门", "会同科技、经济和信息化等部门", "完善招引政策措施"⟩
theorem rule_934c12544aa9_47 (e : Evidence) :
    review check_934c12544aa9_47 e = .complete ↔ fulfilled check_934c12544aa9_47 e :=
  complete_iff check_934c12544aa9_47 e
example : tests check_934c12544aa9_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第十二条（节选）　设立心理健康咨询机构应当按照国家有关规定配备与该机构相适应的心理健康咨询服务人员。
依指定依据办理
-/
def check_37398e1d1bef_12 : Rule := ⟨.basis, "设立心理健康咨询机构", "按照国家有关规定", "配备与该机构相适应的心理健康咨询服务人员"⟩
theorem rule_37398e1d1bef_12 (e : Evidence) :
    review check_37398e1d1bef_12 e = .complete ↔ fulfilled check_37398e1d1bef_12 e :=
  complete_iff check_37398e1d1bef_12 e
example : tests check_37398e1d1bef_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第三十条（节选）　评估结果应当及时向社会公布。
及时办理
-/
def check_c6d7483ef278_30 : Rule := ⟨.time, "评估结果", "及时", "向社会公布"⟩
theorem rule_c6d7483ef278_30 (e : Evidence) :
    review check_c6d7483ef278_30 e = .complete ↔ fulfilled check_c6d7483ef278_30 e :=
  complete_iff check_c6d7483ef278_30 e
example : tests check_c6d7483ef278_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第二十四条（节选）　职业学校、职业技能培训机构应当按照有关规定实施职业技能培训，
依指定依据办理
-/
def check_f6abd23a9fe9_24 : Rule := ⟨.basis, "职业学校、职业技能培训机构", "按照有关规定", "实施职业技能培训"⟩
theorem rule_f6abd23a9fe9_24 (e : Evidence) :
    review check_f6abd23a9fe9_24 e = .complete ↔ fulfilled check_f6abd23a9fe9_24 e :=
  complete_iff check_f6abd23a9fe9_24 e
example : tests check_f6abd23a9fe9_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第十二条（节选）　对国家规定有淘汰期限的用能产品、设备、生产工艺，市节能行政主管部门应当会同相关部门制定淘汰计划，
会同办理
-/
def check_1787aa1f89ec_12 : Rule := ⟨.joint, "对国家规定有淘汰期限的用能产品、设备、生产工艺，市节能行政主管部门", "会同相关部门", "制定淘汰计划"⟩
theorem rule_1787aa1f89ec_12 (e : Evidence) :
    review check_1787aa1f89ec_12 e = .complete ↔ fulfilled check_1787aa1f89ec_12 e :=
  complete_iff check_1787aa1f89ec_12 e
example : tests check_1787aa1f89ec_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第二十四条（节选）　市建设行政主管部门应当会同有关部门根据建筑节能规划，
会同办理
-/
def check_1787aa1f89ec_24 : Rule := ⟨.joint, "市建设行政主管部门", "会同有关部门", "根据建筑节能规划"⟩
theorem rule_1787aa1f89ec_24 (e : Evidence) :
    review check_1787aa1f89ec_24 e = .complete ↔ fulfilled check_1787aa1f89ec_24 e :=
  complete_iff check_1787aa1f89ec_24 e
example : tests check_1787aa1f89ec_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第十二条（节选）　市环境保护行政主管部门应当会同有关行政主管部门根据国家、省有关规定，
会同办理
-/
def check_28c97f0a803d_12 : Rule := ⟨.joint, "市环境保护行政主管部门", "会同有关行政主管部门", "根据国家、省有关规定"⟩
theorem rule_28c97f0a803d_12 (e : Evidence) :
    review check_28c97f0a803d_12 e = .complete ↔ fulfilled check_28c97f0a803d_12 e :=
  complete_iff check_28c97f0a803d_12 e
example : tests check_28c97f0a803d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第四条（节选）　捐献的遗体应当无偿用于医学教学、医学科研以及临床解剖和角膜移植。
无偿办理
-/
def check_9b3b24247644_4 : Rule := ⟨.free, "捐献的遗体", "无偿", "用于医学教学、医学科研以及临床解剖和角膜移植"⟩
theorem rule_9b3b24247644_4 (e : Evidence) :
    review check_9b3b24247644_4 e = .complete ↔ fulfilled check_9b3b24247644_4 e :=
  complete_iff check_9b3b24247644_4 e
example : tests check_9b3b24247644_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第九条（节选）　市红十字会应当向社会公布各登记机构的名称、地址、电话和工作时间。
社会公开
-/
def check_9b3b24247644_9 : Rule := ⟨.publicNotice, "市红十字会", "向社会", "公布各登记机构的名称、地址、电话和工作时间"⟩
theorem rule_9b3b24247644_9 (e : Evidence) :
    review check_9b3b24247644_9 e = .complete ↔ fulfilled check_9b3b24247644_9 e :=
  complete_iff check_9b3b24247644_9 e
example : tests check_9b3b24247644_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第十三条（节选）　毗邻海域的相关区（县、市）卫生健康主管部门应当会同渔业、海事等主管部门建立海上医疗救治与转运工作制度。
会同办理
-/
def check_459dbc8a5f25_13 : Rule := ⟨.joint, "毗邻海域的相关区（县、市）卫生健康主管部门", "会同渔业、海事等主管部门", "建立海上医疗救治与转运工作制度"⟩
theorem rule_459dbc8a5f25_13 (e : Evidence) :
    review check_459dbc8a5f25_13 e = .complete ↔ fulfilled check_459dbc8a5f25_13 e :=
  complete_iff check_459dbc8a5f25_13 e
example : tests check_459dbc8a5f25_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第十九条（节选）　调度员应当及时接听院前医疗急救呼叫，
及时办理
-/
def check_459dbc8a5f25_19 : Rule := ⟨.time, "调度员", "及时", "接听院前医疗急救呼叫"⟩
theorem rule_459dbc8a5f25_19 (e : Evidence) :
    review check_459dbc8a5f25_19 e = .complete ↔ fulfilled check_459dbc8a5f25_19 e :=
  complete_iff check_459dbc8a5f25_19 e
example : tests check_459dbc8a5f25_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第二十三条（节选）　相关医疗卫生机构应当及时接收患者并进行救治，
及时办理
-/
def check_459dbc8a5f25_23 : Rule := ⟨.time, "相关医疗卫生机构", "及时", "接收患者并进行救治"⟩
theorem rule_459dbc8a5f25_23 (e : Evidence) :
    review check_459dbc8a5f25_23 e = .complete ↔ fulfilled check_459dbc8a5f25_23 e :=
  complete_iff check_459dbc8a5f25_23 e
example : tests check_459dbc8a5f25_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第二十六条（节选）　市和区县（市）公安机关交通管理部门应当会同市场监督管理、交通运输、综合行政执法等部门建立非机动车管理协作和信息共享工作机制。
会同办理
-/
def check_019cb12078a6_26 : Rule := ⟨.joint, "市和区县（市）公安机关交通管理部门", "会同市场监督管理、交通运输、综合行政执法等部门", "建立非机动车管理协作和信息共享工作机制"⟩
theorem rule_019cb12078a6_26 (e : Evidence) :
    review check_019cb12078a6_26 e = .complete ↔ fulfilled check_019cb12078a6_26 e :=
  complete_iff check_019cb12078a6_26 e
example : tests check_019cb12078a6_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第十五条（节选）　市和区县（市）文化主管部门应当会同经济和信息化主管部门建立健全非物质文化遗产保护与传统工艺美术的融合发展机制，
会同办理
-/
def check_518174251823_15 : Rule := ⟨.joint, "市和区县（市）文化主管部门", "会同经济和信息化主管部门", "建立健全非物质文化遗产保护与传统工艺美术的融合发展机制"⟩
theorem rule_518174251823_15 (e : Evidence) :
    review check_518174251823_15 e = .complete ↔ fulfilled check_518174251823_15 e :=
  complete_iff check_518174251823_15 e
example : tests check_518174251823_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第十八条（节选）　学校、幼儿园、托育机构、医疗机构、村（居）民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的,应当及时向公安机关报案。
及时办理
-/
def check_12ca3594e2e8_18 : Rule := ⟨.time, "学校、幼儿园、托育机构、医疗机构、村（居）民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的,", "及时", "向公安机关报案"⟩
theorem rule_12ca3594e2e8_18 (e : Evidence) :
    review check_12ca3594e2e8_18 e = .complete ↔ fulfilled check_12ca3594e2e8_18 e :=
  complete_iff check_12ca3594e2e8_18 e
example : tests check_12ca3594e2e8_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第二十一条（节选）　村（居）民委员会、妇女联合会发现加害人再次实施家庭暴力的,应当及时报告公安机关。
及时办理
-/
def check_12ca3594e2e8_21 : Rule := ⟨.time, "村（居）民委员会、妇女联合会发现加害人再次实施家庭暴力的,", "及时", "报告公安机关"⟩
theorem rule_12ca3594e2e8_21 (e : Evidence) :
    review check_12ca3594e2e8_21 e = .complete ↔ fulfilled check_12ca3594e2e8_21 e :=
  complete_iff check_12ca3594e2e8_21 e
example : tests check_12ca3594e2e8_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第二十六条（节选）　相关单位应当及时将受害人安置到临时庇护场所。
及时办理
-/
def check_12ca3594e2e8_26 : Rule := ⟨.time, "相关单位", "及时", "将受害人安置到临时庇护场所"⟩
theorem rule_12ca3594e2e8_26 (e : Evidence) :
    review check_12ca3594e2e8_26 e = .complete ↔ fulfilled check_12ca3594e2e8_26 e :=
  complete_iff check_12ca3594e2e8_26 e
example : tests check_12ca3594e2e8_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第二十七条（节选）　司法鉴定机构应当及时受理受害人的伤情鉴定申请,依法出具鉴定意见,并为受害人依法减免鉴定费用。
及时办理
-/
def check_12ca3594e2e8_27 : Rule := ⟨.time, "司法鉴定机构", "及时", "受理受害人的伤情鉴定申请,依法出具鉴定意见,并为受害人依法减免鉴定费用"⟩
theorem rule_12ca3594e2e8_27 (e : Evidence) :
    review check_12ca3594e2e8_27 e = .complete ↔ fulfilled check_12ca3594e2e8_27 e :=
  complete_iff check_12ca3594e2e8_27 e
example : tests check_12ca3594e2e8_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
