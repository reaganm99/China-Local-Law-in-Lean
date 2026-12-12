import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第十五条（节选）　市、县级市（区）人民政府及其有关部门应当定期组织开展金融机构与民营企业、中小微企业的融资服务对接活动。
周期办理
-/
def check_b18b82cdcd80_15 : Rule := ⟨.period, "市、县级市（区）人民政府及其有关部门", "定期", "组织开展金融机构与民营企业、中小微企业的融资服务对接活动"⟩
theorem rule_b18b82cdcd80_15 (e : Evidence) :
    review check_b18b82cdcd80_15 e = .complete ↔ fulfilled check_b18b82cdcd80_15 e :=
  complete_iff check_b18b82cdcd80_15 e
example : tests check_b18b82cdcd80_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第二十一条（节选）　业主委员会在其任期届满三个月前，应当书面告知住宅物业所在地乡镇人民政府、街道办事处、村民委员会、居民委员会。
书面方式
-/
def check_c919c7221288_21 : Rule := ⟨.written, "业主委员会在其任期届满三个月前，", "书面", "告知住宅物业所在地乡镇人民政府、街道办事处、村民委员会、居民委员会"⟩
theorem rule_c919c7221288_21 (e : Evidence) :
    review check_c919c7221288_21 e = .complete ↔ fulfilled check_c919c7221288_21 e :=
  complete_iff check_c919c7221288_21 e
example : tests check_c919c7221288_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第二十四条（节选）　市、县级市（区）人民政府应当定期举办全民健身运动会；
周期办理
-/
def check_213cdfb1590b_24 : Rule := ⟨.period, "市、县级市（区）人民政府", "定期", "举办全民健身运动会"⟩
theorem rule_213cdfb1590b_24 (e : Evidence) :
    review check_213cdfb1590b_24 e = .complete ↔ fulfilled check_213cdfb1590b_24 e :=
  complete_iff check_213cdfb1590b_24 e
example : tests check_213cdfb1590b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第三十六条（节选）　市、县级市（区）人民政府应当定期开展公民体质监测和全民健身活动状况调查，
周期办理
-/
def check_213cdfb1590b_36 : Rule := ⟨.period, "市、县级市（区）人民政府", "定期", "开展公民体质监测和全民健身活动状况调查"⟩
theorem rule_213cdfb1590b_36 (e : Evidence) :
    review check_213cdfb1590b_36 e = .complete ↔ fulfilled check_213cdfb1590b_36 e :=
  complete_iff check_213cdfb1590b_36 e
example : tests check_213cdfb1590b_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第七条（节选）　市、县级市民政部门应当会同发展改革、自然资源规划等部门根据本地区国民经济和社会发展规划、国土空间规划，
会同办理
-/
def check_7ba8c41acfe3_7 : Rule := ⟨.joint, "市、县级市民政部门", "会同发展改革、自然资源规划等部门", "根据本地区国民经济和社会发展规划、国土空间规划"⟩
theorem rule_7ba8c41acfe3_7 (e : Evidence) :
    review check_7ba8c41acfe3_7 e = .complete ↔ fulfilled check_7ba8c41acfe3_7 e :=
  complete_iff check_7ba8c41acfe3_7 e
example : tests check_7ba8c41acfe3_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第十六条（节选）　从事居家社区养老服务的组织，应当按照国家和省有关规定建立健全规章制度，
依指定依据办理
-/
def check_7ba8c41acfe3_16 : Rule := ⟨.basis, "从事居家社区养老服务的组织，", "按照国家和省有关规定", "建立健全规章制度"⟩
theorem rule_7ba8c41acfe3_16 (e : Evidence) :
    review check_7ba8c41acfe3_16 e = .complete ↔ fulfilled check_7ba8c41acfe3_16 e :=
  complete_iff check_7ba8c41acfe3_16 e
example : tests check_7ba8c41acfe3_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第二十六条（节选）　养老机构内设的诊所、卫生所（室）、医务室或者护理站，应当按照国家有关规定向卫生健康部门备案，
依指定依据办理
-/
def check_7ba8c41acfe3_26 : Rule := ⟨.basis, "养老机构内设的诊所、卫生所（室）、医务室或者护理站，", "按照国家有关规定", "向卫生健康部门备案"⟩
theorem rule_7ba8c41acfe3_26 (e : Evidence) :
    review check_7ba8c41acfe3_26 e = .complete ↔ fulfilled check_7ba8c41acfe3_26 e :=
  complete_iff check_7ba8c41acfe3_26 e
example : tests check_7ba8c41acfe3_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第三十九条（节选）　民政部门应当定期举办养老护理员技能竞赛，
周期办理
-/
def check_7ba8c41acfe3_39 : Rule := ⟨.period, "民政部门", "定期", "举办养老护理员技能竞赛"⟩
theorem rule_7ba8c41acfe3_39 (e : Evidence) :
    review check_7ba8c41acfe3_39 e = .complete ↔ fulfilled check_7ba8c41acfe3_39 e :=
  complete_iff check_7ba8c41acfe3_39 e
example : tests check_7ba8c41acfe3_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第四十八条（节选）　市、县级市（区）人民政府应当定期向本级人民代表大会常务委员会报告养老服务工作情况。
周期办理
-/
def check_7ba8c41acfe3_48 : Rule := ⟨.period, "市、县级市（区）人民政府", "定期", "向本级人民代表大会常务委员会报告养老服务工作情况"⟩
theorem rule_7ba8c41acfe3_48 (e : Evidence) :
    review check_7ba8c41acfe3_48 e = .complete ↔ fulfilled check_7ba8c41acfe3_48 e :=
  complete_iff check_7ba8c41acfe3_48 e
example : tests check_7ba8c41acfe3_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第七条（节选）　接受举报的部门应当及时调查处理，
及时办理
-/
def check_ffefa8f52340_7 : Rule := ⟨.time, "接受举报的部门", "及时", "调查处理"⟩
theorem rule_ffefa8f52340_7 (e : Evidence) :
    review check_ffefa8f52340_7 e = .complete ↔ fulfilled check_ffefa8f52340_7 e :=
  complete_iff check_ffefa8f52340_7 e
example : tests check_ffefa8f52340_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第十一条（节选）　生态环境、农业农村和供销合作社等部门、单位应当及时推广农业面源污染防治和农业清洁生产领域的标准，
及时办理
-/
def check_ffefa8f52340_11 : Rule := ⟨.time, "生态环境、农业农村和供销合作社等部门、单位", "及时", "推广农业面源污染防治和农业清洁生产领域的标准"⟩
theorem rule_ffefa8f52340_11 (e : Evidence) :
    review check_ffefa8f52340_11 e = .complete ↔ fulfilled check_ffefa8f52340_11 e :=
  complete_iff check_ffefa8f52340_11 e
example : tests check_ffefa8f52340_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第十二条（节选）　市生态环境、农业农村等部门应当及时对农业面源污染防治和农业清洁生产领域的相关标准实施情况进行汇总分析。
及时办理
-/
def check_ffefa8f52340_12 : Rule := ⟨.time, "市生态环境、农业农村等部门", "及时", "对农业面源污染防治和农业清洁生产领域的相关标准实施情况进行汇总分析"⟩
theorem rule_ffefa8f52340_12 (e : Evidence) :
    review check_ffefa8f52340_12 e = .complete ↔ fulfilled check_ffefa8f52340_12 e :=
  complete_iff check_ffefa8f52340_12 e
example : tests check_ffefa8f52340_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第十五条（节选）　农业农村主管部门应当及时制定、发布主要农作物施肥配方，
及时办理
-/
def check_ffefa8f52340_15 : Rule := ⟨.time, "农业农村主管部门", "及时", "制定、发布主要农作物施肥配方"⟩
theorem rule_ffefa8f52340_15 (e : Evidence) :
    review check_ffefa8f52340_15 e = .complete ↔ fulfilled check_ffefa8f52340_15 e :=
  complete_iff check_ffefa8f52340_15 e
example : tests check_ffefa8f52340_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第二十七条（节选）　畜禽养殖场、畜禽养殖户和受委托负责畜禽养殖废弃物综合利用和无害化处理的生产经营主体从事畜禽养殖活动和畜禽养殖废弃物处理活动，应当及时收集、贮存、清运畜禽养殖废弃物，
及时办理
-/
def check_ffefa8f52340_27 : Rule := ⟨.time, "畜禽养殖场、畜禽养殖户和受委托负责畜禽养殖废弃物综合利用和无害化处理的生产经营主体从事畜禽养殖活动和畜禽养殖废弃物处理活动，", "及时", "收集、贮存、清运畜禽养殖废弃物"⟩
theorem rule_ffefa8f52340_27 (e : Evidence) :
    review check_ffefa8f52340_27 e = .complete ↔ fulfilled check_ffefa8f52340_27 e :=
  complete_iff check_ffefa8f52340_27 e
example : tests check_ffefa8f52340_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第七十七条（节选）　地方性法规施行后上位法制定、修改或者废止的，法规规定的市有关主管机关应当及时对地方性法规进行清理，
及时办理
-/
def check_d069e9d7b926_77 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，法规规定的市有关主管机关", "及时", "对地方性法规进行清理"⟩
theorem rule_d069e9d7b926_77 (e : Evidence) :
    review check_d069e9d7b926_77 e = .complete ↔ fulfilled check_d069e9d7b926_77 e :=
  complete_iff check_d069e9d7b926_77 e
example : tests check_d069e9d7b926_77 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第十条（节选）　城乡规划主管部门应当会同文化（文物）主管部门开展历史文化资源普查工作，
会同办理
-/
def check_906544868dc1_10 : Rule := ⟨.joint, "城乡规划主管部门", "会同文化（文物）主管部门", "开展历史文化资源普查工作"⟩
theorem rule_906544868dc1_10 (e : Evidence) :
    review check_906544868dc1_10 e = .complete ↔ fulfilled check_906544868dc1_10 e :=
  complete_iff check_906544868dc1_10 e
example : tests check_906544868dc1_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第二十九条（节选）　任何单位和个人在工程建设或者生产活动中发现文物的，应当立即停止建设或者生产，
立即办理
-/
def check_906544868dc1_29 : Rule := ⟨.time, "任何单位和个人在工程建设或者生产活动中发现文物的，", "立即", "停止建设或者生产"⟩
theorem rule_906544868dc1_29 (e : Evidence) :
    review check_906544868dc1_29 e = .complete ↔ fulfilled check_906544868dc1_29 e :=
  complete_iff check_906544868dc1_29 e
example : tests check_906544868dc1_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第四十三条（节选）　保护责任人应当按照非物质文化遗产保护的相关规定履行保护义务。
依指定依据办理
-/
def check_906544868dc1_43 : Rule := ⟨.basis, "保护责任人", "按照非物质文化遗产保护的相关规定", "履行保护义务"⟩
theorem rule_906544868dc1_43 (e : Evidence) :
    review check_906544868dc1_43 e = .complete ↔ fulfilled check_906544868dc1_43 e :=
  complete_iff check_906544868dc1_43 e
example : tests check_906544868dc1_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第十二条（节选）　市农业农村主管部门、自然资源和规划部门应当会同兴化市、海陵区、姜堰区人民政府编制垛田保护规划，
会同办理
-/
def check_3da8cfe813da_12 : Rule := ⟨.joint, "市农业农村主管部门、自然资源和规划部门", "会同兴化市、海陵区、姜堰区人民政府", "编制垛田保护规划"⟩
theorem rule_3da8cfe813da_12 (e : Evidence) :
    review check_3da8cfe813da_12 e = .complete ↔ fulfilled check_3da8cfe813da_12 e :=
  complete_iff check_3da8cfe813da_12 e
example : tests check_3da8cfe813da_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第十四条（节选）　对巡查发现的不属于本部门职权范围的事项，应当及时移交有管辖权的部门处理。
及时办理
-/
def check_3da8cfe813da_14 : Rule := ⟨.time, "对巡查发现的不属于本部门职权范围的事项，", "及时", "移交有管辖权的部门处理"⟩
theorem rule_3da8cfe813da_14 (e : Evidence) :
    review check_3da8cfe813da_14 e = .complete ↔ fulfilled check_3da8cfe813da_14 e :=
  complete_iff check_3da8cfe813da_14 e
example : tests check_3da8cfe813da_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第十三条（节选）　物业服务企业、居民委员会、村民委员会应当定期将住宅装饰装修登记情况报告房屋所在地县级市（区）住房和城乡建设部门。
周期办理
-/
def check_37e02e8eeca7_13 : Rule := ⟨.period, "物业服务企业、居民委员会、村民委员会", "定期", "将住宅装饰装修登记情况报告房屋所在地县级市（区）住房和城乡建设部门"⟩
theorem rule_37e02e8eeca7_13 (e : Evidence) :
    review check_37e02e8eeca7_13 e = .complete ↔ fulfilled check_37e02e8eeca7_13 e :=
  complete_iff check_37e02e8eeca7_13 e
example : tests check_37e02e8eeca7_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第二十九条（节选）　市、县级市（区）人民政府应当定期组织开展标准化宣传教育活动，
周期办理
-/
def check_8b345bf64c37_29 : Rule := ⟨.period, "市、县级市（区）人民政府", "定期", "组织开展标准化宣传教育活动"⟩
theorem rule_8b345bf64c37_29 (e : Evidence) :
    review check_8b345bf64c37_29 e = .complete ↔ fulfilled check_8b345bf64c37_29 e :=
  complete_iff check_8b345bf64c37_29 e
example : tests check_8b345bf64c37_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第十六条（节选）　向水体排放污染物的企业事业单位和其他生产经营者，应当按照法律、法规和环境保护行政主管部门的规定设置排污口；
依指定依据办理
-/
def check_91529792f64c_16 : Rule := ⟨.basis, "向水体排放污染物的企业事业单位和其他生产经营者，", "按照法律、法规和环境保护行政主管部门的规定", "设置排污口"⟩
theorem rule_91529792f64c_16 (e : Evidence) :
    review check_91529792f64c_16 e = .complete ↔ fulfilled check_91529792f64c_16 e :=
  complete_iff check_91529792f64c_16 e
example : tests check_91529792f64c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第二十八条（节选）　市、县级市（区）人民政府应当定期向本级人民代表大会常务委员会报告河湖治理管护工作。
周期办理
-/
def check_4aee7ae41467_28 : Rule := ⟨.period, "市、县级市（区）人民政府", "定期", "向本级人民代表大会常务委员会报告河湖治理管护工作"⟩
theorem rule_4aee7ae41467_28 (e : Evidence) :
    review check_4aee7ae41467_28 e = .complete ↔ fulfilled check_4aee7ae41467_28 e :=
  complete_iff check_4aee7ae41467_28 e
example : tests check_4aee7ae41467_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第十三条（节选）　消防救援机构应当定期向公众开放消防站，
周期办理
-/
def check_4aaa91f4290a_13 : Rule := ⟨.period, "消防救援机构", "定期", "向公众开放消防站"⟩
theorem rule_4aaa91f4290a_13 (e : Evidence) :
    review check_4aaa91f4290a_13 e = .complete ↔ fulfilled check_4aaa91f4290a_13 e :=
  complete_iff check_4aaa91f4290a_13 e
example : tests check_4aaa91f4290a_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第九条（节选）　相关行政管理部门应当及时依法处理。
及时办理
-/
def check_60f694c8ea35_9 : Rule := ⟨.time, "相关行政管理部门", "及时", "依法处理"⟩
theorem rule_60f694c8ea35_9 (e : Evidence) :
    review check_60f694c8ea35_9 e = .complete ↔ fulfilled check_60f694c8ea35_9 e :=
  complete_iff check_60f694c8ea35_9 e
example : tests check_60f694c8ea35_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第三十条（节选）　发生电梯事故的，电梯使用单位应当立即通知维护保养单位组织排险救援，
立即办理
-/
def check_1fbe2c8d7213_30 : Rule := ⟨.time, "发生电梯事故的，电梯使用单位", "立即", "通知维护保养单位组织排险救援"⟩
theorem rule_1fbe2c8d7213_30 (e : Evidence) :
    review check_1fbe2c8d7213_30 e = .complete ↔ fulfilled check_1fbe2c8d7213_30 e :=
  complete_iff check_1fbe2c8d7213_30 e
example : tests check_1fbe2c8d7213_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第十二条（节选）　市场监督管理（知识产权）部门应当定期评估、发布商标品牌发展状况；
周期办理
-/
def check_d96ca45a26fa_12 : Rule := ⟨.period, "市场监督管理（知识产权）部门", "定期", "评估、发布商标品牌发展状况"⟩
theorem rule_d96ca45a26fa_12 (e : Evidence) :
    review check_d96ca45a26fa_12 e = .complete ↔ fulfilled check_d96ca45a26fa_12 e :=
  complete_iff check_d96ca45a26fa_12 e
example : tests check_d96ca45a26fa_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第十四条（节选）　市场监督管理（知识产权）部门应当会同有关部门加强数据相关知识产权登记的宣传、指导，
会同办理
-/
def check_d96ca45a26fa_14 : Rule := ⟨.joint, "市场监督管理（知识产权）部门", "会同有关部门", "加强数据相关知识产权登记的宣传、指导"⟩
theorem rule_d96ca45a26fa_14 (e : Evidence) :
    review check_d96ca45a26fa_14 e = .complete ↔ fulfilled check_d96ca45a26fa_14 e :=
  complete_iff check_d96ca45a26fa_14 e
example : tests check_d96ca45a26fa_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第十六条（节选）　市场监督管理（知识产权）部门应当会同科技、工业和信息化等部门组织开展高等学校、科研机构存量专利的转化运用，
会同办理
-/
def check_d96ca45a26fa_16 : Rule := ⟨.joint, "市场监督管理（知识产权）部门", "会同科技、工业和信息化等部门", "组织开展高等学校、科研机构存量专利的转化运用"⟩
theorem rule_d96ca45a26fa_16 (e : Evidence) :
    review check_d96ca45a26fa_16 e = .complete ↔ fulfilled check_d96ca45a26fa_16 e :=
  complete_iff check_d96ca45a26fa_16 e
example : tests check_d96ca45a26fa_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第二十二条（节选）　市场监督管理（知识产权）部门应当会同有关部门加强地理标志产品的管理和保护，
会同办理
-/
def check_d96ca45a26fa_22 : Rule := ⟨.joint, "市场监督管理（知识产权）部门", "会同有关部门", "加强地理标志产品的管理和保护"⟩
theorem rule_d96ca45a26fa_22 (e : Evidence) :
    review check_d96ca45a26fa_22 e = .complete ↔ fulfilled check_d96ca45a26fa_22 e :=
  complete_iff check_d96ca45a26fa_22 e
example : tests check_d96ca45a26fa_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
