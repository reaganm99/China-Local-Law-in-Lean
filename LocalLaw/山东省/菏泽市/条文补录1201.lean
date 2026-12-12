import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第二十一条（节选）　市、县（区）热线工作机构应当定期向社会公布热线工作情况和承办单位的诉求事项办理等情况。
周期办理
-/
def check_53de64e33115_21 : Rule := ⟨.period, "市、县（区）热线工作机构", "定期", "向社会公布热线工作情况和承办单位的诉求事项办理等情况"⟩
theorem rule_53de64e33115_21 (e : Evidence) :
    review check_53de64e33115_21 e = .complete ↔ fulfilled check_53de64e33115_21 e :=
  complete_iff check_53de64e33115_21 e
example : tests check_53de64e33115_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当按照国家规定实行统一的市场准入负面清单制度，
依指定依据办理
-/
def check_0a599f01b7f1_6 : Rule := ⟨.basis, "市、县（区）人民政府及其有关部门", "按照国家规定", "实行统一的市场准入负面清单制度"⟩
theorem rule_0a599f01b7f1_6 (e : Evidence) :
    review check_0a599f01b7f1_6 e = .complete ↔ fulfilled check_0a599f01b7f1_6 e :=
  complete_iff check_0a599f01b7f1_6 e
example : tests check_0a599f01b7f1_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第二十二条（节选）　供热主管部门应当会同经济和信息化、财政、住房城乡建设、环境保护、质量技术监督（市场监督管理）等部门对供热企业的节能减排、供热质量、服务质量等情况实施年度考核评估，
会同办理
-/
def check_bc7809cddabc_22 : Rule := ⟨.joint, "供热主管部门", "会同经济和信息化、财政、住房城乡建设、环境保护、质量技术监督（市场监督管理）等部门", "对供热企业的节能减排、供热质量、服务质量等情况实施年度考核评估"⟩
theorem rule_bc7809cddabc_22 (e : Evidence) :
    review check_bc7809cddabc_22 e = .complete ↔ fulfilled check_bc7809cddabc_22 e :=
  complete_iff check_bc7809cddabc_22 e
example : tests check_bc7809cddabc_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第三十七条（节选）　供热主管部门应当会同安全生产监督管理部门制定供热安全事故应急预案，
会同办理
-/
def check_bc7809cddabc_37 : Rule := ⟨.joint, "供热主管部门", "会同安全生产监督管理部门", "制定供热安全事故应急预案"⟩
theorem rule_bc7809cddabc_37 (e : Evidence) :
    review check_bc7809cddabc_37 e = .complete ↔ fulfilled check_bc7809cddabc_37 e :=
  complete_iff check_bc7809cddabc_37 e
example : tests check_bc7809cddabc_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第二十条（节选）　市、县（区）人民政府应当定期做好儿童体质检测，
周期办理
-/
def check_6fca230784dc_20 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "做好儿童体质检测"⟩
theorem rule_6fca230784dc_20 (e : Evidence) :
    review check_6fca230784dc_20 e = .complete ↔ fulfilled check_6fca230784dc_20 e :=
  complete_iff check_6fca230784dc_20 e
example : tests check_6fca230784dc_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第二条（节选）　调整情况应当及时向社会公布。
及时办理
-/
def check_617c9c77aa82_2 : Rule := ⟨.time, "调整情况", "及时", "向社会公布"⟩
theorem rule_617c9c77aa82_2 (e : Evidence) :
    review check_617c9c77aa82_2 e = .complete ↔ fulfilled check_617c9c77aa82_2 e :=
  complete_iff check_617c9c77aa82_2 e
example : tests check_617c9c77aa82_2 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第十四条（节选）　养犬管理服务费的收取和使用情况应当定期向社会公布。
周期办理
-/
def check_617c9c77aa82_14 : Rule := ⟨.period, "养犬管理服务费的收取和使用情况", "定期", "向社会公布"⟩
theorem rule_617c9c77aa82_14 (e : Evidence) :
    review check_617c9c77aa82_14 e = .complete ↔ fulfilled check_617c9c77aa82_14 e :=
  complete_iff check_617c9c77aa82_14 e
example : tests check_617c9c77aa82_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第二十一条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_617c9c77aa82_21 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_617c9c77aa82_21 (e : Evidence) :
    review check_617c9c77aa82_21 e = .complete ↔ fulfilled check_617c9c77aa82_21 e :=
  complete_iff check_617c9c77aa82_21 e
example : tests check_617c9c77aa82_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第六十一条（节选）　地方性法规经批准后，公告、地方性法规文本以及草案的说明、审议结果报告等，应当及时在《菏泽市人民代表大会常务委员会公报》、菏泽市人大常委会网站以及全市范围内发行的报纸上刊登。
及时办理
-/
def check_fa0e2ee84748_61 : Rule := ⟨.time, "地方性法规经批准后，公告、地方性法规文本以及草案的说明、审议结果报告等，", "及时", "在《菏泽市人民代表大会常务委员会公报》、菏泽市人大常委会网站以及全市范围内发行的报纸上刊登"⟩
theorem rule_fa0e2ee84748_61 (e : Evidence) :
    review check_fa0e2ee84748_61 e = .complete ↔ fulfilled check_fa0e2ee84748_61 e :=
  complete_iff check_fa0e2ee84748_61 e
example : tests check_fa0e2ee84748_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第十六条（节选）　农业投入品生产者、销售者、使用者应当及时回收农药、兽药、肥料等农业投入品的包装废弃物和农用薄膜，
及时办理
-/
def check_b2a94ee0afa3_16 : Rule := ⟨.time, "农业投入品生产者、销售者、使用者", "及时", "回收农药、兽药、肥料等农业投入品的包装废弃物和农用薄膜"⟩
theorem rule_b2a94ee0afa3_16 (e : Evidence) :
    review check_b2a94ee0afa3_16 e = .complete ↔ fulfilled check_b2a94ee0afa3_16 e :=
  complete_iff check_b2a94ee0afa3_16 e
example : tests check_b2a94ee0afa3_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第十七条（节选）　地下管线工程竣工后，地下管线建设单位应当及时平整、清理施工现场，
及时办理
-/
def check_8097b877f607_17 : Rule := ⟨.time, "地下管线工程竣工后，地下管线建设单位", "及时", "平整、清理施工现场"⟩
theorem rule_8097b877f607_17 (e : Evidence) :
    review check_8097b877f607_17 e = .complete ↔ fulfilled check_8097b877f607_17 e :=
  complete_iff check_8097b877f607_17 e
example : tests check_8097b877f607_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第三十五条（节选）　在国有土地上进行各类建设项目的新建、改建、扩建活动，应当按照有关法律、法规的规定向城乡规划主管部门申请办理建设工程规划许可证。
依指定依据办理
-/
def check_9565b474d907_35 : Rule := ⟨.basis, "在国有土地上进行各类建设项目的新建、改建、扩建活动，", "按照有关法律、法规的规定", "向城乡规划主管部门申请办理建设工程规划许可证"⟩
theorem rule_9565b474d907_35 (e : Evidence) :
    review check_9565b474d907_35 e = .complete ↔ fulfilled check_9565b474d907_35 e :=
  complete_iff check_9565b474d907_35 e
example : tests check_9565b474d907_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第五十条（节选）　市、县、镇（乡）人民政府应当每年向本级人民代表大会常务委员会或者镇（乡）人民代表大会报告城乡规划的实施情况，
逐年办理
-/
def check_9565b474d907_50 : Rule := ⟨.period, "市、县、镇（乡）人民政府", "每年", "向本级人民代表大会常务委员会或者镇（乡）人民代表大会报告城乡规划的实施情况"⟩
theorem rule_9565b474d907_50 (e : Evidence) :
    review check_9565b474d907_50 e = .complete ↔ fulfilled check_9565b474d907_50 e :=
  complete_iff check_9565b474d907_50 e
example : tests check_9565b474d907_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第三十一条（节选）　确实无法避让树木，或者确需挖掘、移动城市绿化设施的，管线管理单位应当会同城市绿化行政主管部门制定工作方案，
会同办理
-/
def check_599dd72c644a_31 : Rule := ⟨.joint, "确实无法避让树木，或者确需挖掘、移动城市绿化设施的，管线管理单位", "会同城市绿化行政主管部门", "制定工作方案"⟩
theorem rule_599dd72c644a_31 (e : Evidence) :
    review check_599dd72c644a_31 e = .complete ↔ fulfilled check_599dd72c644a_31 e :=
  complete_iff check_599dd72c644a_31 e
example : tests check_599dd72c644a_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第四十四条（节选）　物业服务企业或者社区居民委员会应当及时委托环境卫生专业企业，
及时办理
-/
def check_8a8b041c14cb_44 : Rule := ⟨.time, "物业服务企业或者社区居民委员会", "及时", "委托环境卫生专业企业"⟩
theorem rule_8a8b041c14cb_44 (e : Evidence) :
    review check_8a8b041c14cb_44 e = .complete ↔ fulfilled check_8a8b041c14cb_44 e :=
  complete_iff check_8a8b041c14cb_44 e
example : tests check_8a8b041c14cb_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第十七条（节选）　生态环境主管部门和其他负有监督管理职责的部门，应当定期向社会公开大气环境质量、重点大气污染物排放总量控制、重点排污单位监督监测以及相关的行政执法和监督管理信息。
周期办理
-/
def check_27cc98f88101_17 : Rule := ⟨.period, "生态环境主管部门和其他负有监督管理职责的部门，", "定期", "向社会公开大气环境质量、重点大气污染物排放总量控制、重点排污单位监督监测以及相关的行政执法和监督管理信息"⟩
theorem rule_27cc98f88101_17 (e : Evidence) :
    review check_27cc98f88101_17 e = .complete ↔ fulfilled check_27cc98f88101_17 e :=
  complete_iff check_27cc98f88101_17 e
example : tests check_27cc98f88101_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第十九条（节选）　市、县（区）人民政府应当每年向本级人民代表大会或者其常务委员会报告大气污染防治工作情况或者大气环境保护目标和大气环境质量限期达标规划完成情况，
逐年办理
-/
def check_27cc98f88101_19 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向本级人民代表大会或者其常务委员会报告大气污染防治工作情况或者大气环境保护目标和大气环境质量限期达标规划完成情况"⟩
theorem rule_27cc98f88101_19 (e : Evidence) :
    review check_27cc98f88101_19 e = .complete ↔ fulfilled check_27cc98f88101_19 e :=
  complete_iff check_27cc98f88101_19 e
example : tests check_27cc98f88101_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第二十一条（节选）　市人民政府发展改革部门应当会同工业和信息化、生态环境等部门制定实施煤炭消费总量控制计划，
会同办理
-/
def check_27cc98f88101_21 : Rule := ⟨.joint, "市人民政府发展改革部门", "会同工业和信息化、生态环境等部门", "制定实施煤炭消费总量控制计划"⟩
theorem rule_27cc98f88101_21 (e : Evidence) :
    review check_27cc98f88101_21 e = .complete ↔ fulfilled check_27cc98f88101_21 e :=
  complete_iff check_27cc98f88101_21 e
example : tests check_27cc98f88101_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第九条（节选）　发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件，对本行政区域旅游业造成重大影响的，市、县（区）人民政府应当及时采取措施，
及时办理
-/
def check_309a301c4f9c_9 : Rule := ⟨.time, "发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件，对本行政区域旅游业造成重大影响的，市、县（区）人民政府", "及时", "采取措施"⟩
theorem rule_309a301c4f9c_9 (e : Evidence) :
    review check_309a301c4f9c_9 e = .complete ↔ fulfilled check_309a301c4f9c_9 e :=
  complete_iff check_309a301c4f9c_9 e
example : tests check_309a301c4f9c_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第三十五条（节选）　物业存在安全隐患，危及公共利益以及他人合法权益时，责任人或者业主应当及时维修养护。
及时办理
-/
def check_1eda1e2d04f7_35 : Rule := ⟨.time, "物业存在安全隐患，危及公共利益以及他人合法权益时，责任人或者业主", "及时", "维修养护"⟩
theorem rule_1eda1e2d04f7_35 (e : Evidence) :
    review check_1eda1e2d04f7_35 e = .complete ↔ fulfilled check_1eda1e2d04f7_35 e :=
  complete_iff check_1eda1e2d04f7_35 e
example : tests check_1eda1e2d04f7_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第三十七条（节选）　业主委员会、物业服务人应当定期将房屋专项维修资金的筹集、使用情况在物业服务区域内公示。
周期办理
-/
def check_1eda1e2d04f7_37 : Rule := ⟨.period, "业主委员会、物业服务人", "定期", "将房屋专项维修资金的筹集、使用情况在物业服务区域内公示"⟩
theorem rule_1eda1e2d04f7_37 (e : Evidence) :
    review check_1eda1e2d04f7_37 e = .complete ↔ fulfilled check_1eda1e2d04f7_37 e :=
  complete_iff check_1eda1e2d04f7_37 e
example : tests check_1eda1e2d04f7_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
