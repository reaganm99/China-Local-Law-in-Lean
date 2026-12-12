import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第二十三条（节选）　市场主体服务咨询和投诉受理平台应当及时向社会公开涉企优惠政策以及办理流程、时限，
及时办理
-/
def check_5888c4d61225_23 : Rule := ⟨.time, "市场主体服务咨询和投诉受理平台", "及时", "向社会公开涉企优惠政策以及办理流程、时限"⟩
theorem rule_5888c4d61225_23 (e : Evidence) :
    review check_5888c4d61225_23 e = .complete ↔ fulfilled check_5888c4d61225_23 e :=
  complete_iff check_5888c4d61225_23 e
example : tests check_5888c4d61225_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第二十五条（节选）　对市场主体提出异议的信用信息，经核查属实的，应当及时作出处理。
及时办理
-/
def check_5888c4d61225_25 : Rule := ⟨.time, "对市场主体提出异议的信用信息，经核查属实的，", "及时", "作出处理"⟩
theorem rule_5888c4d61225_25 (e : Evidence) :
    review check_5888c4d61225_25 e = .complete ↔ fulfilled check_5888c4d61225_25 e :=
  complete_iff check_5888c4d61225_25 e
example : tests check_5888c4d61225_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第九条（节选）　市、县（区）人民政府、街道办事处、乡镇人民政府以及居民委员会、村民委员会应当按照有关规定建立物业管理矛盾纠纷调解机制，
依指定依据办理
-/
def check_95f0f617c283_9 : Rule := ⟨.basis, "市、县（区）人民政府、街道办事处、乡镇人民政府以及居民委员会、村民委员会", "按照有关规定", "建立物业管理矛盾纠纷调解机制"⟩
theorem rule_95f0f617c283_9 (e : Evidence) :
    review check_95f0f617c283_9 e = .complete ↔ fulfilled check_95f0f617c283_9 e :=
  complete_iff check_95f0f617c283_9 e
example : tests check_95f0f617c283_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第四十三条（节选）　市、县人民政府物业管理主管部门应当会同同级财政部门建立健全专项维修资金的使用、管理和监督制度。
会同办理
-/
def check_95f0f617c283_43 : Rule := ⟨.joint, "市、县人民政府物业管理主管部门", "会同同级财政部门", "建立健全专项维修资金的使用、管理和监督制度"⟩
theorem rule_95f0f617c283_43 (e : Evidence) :
    review check_95f0f617c283_43 e = .complete ↔ fulfilled check_95f0f617c283_43 e :=
  complete_iff check_95f0f617c283_43 e
example : tests check_95f0f617c283_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第二十五条（节选）　市、县、区人民政府城市管理行政执法部门应当会同有关部门建立互联网租赁自行车、电动车经营监管机制，
会同办理
-/
def check_ee42c72bc1f9_25 : Rule := ⟨.joint, "市、县、区人民政府城市管理行政执法部门", "会同有关部门", "建立互联网租赁自行车、电动车经营监管机制"⟩
theorem rule_ee42c72bc1f9_25 (e : Evidence) :
    review check_ee42c72bc1f9_25 e = .complete ↔ fulfilled check_ee42c72bc1f9_25 e :=
  complete_iff check_ee42c72bc1f9_25 e
example : tests check_ee42c72bc1f9_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第七条（节选）　村（居）民委员会、物业服务企业应当及时调解因养犬引起的纠纷。
及时办理
-/
def check_43cdc5e12ee2_7 : Rule := ⟨.time, "村（居）民委员会、物业服务企业", "及时", "调解因养犬引起的纠纷"⟩
theorem rule_43cdc5e12ee2_7 (e : Evidence) :
    review check_43cdc5e12ee2_7 e = .complete ↔ fulfilled check_43cdc5e12ee2_7 e :=
  complete_iff check_43cdc5e12ee2_7 e
example : tests check_43cdc5e12ee2_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第十九条（节选）　养犬人和犬只经营机构、犬只收留场所发现犬只感染或者疑似感染狂犬病等疫病的，应当立即向所在县、区农业农村部门或者动物疫病预防控制机构报告，
立即办理
-/
def check_43cdc5e12ee2_19 : Rule := ⟨.time, "养犬人和犬只经营机构、犬只收留场所发现犬只感染或者疑似感染狂犬病等疫病的，", "立即", "向所在县、区农业农村部门或者动物疫病预防控制机构报告"⟩
theorem rule_43cdc5e12ee2_19 (e : Evidence) :
    review check_43cdc5e12ee2_19 e = .complete ↔ fulfilled check_43cdc5e12ee2_19 e :=
  complete_iff check_43cdc5e12ee2_19 e
example : tests check_43cdc5e12ee2_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市农药包装废弃物回收处置条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
原文节选
第八条（节选）　农药使用者应当及时将农药包装废弃物交回农药经营者或者投放到村级回收点，
及时办理
-/
def check_2746e1b58431_8 : Rule := ⟨.time, "农药使用者", "及时", "将农药包装废弃物交回农药经营者或者投放到村级回收点"⟩
theorem rule_2746e1b58431_8 (e : Evidence) :
    review check_2746e1b58431_8 e = .complete ↔ fulfilled check_2746e1b58431_8 e :=
  complete_iff check_2746e1b58431_8 e
example : tests check_2746e1b58431_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第十条（节选）　市、县城市管理行政执法部门应当会同发展改革、自然资源和规划、生态环境等部门编制生活垃圾治理专项规划，
会同办理
-/
def check_d3ef94b8b963_10 : Rule := ⟨.joint, "市、县城市管理行政执法部门", "会同发展改革、自然资源和规划、生态环境等部门", "编制生活垃圾治理专项规划"⟩
theorem rule_d3ef94b8b963_10 (e : Evidence) :
    review check_d3ef94b8b963_10 e = .complete ↔ fulfilled check_d3ef94b8b963_10 e :=
  complete_iff check_d3ef94b8b963_10 e
example : tests check_d3ef94b8b963_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第二十条（节选）　城市管理行政执法部门和有关行政管理部门发现不属于本部门管辖的案件，应当及时告知或者移送有管辖权的部门，
及时办理
-/
def check_4f39c0c07268_20 : Rule := ⟨.time, "城市管理行政执法部门和有关行政管理部门发现不属于本部门管辖的案件，", "及时", "告知或者移送有管辖权的部门"⟩
theorem rule_4f39c0c07268_20 (e : Evidence) :
    review check_4f39c0c07268_20 e = .complete ↔ fulfilled check_4f39c0c07268_20 e :=
  complete_iff check_4f39c0c07268_20 e
example : tests check_4f39c0c07268_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处、社区行政管理服务中心和社区居民委员会、村民委员会对本区域内违反城市管理规定的行为，应当及时告知城市管理行政执法部门或者有关行政管理部门，
及时办理
-/
def check_4f39c0c07268_23 : Rule := ⟨.time, "乡镇人民政府、街道办事处、社区行政管理服务中心和社区居民委员会、村民委员会对本区域内违反城市管理规定的行为，", "及时", "告知城市管理行政执法部门或者有关行政管理部门"⟩
theorem rule_4f39c0c07268_23 (e : Evidence) :
    review check_4f39c0c07268_23 e = .complete ↔ fulfilled check_4f39c0c07268_23 e :=
  complete_iff check_4f39c0c07268_23 e
example : tests check_4f39c0c07268_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第二十三条（节选）　户外广告、标识标牌的产权单位或者设置单位应当定期组织清洗，
周期办理
-/
def check_06a49b6dc57f_23 : Rule := ⟨.period, "户外广告、标识标牌的产权单位或者设置单位", "定期", "组织清洗"⟩
theorem rule_06a49b6dc57f_23 (e : Evidence) :
    review check_06a49b6dc57f_23 e = .complete ↔ fulfilled check_06a49b6dc57f_23 e :=
  complete_iff check_06a49b6dc57f_23 e
example : tests check_06a49b6dc57f_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第六条（节选）　单位和有劳动能力的公民，应当依照国家规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_28538618fb8a_6 : Rule := ⟨.basis, "单位和有劳动能力的公民，", "依照国家规定", "履行植树或者其他绿化义务"⟩
theorem rule_28538618fb8a_6 (e : Evidence) :
    review check_28538618fb8a_6 e = .complete ↔ fulfilled check_28538618fb8a_6 e :=
  complete_iff check_28538618fb8a_6 e
example : tests check_28538618fb8a_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第十一条（节选）　市、县城乡规划主管部门应当会同城镇绿化主管部门根据城镇绿地系统规划，
会同办理
-/
def check_28538618fb8a_11 : Rule := ⟨.joint, "市、县城乡规划主管部门", "会同城镇绿化主管部门", "根据城镇绿地系统规划"⟩
theorem rule_28538618fb8a_11 (e : Evidence) :
    review check_28538618fb8a_11 e = .complete ↔ fulfilled check_28538618fb8a_11 e :=
  complete_iff check_28538618fb8a_11 e
example : tests check_28538618fb8a_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第十条（节选）　对不属于本部门职责范围内的事项，应当及时移送有管辖权的部门处理。
及时办理
-/
def check_6d5f6a366d15_10 : Rule := ⟨.time, "对不属于本部门职责范围内的事项，", "及时", "移送有管辖权的部门处理"⟩
theorem rule_6d5f6a366d15_10 (e : Evidence) :
    review check_6d5f6a366d15_10 e = .complete ↔ fulfilled check_6d5f6a366d15_10 e :=
  complete_iff check_6d5f6a366d15_10 e
example : tests check_6d5f6a366d15_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第二十七条（节选）　市、县（区）人民政府民政部门应当按照国家规定建立居家养老服务质量定期评估制度，
依指定依据办理
-/
def check_6bc60f43a4a2_27 : Rule := ⟨.basis, "市、县（区）人民政府民政部门", "按照国家规定", "建立居家养老服务质量定期评估制度"⟩
theorem rule_6bc60f43a4a2_27 (e : Evidence) :
    review check_6bc60f43a4a2_27 e = .complete ↔ fulfilled check_6bc60f43a4a2_27 e :=
  complete_iff check_6bc60f43a4a2_27 e
example : tests check_6bc60f43a4a2_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第二十五条（节选）　对重大或者特别重大突发事件中的医疗急救，急救中心应当立即向卫生健康主管部门报告，
立即办理
-/
def check_58d3bbc0e1b1_25 : Rule := ⟨.time, "对重大或者特别重大突发事件中的医疗急救，急救中心", "立即", "向卫生健康主管部门报告"⟩
theorem rule_58d3bbc0e1b1_25 (e : Evidence) :
    review check_58d3bbc0e1b1_25 e = .complete ↔ fulfilled check_58d3bbc0e1b1_25 e :=
  complete_iff check_58d3bbc0e1b1_25 e
example : tests check_58d3bbc0e1b1_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第三十七条（节选）　公安、交通运输、消防救援等部门和单位，应当定期组织相关人员参加急救常识和基本急救技能培训。
周期办理
-/
def check_58d3bbc0e1b1_37 : Rule := ⟨.period, "公安、交通运输、消防救援等部门和单位，", "定期", "组织相关人员参加急救常识和基本急救技能培训"⟩
theorem rule_58d3bbc0e1b1_37 (e : Evidence) :
    review check_58d3bbc0e1b1_37 e = .complete ↔ fulfilled check_58d3bbc0e1b1_37 e :=
  complete_iff check_58d3bbc0e1b1_37 e
example : tests check_58d3bbc0e1b1_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第二十条（节选）　市生态环境主管部门应当定期对龙子湖及进入龙子湖水系的水体进行监测，
周期办理
-/
def check_71a5902281b4_20 : Rule := ⟨.period, "市生态环境主管部门", "定期", "对龙子湖及进入龙子湖水系的水体进行监测"⟩
theorem rule_71a5902281b4_20 (e : Evidence) :
    review check_71a5902281b4_20 e = .complete ↔ fulfilled check_71a5902281b4_20 e :=
  complete_iff check_71a5902281b4_20 e
example : tests check_71a5902281b4_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第二十五条（节选）　市场监督管理部门接到电梯事故报告后，应当立即赶赴事故现场，
立即办理
-/
def check_ec22b26bd359_25 : Rule := ⟨.time, "市场监督管理部门接到电梯事故报告后，", "立即", "赶赴事故现场"⟩
theorem rule_ec22b26bd359_25 (e : Evidence) :
    review check_ec22b26bd359_25 e = .complete ↔ fulfilled check_ec22b26bd359_25 e :=
  complete_iff check_ec22b26bd359_25 e
example : tests check_ec22b26bd359_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
