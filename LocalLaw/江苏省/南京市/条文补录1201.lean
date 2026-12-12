import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第十九条（节选）　教育行政主管部门应当及时办理接管手续。
及时办理
-/
def check_2b08650ee011_19 : Rule := ⟨.time, "教育行政主管部门", "及时", "办理接管手续"⟩
theorem rule_2b08650ee011_19 (e : Evidence) :
    review check_2b08650ee011_19 e = .complete ↔ fulfilled check_2b08650ee011_19 e :=
  complete_iff check_2b08650ee011_19 e
example : tests check_2b08650ee011_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第十一条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_df2e58e35d50_11 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_df2e58e35d50_11 (e : Evidence) :
    review check_df2e58e35d50_11 e = .complete ↔ fulfilled check_df2e58e35d50_11 e :=
  complete_iff check_df2e58e35d50_11 e
example : tests check_df2e58e35d50_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第二十三条（节选）　市人民政府接受返还或者补助款项，应当及时向常务委员会报告有关情况。
及时办理
-/
def check_553514854e2c_23 : Rule := ⟨.time, "市人民政府接受返还或者补助款项，", "及时", "向常务委员会报告有关情况"⟩
theorem rule_553514854e2c_23 (e : Evidence) :
    review check_553514854e2c_23 e = .complete ↔ fulfilled check_553514854e2c_23 e :=
  complete_iff check_553514854e2c_23 e
example : tests check_553514854e2c_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第二十九条（节选）　市人民政府对计划和预算执行过程中出现的重大情况和问题，应当及时向常务委员会报告。
及时办理
-/
def check_553514854e2c_29 : Rule := ⟨.time, "市人民政府对计划和预算执行过程中出现的重大情况和问题，", "及时", "向常务委员会报告"⟩
theorem rule_553514854e2c_29 (e : Evidence) :
    review check_553514854e2c_29 e = .complete ↔ fulfilled check_553514854e2c_29 e :=
  complete_iff check_553514854e2c_29 e
example : tests check_553514854e2c_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第三十一条（节选）　有关的专门委员会的审议意见，应当及时印发会议。
及时办理
-/
def check_7790d977aa8b_31 : Rule := ⟨.time, "有关的专门委员会的审议意见，", "及时", "印发会议"⟩
theorem rule_7790d977aa8b_31 (e : Evidence) :
    review check_7790d977aa8b_31 e = .complete ↔ fulfilled check_7790d977aa8b_31 e :=
  complete_iff check_7790d977aa8b_31 e
example : tests check_7790d977aa8b_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第四十条（节选）　有关的专门委员会的审查意见，应当及时印发会议。
及时办理
-/
def check_7790d977aa8b_40 : Rule := ⟨.time, "有关的专门委员会的审查意见，", "及时", "印发会议"⟩
theorem rule_7790d977aa8b_40 (e : Evidence) :
    review check_7790d977aa8b_40 e = .complete ↔ fulfilled check_7790d977aa8b_40 e :=
  complete_iff check_7790d977aa8b_40 e
example : tests check_7790d977aa8b_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第四十四条（节选）　提名人应当如实介绍候选人的情况。
如实提供
-/
def check_7790d977aa8b_44 : Rule := ⟨.truthful, "提名人", "如实", "介绍候选人的情况"⟩
theorem rule_7790d977aa8b_44 (e : Evidence) :
    review check_7790d977aa8b_44 e = .complete ↔ fulfilled check_7790d977aa8b_44 e :=
  complete_iff check_7790d977aa8b_44 e
example : tests check_7790d977aa8b_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第十五条（节选）　业主大会、业主委员会作出的决定应当及时告知居（村）民委员会。
及时办理
-/
def check_0d36b2fd5de1_15 : Rule := ⟨.time, "业主大会、业主委员会作出的决定", "及时", "告知居（村）民委员会"⟩
theorem rule_0d36b2fd5de1_15 (e : Evidence) :
    review check_0d36b2fd5de1_15 e = .complete ↔ fulfilled check_0d36b2fd5de1_15 e :=
  complete_iff check_0d36b2fd5de1_15 e
example : tests check_0d36b2fd5de1_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第二十四条（节选）　业主委员会任期届满三个月前，应当书面告知街道办事处（镇人民政府）、居（村）民委员会。
书面方式
-/
def check_0d36b2fd5de1_24 : Rule := ⟨.written, "业主委员会任期届满三个月前，", "书面", "告知街道办事处（镇人民政府）、居（村）民委员会"⟩
theorem rule_0d36b2fd5de1_24 (e : Evidence) :
    review check_0d36b2fd5de1_24 e = .complete ↔ fulfilled check_0d36b2fd5de1_24 e :=
  complete_iff check_0d36b2fd5de1_24 e
example : tests check_0d36b2fd5de1_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第五十五条（节选）　业主应当按时交纳公共水电分摊费。
按时办理
-/
def check_0d36b2fd5de1_55 : Rule := ⟨.time, "业主", "按时", "交纳公共水电分摊费"⟩
theorem rule_0d36b2fd5de1_55 (e : Evidence) :
    review check_0d36b2fd5de1_55 e = .complete ↔ fulfilled check_0d36b2fd5de1_55 e :=
  complete_iff check_0d36b2fd5de1_55 e
example : tests check_0d36b2fd5de1_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第三十七条（节选）　管理中心应当定期检查单位执行住房公积金管理相关规定情况，
周期办理
-/
def check_3bb4f3e4859a_37 : Rule := ⟨.period, "管理中心", "定期", "检查单位执行住房公积金管理相关规定情况"⟩
theorem rule_3bb4f3e4859a_37 (e : Evidence) :
    review check_3bb4f3e4859a_37 e = .complete ↔ fulfilled check_3bb4f3e4859a_37 e :=
  complete_iff check_3bb4f3e4859a_37 e
example : tests check_3bb4f3e4859a_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第九条（节选）　供节水行政主管部门应当定期会同相关行政主管部门对供水专项规划进行评估。
周期办理
-/
def check_489c86034bc0_9 : Rule := ⟨.period, "供节水行政主管部门", "定期", "会同相关行政主管部门对供水专项规划进行评估"⟩
theorem rule_489c86034bc0_9 (e : Evidence) :
    review check_489c86034bc0_9 e = .complete ↔ fulfilled check_489c86034bc0_9 e :=
  complete_iff check_489c86034bc0_9 e
example : tests check_489c86034bc0_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第二十三条（节选）　发现结算水表损坏的，应当及时通知供水单位，
及时办理
-/
def check_489c86034bc0_23 : Rule := ⟨.time, "发现结算水表损坏的，", "及时", "通知供水单位"⟩
theorem rule_489c86034bc0_23 (e : Evidence) :
    review check_489c86034bc0_23 e = .complete ↔ fulfilled check_489c86034bc0_23 e :=
  complete_iff check_489c86034bc0_23 e
example : tests check_489c86034bc0_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第三十六条（节选）　建设工程施工中造成供水设施损坏的，建设单位、施工单位应当及时通知供水单位修复，
及时办理
-/
def check_489c86034bc0_36 : Rule := ⟨.time, "建设工程施工中造成供水设施损坏的，建设单位、施工单位", "及时", "通知供水单位修复"⟩
theorem rule_489c86034bc0_36 (e : Evidence) :
    review check_489c86034bc0_36 e = .complete ↔ fulfilled check_489c86034bc0_36 e :=
  complete_iff check_489c86034bc0_36 e
example : tests check_489c86034bc0_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第二十二条（节选）　中医药主管部门应当会同教育行政主管部门推进金陵医派等中医药学术教材的活化利用，
会同办理
-/
def check_afaf7c9fd468_22 : Rule := ⟨.joint, "中医药主管部门", "会同教育行政主管部门", "推进金陵医派等中医药学术教材的活化利用"⟩
theorem rule_afaf7c9fd468_22 (e : Evidence) :
    review check_afaf7c9fd468_22 e = .complete ↔ fulfilled check_afaf7c9fd468_22 e :=
  complete_iff check_afaf7c9fd468_22 e
example : tests check_afaf7c9fd468_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第二十五条（节选）　中医药主管部门应当会同科学技术行政主管部门建立健全中医药科技管理机制和科研评价体系，
会同办理
-/
def check_afaf7c9fd468_25 : Rule := ⟨.joint, "中医药主管部门", "会同科学技术行政主管部门", "建立健全中医药科技管理机制和科研评价体系"⟩
theorem rule_afaf7c9fd468_25 (e : Evidence) :
    review check_afaf7c9fd468_25 e = .complete ↔ fulfilled check_afaf7c9fd468_25 e :=
  complete_iff check_afaf7c9fd468_25 e
example : tests check_afaf7c9fd468_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第四十八条（节选）　发生影响公共客运运营安全的紧急情况时，公共客运经营者及其从业人员应当及时采取疏散乘客和车辆、限制客流、停止运行等应急措施，
及时办理
-/
def check_ea838167428b_48 : Rule := ⟨.time, "发生影响公共客运运营安全的紧急情况时，公共客运经营者及其从业人员", "及时", "采取疏散乘客和车辆、限制客流、停止运行等应急措施"⟩
theorem rule_ea838167428b_48 (e : Evidence) :
    review check_ea838167428b_48 e = .complete ↔ fulfilled check_ea838167428b_48 e :=
  complete_iff check_ea838167428b_48 e
example : tests check_ea838167428b_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第十五条（节选）　经批准挖掘或者占用公路、公路用地，或者有其他损害公路路产行为的，应当按照国家、省规定向交通部门缴纳有关费用。
依指定依据办理
-/
def check_62b28c224f87_15 : Rule := ⟨.basis, "经批准挖掘或者占用公路、公路用地，或者有其他损害公路路产行为的，", "按照国家、省规定", "向交通部门缴纳有关费用"⟩
theorem rule_62b28c224f87_15 (e : Evidence) :
    review check_62b28c224f87_15 e = .complete ↔ fulfilled check_62b28c224f87_15 e :=
  complete_iff check_62b28c224f87_15 e
example : tests check_62b28c224f87_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第二十条（节选）　因交通事故造成公路设施毁坏的，公安部门在处理事故时应当及时通知交通部门勘验损失。
及时办理
-/
def check_62b28c224f87_20 : Rule := ⟨.time, "因交通事故造成公路设施毁坏的，公安部门在处理事故时", "及时", "通知交通部门勘验损失"⟩
theorem rule_62b28c224f87_20 (e : Evidence) :
    review check_62b28c224f87_20 e = .complete ↔ fulfilled check_62b28c224f87_20 e :=
  complete_iff check_62b28c224f87_20 e
example : tests check_62b28c224f87_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市关于禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
原文节选
第十三条（节选）　接到举报的相关部门应当及时处理并答复监督、举报人。
及时办理
-/
def check_25494bda036b_13 : Rule := ⟨.time, "接到举报的相关部门", "及时", "处理并答复监督、举报人"⟩
theorem rule_25494bda036b_13 (e : Evidence) :
    review check_25494bda036b_13 e = .complete ↔ fulfilled check_25494bda036b_13 e :=
  complete_iff check_25494bda036b_13 e
example : tests check_25494bda036b_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第二十条（节选）　犬只伤人的，养犬人或者携犬人应当立即将伤者送至医疗机构诊治，
立即办理
-/
def check_7856588b0f28_20 : Rule := ⟨.time, "犬只伤人的，养犬人或者携犬人", "立即", "将伤者送至医疗机构诊治"⟩
theorem rule_7856588b0f28_20 (e : Evidence) :
    review check_7856588b0f28_20 e = .complete ↔ fulfilled check_7856588b0f28_20 e :=
  complete_iff check_7856588b0f28_20 e
example : tests check_7856588b0f28_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第二十三条（节选）　智慧养老服务平台应当定期发布和更新养老服务组织信息，
周期办理
-/
def check_bec7f38206cb_23 : Rule := ⟨.period, "智慧养老服务平台", "定期", "发布和更新养老服务组织信息"⟩
theorem rule_bec7f38206cb_23 (e : Evidence) :
    review check_bec7f38206cb_23 e = .complete ↔ fulfilled check_bec7f38206cb_23 e :=
  complete_iff check_bec7f38206cb_23 e
example : tests check_bec7f38206cb_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第六十一条（节选）　民政行政主管部门应当每年牵头组织养老服务设施的规划和建设专项检查。
逐年办理
-/
def check_bec7f38206cb_61 : Rule := ⟨.period, "民政行政主管部门", "每年", "牵头组织养老服务设施的规划和建设专项检查"⟩
theorem rule_bec7f38206cb_61 (e : Evidence) :
    review check_bec7f38206cb_61 e = .complete ↔ fulfilled check_bec7f38206cb_61 e :=
  complete_iff check_bec7f38206cb_61 e
example : tests check_bec7f38206cb_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第十六条（节选）　相关资料应当及时移交工程管理主体。
及时办理
-/
def check_48671c1c494c_16 : Rule := ⟨.time, "相关资料", "及时", "移交工程管理主体"⟩
theorem rule_48671c1c494c_16 (e : Evidence) :
    review check_48671c1c494c_16 e = .complete ↔ fulfilled check_48671c1c494c_16 e :=
  complete_iff check_48671c1c494c_16 e
example : tests check_48671c1c494c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第七十六条（节选）　地方性法规施行后上位法制定、修改或者废止的，法规规定的市有关主管机关应当及时对地方性法规进行研究，
及时办理
-/
def check_6e31a4b6b7a9_76 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，法规规定的市有关主管机关", "及时", "对地方性法规进行研究"⟩
theorem rule_6e31a4b6b7a9_76 (e : Evidence) :
    review check_6e31a4b6b7a9_76 e = .complete ↔ fulfilled check_6e31a4b6b7a9_76 e :=
  complete_iff check_6e31a4b6b7a9_76 e
example : tests check_6e31a4b6b7a9_76 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第十九条（节选）　对来本市工作的华侨人才，有关部门应当按照相关规定提供创业、工作和生活便利。
依指定依据办理
-/
def check_1e1b99f27bb0_19 : Rule := ⟨.basis, "对来本市工作的华侨人才，有关部门", "按照相关规定", "提供创业、工作和生活便利"⟩
theorem rule_1e1b99f27bb0_19 (e : Evidence) :
    review check_1e1b99f27bb0_19 e = .complete ↔ fulfilled check_1e1b99f27bb0_19 e :=
  complete_iff check_1e1b99f27bb0_19 e
example : tests check_1e1b99f27bb0_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第十一条（节选）　南朝陵墓石刻保护范围内的土地应当按照国家有关规定确定为文物古迹用地，
依指定依据办理
-/
def check_d871679cdd1c_11 : Rule := ⟨.basis, "南朝陵墓石刻保护范围内的土地", "按照国家有关规定", "确定为文物古迹用地"⟩
theorem rule_d871679cdd1c_11 (e : Evidence) :
    review check_d871679cdd1c_11 e = .complete ↔ fulfilled check_d871679cdd1c_11 e :=
  complete_iff check_d871679cdd1c_11 e
example : tests check_d871679cdd1c_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第二十条（节选）　市场经营者应当定期公布市场信息，
周期办理
-/
def check_6b0c94a089c5_20 : Rule := ⟨.period, "市场经营者", "定期", "公布市场信息"⟩
theorem rule_6b0c94a089c5_20 (e : Evidence) :
    review check_6b0c94a089c5_20 e = .complete ↔ fulfilled check_6b0c94a089c5_20 e :=
  complete_iff check_6b0c94a089c5_20 e
example : tests check_6b0c94a089c5_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第三十八条（节选）　发展和改革、生态环境行政主管部门应当会同有关行政主管部门推进塑料废弃物规范回收利用和处置，
会同办理
-/
def check_121b064c85d5_38 : Rule := ⟨.joint, "发展和改革、生态环境行政主管部门", "会同有关行政主管部门", "推进塑料废弃物规范回收利用和处置"⟩
theorem rule_121b064c85d5_38 (e : Evidence) :
    review check_121b064c85d5_38 e = .complete ↔ fulfilled check_121b064c85d5_38 e :=
  complete_iff check_121b064c85d5_38 e
example : tests check_121b064c85d5_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第十条（节选）　规划和自然资源行政主管部门以及其他有关行政主管部门，应当及时受理投诉举报，
及时办理
-/
def check_569a40208a01_10 : Rule := ⟨.time, "规划和自然资源行政主管部门以及其他有关行政主管部门，", "及时", "受理投诉举报"⟩
theorem rule_569a40208a01_10 (e : Evidence) :
    review check_569a40208a01_10 e = .complete ↔ fulfilled check_569a40208a01_10 e :=
  complete_iff check_569a40208a01_10 e
example : tests check_569a40208a01_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第二十四条（节选）　规划和自然资源行政主管部门应当会同有关行政主管部门建立城镇低效用地再开发激励机制，
会同办理
-/
def check_569a40208a01_24 : Rule := ⟨.joint, "规划和自然资源行政主管部门", "会同有关行政主管部门", "建立城镇低效用地再开发激励机制"⟩
theorem rule_569a40208a01_24 (e : Evidence) :
    review check_569a40208a01_24 e = .complete ↔ fulfilled check_569a40208a01_24 e :=
  complete_iff check_569a40208a01_24 e
example : tests check_569a40208a01_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第四十八条（节选）　市、区、镇人民政府应当定期向本级人民代表大会常务委员会或者镇人民代表大会报告国土空间规划的编制和实施情况，
周期办理
-/
def check_569a40208a01_48 : Rule := ⟨.period, "市、区、镇人民政府", "定期", "向本级人民代表大会常务委员会或者镇人民代表大会报告国土空间规划的编制和实施情况"⟩
theorem rule_569a40208a01_48 (e : Evidence) :
    review check_569a40208a01_48 e = .complete ↔ fulfilled check_569a40208a01_48 e :=
  complete_iff check_569a40208a01_48 e
example : tests check_569a40208a01_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第二十三条（节选）　申请人申请最低生活保障待遇，应当如实反映家庭收入情况。
如实提供
-/
def check_70a9780dd790_23 : Rule := ⟨.truthful, "申请人申请最低生活保障待遇，", "如实", "反映家庭收入情况"⟩
theorem rule_70a9780dd790_23 (e : Evidence) :
    review check_70a9780dd790_23 e = .complete ↔ fulfilled check_70a9780dd790_23 e :=
  complete_iff check_70a9780dd790_23 e
example : tests check_70a9780dd790_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第二十七条（节选）　最低生活保障对象享受最低生活保障待遇后，居住地和户籍地不一致的家庭，区、县民政部门应当书面告知其在三个月内将户口迁至居住地。
书面方式
-/
def check_70a9780dd790_27 : Rule := ⟨.written, "最低生活保障对象享受最低生活保障待遇后，居住地和户籍地不一致的家庭，区、县民政部门", "书面", "告知其在三个月内将户口迁至居住地"⟩
theorem rule_70a9780dd790_27 (e : Evidence) :
    review check_70a9780dd790_27 e = .complete ↔ fulfilled check_70a9780dd790_27 e :=
  complete_iff check_70a9780dd790_27 e
example : tests check_70a9780dd790_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第十三条（节选）　有关组织和个人应当如实提供必需的信息。
如实提供
-/
def check_b209d5eb9e30_13 : Rule := ⟨.truthful, "有关组织和个人", "如实", "提供必需的信息"⟩
theorem rule_b209d5eb9e30_13 (e : Evidence) :
    review check_b209d5eb9e30_13 e = .complete ↔ fulfilled check_b209d5eb9e30_13 e :=
  complete_iff check_b209d5eb9e30_13 e
example : tests check_b209d5eb9e30_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第二十四条（节选）　发现正在建设的违法建设行为，城市管理行政执法部门或者规划行政主管部门应当立即责令停止建设、限期拆除。
立即办理
-/
def check_d8a6dd6de064_24 : Rule := ⟨.time, "发现正在建设的违法建设行为，城市管理行政执法部门或者规划行政主管部门", "立即", "责令停止建设、限期拆除"⟩
theorem rule_d8a6dd6de064_24 (e : Evidence) :
    review check_d8a6dd6de064_24 e = .complete ↔ fulfilled check_d8a6dd6de064_24 e :=
  complete_iff check_d8a6dd6de064_24 e
example : tests check_d8a6dd6de064_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第十二条（节选）　占用期内因城市建设需要，占用单位和个人应当及时拆除占用城市道路设施上的各种建筑和设施。
及时办理
-/
def check_bb4c8abab332_12 : Rule := ⟨.time, "占用期内因城市建设需要，占用单位和个人", "及时", "拆除占用城市道路设施上的各种建筑和设施"⟩
theorem rule_bb4c8abab332_12 (e : Evidence) :
    review check_bb4c8abab332_12 e = .complete ↔ fulfilled check_bb4c8abab332_12 e :=
  complete_iff check_bb4c8abab332_12 e
example : tests check_bb4c8abab332_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第十九条（节选）　企业事业单位和其他生产经营者应当按照相关规定设置大气污染物排放口，
依指定依据办理
-/
def check_7be9f2a3a457_19 : Rule := ⟨.basis, "企业事业单位和其他生产经营者", "按照相关规定", "设置大气污染物排放口"⟩
theorem rule_7be9f2a3a457_19 (e : Evidence) :
    review check_7be9f2a3a457_19 e = .complete ↔ fulfilled check_7be9f2a3a457_19 e :=
  complete_iff check_7be9f2a3a457_19 e
example : tests check_7be9f2a3a457_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第三十三条（节选）　风景名胜区管理机构应当会同有关部门对特色街区内商业老字号经营者给予扶持，
会同办理
-/
def check_76c6519fcf02_33 : Rule := ⟨.joint, "风景名胜区管理机构", "会同有关部门", "对特色街区内商业老字号经营者给予扶持"⟩
theorem rule_76c6519fcf02_33 (e : Evidence) :
    review check_76c6519fcf02_33 e = .complete ↔ fulfilled check_76c6519fcf02_33 e :=
  complete_iff check_76c6519fcf02_33 e
example : tests check_76c6519fcf02_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当及时宣传和客观报道见义勇为先进事迹，
及时办理
-/
def check_7f7dfbdd987e_7 : Rule := ⟨.time, "广播、电视、报刊、网络等媒体", "及时", "宣传和客观报道见义勇为先进事迹"⟩
theorem rule_7f7dfbdd987e_7 (e : Evidence) :
    review check_7f7dfbdd987e_7 e = .complete ↔ fulfilled check_7f7dfbdd987e_7 e :=
  complete_iff check_7f7dfbdd987e_7 e
example : tests check_7f7dfbdd987e_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第十一条（节选）　区公安机关受理见义勇为举荐、申报后，应当及时组织调查、核实，
及时办理
-/
def check_7f7dfbdd987e_11 : Rule := ⟨.time, "区公安机关受理见义勇为举荐、申报后，", "及时", "组织调查、核实"⟩
theorem rule_7f7dfbdd987e_11 (e : Evidence) :
    review check_7f7dfbdd987e_11 e = .complete ↔ fulfilled check_7f7dfbdd987e_11 e :=
  complete_iff check_7f7dfbdd987e_11 e
example : tests check_7f7dfbdd987e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第十六条（节选）　对需要报市、区人民政府奖励的见义勇为人员，公安机关应当及时办理申报，
及时办理
-/
def check_7f7dfbdd987e_16 : Rule := ⟨.time, "对需要报市、区人民政府奖励的见义勇为人员，公安机关", "及时", "办理申报"⟩
theorem rule_7f7dfbdd987e_16 (e : Evidence) :
    review check_7f7dfbdd987e_16 e = .complete ↔ fulfilled check_7f7dfbdd987e_16 e :=
  complete_iff check_7f7dfbdd987e_16 e
example : tests check_7f7dfbdd987e_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第十九条（节选）　市、区人民政府应当定期开展见义勇为人员荣誉称号的授予工作。
周期办理
-/
def check_7f7dfbdd987e_19 : Rule := ⟨.period, "市、区人民政府", "定期", "开展见义勇为人员荣誉称号的授予工作"⟩
theorem rule_7f7dfbdd987e_19 (e : Evidence) :
    review check_7f7dfbdd987e_19 e = .complete ↔ fulfilled check_7f7dfbdd987e_19 e :=
  complete_iff check_7f7dfbdd987e_19 e
example : tests check_7f7dfbdd987e_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第二十一条（节选）　国家机关、社会团体和企业事业单位，应当按照相关规定对本系统、本单位的见义勇为人员给予奖励。
依指定依据办理
-/
def check_7f7dfbdd987e_21 : Rule := ⟨.basis, "国家机关、社会团体和企业事业单位，", "按照相关规定", "对本系统、本单位的见义勇为人员给予奖励"⟩
theorem rule_7f7dfbdd987e_21 (e : Evidence) :
    review check_7f7dfbdd987e_21 e = .complete ↔ fulfilled check_7f7dfbdd987e_21 e :=
  complete_iff check_7f7dfbdd987e_21 e
example : tests check_7f7dfbdd987e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第二十三条（节选）　任何单位和个人对正在实施见义勇为的人员，应当及时予以援助和保护；
及时办理
-/
def check_7f7dfbdd987e_23 : Rule := ⟨.time, "任何单位和个人对正在实施见义勇为的人员，", "及时", "予以援助和保护"⟩
theorem rule_7f7dfbdd987e_23 (e : Evidence) :
    review check_7f7dfbdd987e_23 e = .complete ↔ fulfilled check_7f7dfbdd987e_23 e :=
  complete_iff check_7f7dfbdd987e_23 e
example : tests check_7f7dfbdd987e_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第二十条（节选）　文化娱乐场所的经营者、住宿经营者，在经营活动中发现可能侵害妇女权益的违法犯罪行为，应当及时向公安机关报告。
及时办理
-/
def check_b4f23f7b5c93_20 : Rule := ⟨.time, "文化娱乐场所的经营者、住宿经营者，在经营活动中发现可能侵害妇女权益的违法犯罪行为，", "及时", "向公安机关报告"⟩
theorem rule_b4f23f7b5c93_20 (e : Evidence) :
    review check_b4f23f7b5c93_20 e = .complete ↔ fulfilled check_b4f23f7b5c93_20 e :=
  complete_iff check_b4f23f7b5c93_20 e
example : tests check_b4f23f7b5c93_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第二十七条（节选）　律师事务所应当如实将律师参与公益法律服务、职业与专业培训、涉外法治建设等执业成本计入相应会计科目。
如实提供
-/
def check_b837f99564d0_27 : Rule := ⟨.truthful, "律师事务所", "如实", "将律师参与公益法律服务、职业与专业培训、涉外法治建设等执业成本计入相应会计科目"⟩
theorem rule_b837f99564d0_27 (e : Evidence) :
    review check_b837f99564d0_27 e = .complete ↔ fulfilled check_b837f99564d0_27 e :=
  complete_iff check_b837f99564d0_27 e
example : tests check_b837f99564d0_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第十三条（节选）　志愿者协会的分支（代表）机构和基层志愿服务组织，应当按照志愿者协会章程的规定开展志愿服务活动。
依指定依据办理
-/
def check_da3237635d9a_13 : Rule := ⟨.basis, "志愿者协会的分支（代表）机构和基层志愿服务组织，", "按照志愿者协会章程的规定", "开展志愿服务活动"⟩
theorem rule_da3237635d9a_13 (e : Evidence) :
    review check_da3237635d9a_13 e = .complete ↔ fulfilled check_da3237635d9a_13 e :=
  complete_iff check_da3237635d9a_13 e
example : tests check_da3237635d9a_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第十七条（节选）　制止无效的，应当及时向房屋所在地的区房屋安全行政主管部门报告，
及时办理
-/
def check_6d2f56e34b06_17 : Rule := ⟨.time, "制止无效的，", "及时", "向房屋所在地的区房屋安全行政主管部门报告"⟩
theorem rule_6d2f56e34b06_17 (e : Evidence) :
    review check_6d2f56e34b06_17 e = .complete ↔ fulfilled check_6d2f56e34b06_17 e :=
  complete_iff check_6d2f56e34b06_17 e
example : tests check_6d2f56e34b06_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第三十一条（节选）　房屋使用安全责任人及使用人拒不迁出的，区人民政府应当及时采取应急处置措施，
及时办理
-/
def check_6d2f56e34b06_31 : Rule := ⟨.time, "房屋使用安全责任人及使用人拒不迁出的，区人民政府", "及时", "采取应急处置措施"⟩
theorem rule_6d2f56e34b06_31 (e : Evidence) :
    review check_6d2f56e34b06_31 e = .complete ↔ fulfilled check_6d2f56e34b06_31 e :=
  complete_iff check_6d2f56e34b06_31 e
example : tests check_6d2f56e34b06_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第十六条（节选）　技术交易服务机构应当按时提供业务统计报表，
按时办理
-/
def check_6746d94ace10_16 : Rule := ⟨.time, "技术交易服务机构", "按时", "提供业务统计报表"⟩
theorem rule_6746d94ace10_16 (e : Evidence) :
    review check_6746d94ace10_16 e = .complete ↔ fulfilled check_6746d94ace10_16 e :=
  complete_iff check_6746d94ace10_16 e
example : tests check_6746d94ace10_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第十七条（节选）　财政和税务行政管理部门对符合规定的技术交易服务机构，应当按照有关规定给予优惠待遇。
依指定依据办理
-/
def check_6746d94ace10_17 : Rule := ⟨.basis, "财政和税务行政管理部门对符合规定的技术交易服务机构，", "按照有关规定", "给予优惠待遇"⟩
theorem rule_6746d94ace10_17 (e : Evidence) :
    review check_6746d94ace10_17 e = .complete ↔ fulfilled check_6746d94ace10_17 e :=
  complete_iff check_6746d94ace10_17 e
example : tests check_6746d94ace10_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
原文节选
第十二条（节选）　荣誉市民因违反中华人民共和国法律受到刑事处罚，或者有与荣誉市民称号不相称的行为并造成不良影响的，市人民政府应当及时提出撤销其荣誉市民称号的议案，
及时办理
-/
def check_09e123a1c40b_12 : Rule := ⟨.time, "荣誉市民因违反中华人民共和国法律受到刑事处罚，或者有与荣誉市民称号不相称的行为并造成不良影响的，市人民政府", "及时", "提出撤销其荣誉市民称号的议案"⟩
theorem rule_09e123a1c40b_12 (e : Evidence) :
    review check_09e123a1c40b_12 e = .complete ↔ fulfilled check_09e123a1c40b_12 e :=
  complete_iff check_09e123a1c40b_12 e
example : tests check_09e123a1c40b_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第二十八条（节选）　向公共排水设施排放污水的单位和个人，应当按照国家、省有关规定缴纳污水处理费。
依指定依据办理
-/
def check_6c0d80ebec7c_28 : Rule := ⟨.basis, "向公共排水设施排放污水的单位和个人，", "按照国家、省有关规定", "缴纳污水处理费"⟩
theorem rule_6c0d80ebec7c_28 (e : Evidence) :
    review check_6c0d80ebec7c_28 e = .complete ↔ fulfilled check_6c0d80ebec7c_28 e :=
  complete_iff check_6c0d80ebec7c_28 e
example : tests check_6c0d80ebec7c_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第七条（节选）　市、区人民政府应当每年向本级人民代表大会常务委员会报告上年度的政府投资建设项目审计情况，
逐年办理
-/
def check_b57331b048d5_7 : Rule := ⟨.period, "市、区人民政府", "每年", "向本级人民代表大会常务委员会报告上年度的政府投资建设项目审计情况"⟩
theorem rule_b57331b048d5_7 (e : Evidence) :
    review check_b57331b048d5_7 e = .complete ↔ fulfilled check_b57331b048d5_7 e :=
  complete_iff check_b57331b048d5_7 e
example : tests check_b57331b048d5_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第十五条（节选）　督学参与教育督导活动应当按照有关规定给予补助。
依指定依据办理
-/
def check_b2eec7f81bf0_15 : Rule := ⟨.basis, "督学参与教育督导活动", "按照有关规定", "给予补助"⟩
theorem rule_b2eec7f81bf0_15 (e : Evidence) :
    review check_b2eec7f81bf0_15 e = .complete ↔ fulfilled check_b2eec7f81bf0_15 e :=
  complete_iff check_b2eec7f81bf0_15 e
example : tests check_b2eec7f81bf0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第二十五条（节选）　在教育督导中发现违法违规办学、侵犯师生合法权益的行为，以及影响正常教育教学秩序、危及师生生命安全的隐患，应当及时督促学校和相关部门处理。
及时办理
-/
def check_b2eec7f81bf0_25 : Rule := ⟨.time, "在教育督导中发现违法违规办学、侵犯师生合法权益的行为，以及影响正常教育教学秩序、危及师生生命安全的隐患，", "及时", "督促学校和相关部门处理"⟩
theorem rule_b2eec7f81bf0_25 (e : Evidence) :
    review check_b2eec7f81bf0_25 e = .complete ↔ fulfilled check_b2eec7f81bf0_25 e :=
  complete_iff check_b2eec7f81bf0_25 e
example : tests check_b2eec7f81bf0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第三十条（节选）　教育督导机构应当及时总结、推广被督导单位教育管理实践中的有效做法。
及时办理
-/
def check_b2eec7f81bf0_30 : Rule := ⟨.time, "教育督导机构", "及时", "总结、推广被督导单位教育管理实践中的有效做法"⟩
theorem rule_b2eec7f81bf0_30 (e : Evidence) :
    review check_b2eec7f81bf0_30 e = .complete ↔ fulfilled check_b2eec7f81bf0_30 e :=
  complete_iff check_b2eec7f81bf0_30 e
example : tests check_b2eec7f81bf0_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第二十六条（节选）　市精神文明建设指导委员会工作机构应当定期对重点治理工作进行评估，
周期办理
-/
def check_df0d94c62513_26 : Rule := ⟨.period, "市精神文明建设指导委员会工作机构", "定期", "对重点治理工作进行评估"⟩
theorem rule_df0d94c62513_26 (e : Evidence) :
    review check_df0d94c62513_26 e = .complete ↔ fulfilled check_df0d94c62513_26 e :=
  complete_iff check_df0d94c62513_26 e
example : tests check_df0d94c62513_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第三十四条（节选）　对实施见义勇为、无偿献血、造血干细胞捐献、人体器官捐献等文明行为的人员，应当按照有关规定给予奖励。
依指定依据办理
-/
def check_df0d94c62513_34 : Rule := ⟨.basis, "对实施见义勇为、无偿献血、造血干细胞捐献、人体器官捐献等文明行为的人员，", "按照有关规定", "给予奖励"⟩
theorem rule_df0d94c62513_34 (e : Evidence) :
    review check_df0d94c62513_34 e = .complete ↔ fulfilled check_df0d94c62513_34 e :=
  complete_iff check_df0d94c62513_34 e
example : tests check_df0d94c62513_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第六条（节选）　申请设立旅行社，应当按照国家规定的标准向旅游管理部门交纳质量保证金。
依指定依据办理
-/
def check_8467310cf4b0_6 : Rule := ⟨.basis, "申请设立旅行社，", "按照国家规定的标准", "向旅游管理部门交纳质量保证金"⟩
theorem rule_8467310cf4b0_6 (e : Evidence) :
    review check_8467310cf4b0_6 e = .complete ↔ fulfilled check_8467310cf4b0_6 e :=
  complete_iff check_8467310cf4b0_6 e
example : tests check_8467310cf4b0_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第七条（节选）　从事旅行社业务的单位和个人，应当按照国家规定向旅游管理部门提出申请，
依指定依据办理
-/
def check_8467310cf4b0_7 : Rule := ⟨.basis, "从事旅行社业务的单位和个人，", "按照国家规定", "向旅游管理部门提出申请"⟩
theorem rule_8467310cf4b0_7 (e : Evidence) :
    review check_8467310cf4b0_7 e = .complete ↔ fulfilled check_8467310cf4b0_7 e :=
  complete_iff check_8467310cf4b0_7 e
example : tests check_8467310cf4b0_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第十四条（节选）　市旅游行政主管部门应当会同有关部门加强与国际旅游组织的合作，
会同办理
-/
def check_f4392cc579cb_14 : Rule := ⟨.joint, "市旅游行政主管部门", "会同有关部门", "加强与国际旅游组织的合作"⟩
theorem rule_f4392cc579cb_14 (e : Evidence) :
    review check_f4392cc579cb_14 e = .complete ↔ fulfilled check_f4392cc579cb_14 e :=
  complete_iff check_f4392cc579cb_14 e
example : tests check_f4392cc579cb_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第二十九条（节选）　利用公共资源建设的旅游景区应当按照国家、省、市规定对符合减免条件的旅游者实行门票减免；
依指定依据办理
-/
def check_f4392cc579cb_29 : Rule := ⟨.basis, "利用公共资源建设的旅游景区", "按照国家、省、市规定", "对符合减免条件的旅游者实行门票减免"⟩
theorem rule_f4392cc579cb_29 (e : Evidence) :
    review check_f4392cc579cb_29 e = .complete ↔ fulfilled check_f4392cc579cb_29 e :=
  complete_iff check_f4392cc579cb_29 e
example : tests check_f4392cc579cb_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第三十一条（节选）　市旅游行政主管部门应当会同市工商行政主管部门制定邮轮旅游合同规范文本，
会同办理
-/
def check_f4392cc579cb_31 : Rule := ⟨.joint, "市旅游行政主管部门", "会同市工商行政主管部门", "制定邮轮旅游合同规范文本"⟩
theorem rule_f4392cc579cb_31 (e : Evidence) :
    review check_f4392cc579cb_31 e = .complete ↔ fulfilled check_f4392cc579cb_31 e :=
  complete_iff check_f4392cc579cb_31 e
example : tests check_f4392cc579cb_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第三十四条（节选）　实行门票预约预售的景区，应当及时公布景区内旅游者流量。
及时办理
-/
def check_f4392cc579cb_34 : Rule := ⟨.time, "实行门票预约预售的景区，", "及时", "公布景区内旅游者流量"⟩
theorem rule_f4392cc579cb_34 (e : Evidence) :
    review check_f4392cc579cb_34 e = .complete ↔ fulfilled check_f4392cc579cb_34 e :=
  complete_iff check_f4392cc579cb_34 e
example : tests check_f4392cc579cb_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第三十七条（节选）　发生旅游安全事故或者突发事件后，旅游经营者和旅游从业人员应当立即采取救援和处置措施，
立即办理
-/
def check_f4392cc579cb_37 : Rule := ⟨.time, "发生旅游安全事故或者突发事件后，旅游经营者和旅游从业人员", "立即", "采取救援和处置措施"⟩
theorem rule_f4392cc579cb_37 (e : Evidence) :
    review check_f4392cc579cb_37 e = .complete ↔ fulfilled check_f4392cc579cb_37 e :=
  complete_iff check_f4392cc579cb_37 e
example : tests check_f4392cc579cb_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第三十七条（节选）　警报系统警示后应当立即进行搜寻，
立即办理
-/
def check_5e2eff7eb2ce_37 : Rule := ⟨.time, "警报系统警示后", "立即", "进行搜寻"⟩
theorem rule_5e2eff7eb2ce_37 (e : Evidence) :
    review check_5e2eff7eb2ce_37 e = .complete ↔ fulfilled check_5e2eff7eb2ce_37 e :=
  complete_iff check_5e2eff7eb2ce_37 e
example : tests check_5e2eff7eb2ce_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第十条（节选）　组织上述重大活动和实施上述重点项目的单位、部门，应当及时向档案行政管理部门办理有关活动、项目的登记手续。
及时办理
-/
def check_9e9aaedc9ae2_10 : Rule := ⟨.time, "组织上述重大活动和实施上述重点项目的单位、部门，", "及时", "向档案行政管理部门办理有关活动、项目的登记手续"⟩
theorem rule_9e9aaedc9ae2_10 (e : Evidence) :
    review check_9e9aaedc9ae2_10 e = .complete ↔ fulfilled check_9e9aaedc9ae2_10 e :=
  complete_iff check_9e9aaedc9ae2_10 e
example : tests check_9e9aaedc9ae2_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第十六条（节选）　森林防火期内，气象部门和各新闻媒体应当无偿向社会及时发布森林火险等级预报和其他森林防火公益信息。
无偿办理
-/
def check_70f6535ed6b5_16 : Rule := ⟨.free, "森林防火期内，气象部门和各新闻媒体", "无偿", "向社会及时发布森林火险等级预报和其他森林防火公益信息"⟩
theorem rule_70f6535ed6b5_16 (e : Evidence) :
    review check_70f6535ed6b5_16 e = .complete ↔ fulfilled check_70f6535ed6b5_16 e :=
  complete_iff check_70f6535ed6b5_16 e
example : tests check_70f6535ed6b5_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第二十四条（节选）　森林火灾扑灭后，森林消防管理部门应当及时组织有关单位，
及时办理
-/
def check_70f6535ed6b5_24 : Rule := ⟨.time, "森林火灾扑灭后，森林消防管理部门", "及时", "组织有关单位"⟩
theorem rule_70f6535ed6b5_24 (e : Evidence) :
    review check_70f6535ed6b5_24 e = .complete ↔ fulfilled check_70f6535ed6b5_24 e :=
  complete_iff check_70f6535ed6b5_24 e
example : tests check_70f6535ed6b5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第十四条（节选）　对有辅助器具服务需求的困难残疾人，残疾人联合会和财政行政主管部门应当按照有关规定提供实物配发、货币补贴等救助。
依指定依据办理
-/
def check_b6dd69a2af10_14 : Rule := ⟨.basis, "对有辅助器具服务需求的困难残疾人，残疾人联合会和财政行政主管部门", "按照有关规定", "提供实物配发、货币补贴等救助"⟩
theorem rule_b6dd69a2af10_14 (e : Evidence) :
    review check_b6dd69a2af10_14 e = .complete ↔ fulfilled check_b6dd69a2af10_14 e :=
  complete_iff check_b6dd69a2af10_14 e
example : tests check_b6dd69a2af10_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第二十七条（节选）　残疾人联合会应当每年向社会公布用人单位按比例安排残疾人就业情况。
逐年办理
-/
def check_b6dd69a2af10_27 : Rule := ⟨.period, "残疾人联合会", "每年", "向社会公布用人单位按比例安排残疾人就业情况"⟩
theorem rule_b6dd69a2af10_27 (e : Evidence) :
    review check_b6dd69a2af10_27 e = .complete ↔ fulfilled check_b6dd69a2af10_27 e :=
  complete_iff check_b6dd69a2af10_27 e
example : tests check_b6dd69a2af10_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第三十四条（节选）　市城乡建设行政主管部门应当会同市消防救援机构编制防火安全保障方案的技术指引。
会同办理
-/
def check_46663b52e1c9_34 : Rule := ⟨.joint, "市城乡建设行政主管部门", "会同市消防救援机构", "编制防火安全保障方案的技术指引"⟩
theorem rule_46663b52e1c9_34 (e : Evidence) :
    review check_46663b52e1c9_34 e = .complete ↔ fulfilled check_46663b52e1c9_34 e :=
  complete_iff check_46663b52e1c9_34 e
example : tests check_46663b52e1c9_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第四十四条（节选）　桥梁、隧道、综合管廊的经营者、管理者应当定期检查通风排烟设施和消防设施，
周期办理
-/
def check_46663b52e1c9_44 : Rule := ⟨.period, "桥梁、隧道、综合管廊的经营者、管理者", "定期", "检查通风排烟设施和消防设施"⟩
theorem rule_46663b52e1c9_44 (e : Evidence) :
    review check_46663b52e1c9_44 e = .complete ↔ fulfilled check_46663b52e1c9_44 e :=
  complete_iff check_46663b52e1c9_44 e
example : tests check_46663b52e1c9_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第六十八条（节选）　政府购买服务的承接主体应当按照建设工程法律、法规和国家工程建设消防技术标准等有关规定提供服务，
依指定依据办理
-/
def check_46663b52e1c9_68 : Rule := ⟨.basis, "政府购买服务的承接主体", "按照建设工程法律、法规和国家工程建设消防技术标准等有关规定", "提供服务"⟩
theorem rule_46663b52e1c9_68 (e : Evidence) :
    review check_46663b52e1c9_68 e = .complete ↔ fulfilled check_46663b52e1c9_68 e :=
  complete_iff check_46663b52e1c9_68 e
example : tests check_46663b52e1c9_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第五条（节选）　燃气主管部门应当会同有关部门推进燃气安全信息通报和执法协作，
会同办理
-/
def check_13a148e8e314_5 : Rule := ⟨.joint, "燃气主管部门", "会同有关部门", "推进燃气安全信息通报和执法协作"⟩
theorem rule_13a148e8e314_5 (e : Evidence) :
    review check_13a148e8e314_5 e = .complete ↔ fulfilled check_13a148e8e314_5 e :=
  complete_iff check_13a148e8e314_5 e
example : tests check_13a148e8e314_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第三十条（节选）　施工结束后，应当及时清理现场，
及时办理
-/
def check_9cf3b30dee67_30 : Rule := ⟨.time, "施工结束后，", "及时", "清理现场"⟩
theorem rule_9cf3b30dee67_30 (e : Evidence) :
    review check_9cf3b30dee67_30 e = .complete ↔ fulfilled check_9cf3b30dee67_30 e :=
  complete_iff check_9cf3b30dee67_30 e
example : tests check_9cf3b30dee67_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第十九条（节选）　电子商务经营者、物流服务单位、外卖企业应当按照国家有关规定向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况。
依指定依据办理
-/
def check_ed9d801dc2e4_19 : Rule := ⟨.basis, "电子商务经营者、物流服务单位、外卖企业", "按照国家有关规定", "向商务、邮政等主管部门报告塑料袋等一次性塑料制品的使用、回收情况"⟩
theorem rule_ed9d801dc2e4_19 (e : Evidence) :
    review check_ed9d801dc2e4_19 e = .complete ↔ fulfilled check_ed9d801dc2e4_19 e :=
  complete_iff check_ed9d801dc2e4_19 e
example : tests check_ed9d801dc2e4_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第四十一条（节选）　市、区和江北新区生活垃圾管理联席会议办公室应当定期向社会公开生活垃圾分类投放、收集、运输、处置状况和监督管理活动，
周期办理
-/
def check_ed9d801dc2e4_41 : Rule := ⟨.period, "市、区和江北新区生活垃圾管理联席会议办公室", "定期", "向社会公开生活垃圾分类投放、收集、运输、处置状况和监督管理活动"⟩
theorem rule_ed9d801dc2e4_41 (e : Evidence) :
    review check_ed9d801dc2e4_41 e = .complete ↔ fulfilled check_ed9d801dc2e4_41 e :=
  complete_iff check_ed9d801dc2e4_41 e
example : tests check_ed9d801dc2e4_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第十六条（节选）　因设计、制造原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，
立即办理
-/
def check_f55a0c3ff2b0_16 : Rule := ⟨.time, "因设计、制造原因造成电梯存在危及安全的同一性缺陷的，", "立即", "停止生产、主动召回"⟩
theorem rule_f55a0c3ff2b0_16 (e : Evidence) :
    review check_f55a0c3ff2b0_16 e = .complete ↔ fulfilled check_f55a0c3ff2b0_16 e :=
  complete_iff check_f55a0c3ff2b0_16 e
example : tests check_f55a0c3ff2b0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第二十三条（节选）　住宅小区的业主委员会应当及时了解业主意见和建议，
及时办理
-/
def check_f55a0c3ff2b0_23 : Rule := ⟨.time, "住宅小区的业主委员会", "及时", "了解业主意见和建议"⟩
theorem rule_f55a0c3ff2b0_23 (e : Evidence) :
    review check_f55a0c3ff2b0_23 e = .complete ↔ fulfilled check_f55a0c3ff2b0_23 e :=
  complete_iff check_f55a0c3ff2b0_23 e
example : tests check_f55a0c3ff2b0_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第五十四条（节选）　发生电梯事故或者发现严重事故隐患的，使用单位应当立即启动电梯事故应急专项预案，
立即办理
-/
def check_f55a0c3ff2b0_54 : Rule := ⟨.time, "发生电梯事故或者发现严重事故隐患的，使用单位", "立即", "启动电梯事故应急专项预案"⟩
theorem rule_f55a0c3ff2b0_54 (e : Evidence) :
    review check_f55a0c3ff2b0_54 e = .complete ↔ fulfilled check_f55a0c3ff2b0_54 e :=
  complete_iff check_f55a0c3ff2b0_54 e
example : tests check_f55a0c3ff2b0_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第二十二条（节选）　市场监督管理（知识产权）、科技、工业和信息化等部门应当会同有关部门建立健全交易服务展示中心等交易平台，
会同办理
-/
def check_719bc0378481_22 : Rule := ⟨.joint, "市场监督管理（知识产权）、科技、工业和信息化等部门", "会同有关部门", "建立健全交易服务展示中心等交易平台"⟩
theorem rule_719bc0378481_22 (e : Evidence) :
    review check_719bc0378481_22 e = .complete ↔ fulfilled check_719bc0378481_22 e :=
  complete_iff check_719bc0378481_22 e
example : tests check_719bc0378481_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第四十条（节选）　市场监督管理（知识产权）部门应当会同有关部门加强知识产权公共服务平台和专题数据库建设，
会同办理
-/
def check_719bc0378481_40 : Rule := ⟨.joint, "市场监督管理（知识产权）部门", "会同有关部门", "加强知识产权公共服务平台和专题数据库建设"⟩
theorem rule_719bc0378481_40 (e : Evidence) :
    review check_719bc0378481_40 e = .complete ↔ fulfilled check_719bc0378481_40 e :=
  complete_iff check_719bc0378481_40 e
example : tests check_719bc0378481_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第六十九条（节选）　市社会信用行政主管部门应当会同相关部门制定信用行业监管规定，
会同办理
-/
def check_515e0fb155dc_69 : Rule := ⟨.joint, "市社会信用行政主管部门", "会同相关部门", "制定信用行业监管规定"⟩
theorem rule_515e0fb155dc_69 (e : Evidence) :
    review check_515e0fb155dc_69 e = .complete ↔ fulfilled check_515e0fb155dc_69 e :=
  complete_iff check_515e0fb155dc_69 e
example : tests check_515e0fb155dc_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第八条（节选）　对社会治理工作成绩突出的组织和个人，政府及其有关部门应当依照相关规定予以表彰奖励。
依指定依据办理
-/
def check_5567adcc145b_8 : Rule := ⟨.basis, "对社会治理工作成绩突出的组织和个人，政府及其有关部门", "依照相关规定", "予以表彰奖励"⟩
theorem rule_5567adcc145b_8 (e : Evidence) :
    review check_5567adcc145b_8 e = .complete ↔ fulfilled check_5567adcc145b_8 e :=
  complete_iff check_5567adcc145b_8 e
example : tests check_5567adcc145b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第五十二条（节选）　政府有关部门应当及时办结并反馈网格服务管理事项，
及时办理
-/
def check_5567adcc145b_52 : Rule := ⟨.time, "政府有关部门", "及时", "办结并反馈网格服务管理事项"⟩
theorem rule_5567adcc145b_52 (e : Evidence) :
    review check_5567adcc145b_52 e = .complete ↔ fulfilled check_5567adcc145b_52 e :=
  complete_iff check_5567adcc145b_52 e
example : tests check_5567adcc145b_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第六十三条（节选）　监察委员会、人民法院、人民检察院依法行使职权时，对存在社会治理隐患的单位，应当及时提出监察建议、司法建议、检察建议，
及时办理
-/
def check_5567adcc145b_63 : Rule := ⟨.time, "监察委员会、人民法院、人民检察院依法行使职权时，对存在社会治理隐患的单位，", "及时", "提出监察建议、司法建议、检察建议"⟩
theorem rule_5567adcc145b_63 (e : Evidence) :
    review check_5567adcc145b_63 e = .complete ↔ fulfilled check_5567adcc145b_63 e :=
  complete_iff check_5567adcc145b_63 e
example : tests check_5567adcc145b_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第十条（节选）　政府财政投资建设的科普场馆，应当免费向公众开放；
免费办理
-/
def check_3287e27298cb_10 : Rule := ⟨.free, "政府财政投资建设的科普场馆，", "免费", "向公众开放"⟩
theorem rule_3287e27298cb_10 (e : Evidence) :
    review check_3287e27298cb_10 e = .complete ↔ fulfilled check_3287e27298cb_10 e :=
  complete_iff check_3287e27298cb_10 e
example : tests check_3287e27298cb_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第六十三条（节选）　司法行政主管部门应当会同有关部门建立公共法律服务平台，
会同办理
-/
def check_3287e27298cb_63 : Rule := ⟨.joint, "司法行政主管部门", "会同有关部门", "建立公共法律服务平台"⟩
theorem rule_3287e27298cb_63 (e : Evidence) :
    review check_3287e27298cb_63 e = .complete ↔ fulfilled check_3287e27298cb_63 e :=
  complete_iff check_3287e27298cb_63 e
example : tests check_3287e27298cb_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第三十八条（节选）　党史部门应当会同教育行政主管部门组织编写中小学红色文化读本。
会同办理
-/
def check_95c5d8b0a110_38 : Rule := ⟨.joint, "党史部门", "会同教育行政主管部门", "组织编写中小学红色文化读本"⟩
theorem rule_95c5d8b0a110_38 (e : Evidence) :
    review check_95c5d8b0a110_38 e = .complete ↔ fulfilled check_95c5d8b0a110_38 e :=
  complete_iff check_95c5d8b0a110_38 e
example : tests check_95c5d8b0a110_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第十四条（节选）　工程结束后应当及时清理、拆除临时性建（构）筑物和其他设施、物料临时堆场，
及时办理
-/
def check_f727755933b9_14 : Rule := ⟨.time, "工程结束后", "及时", "清理、拆除临时性建（构）筑物和其他设施、物料临时堆场"⟩
theorem rule_f727755933b9_14 (e : Evidence) :
    review check_f727755933b9_14 e = .complete ↔ fulfilled check_f727755933b9_14 e :=
  complete_iff check_f727755933b9_14 e
example : tests check_f727755933b9_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第五十六条（节选）　公安机关交通管理部门对交通技术监控设备记录的道路交通违法行为确认后，应当及时录入道路交通违法信息管理系统，
及时办理
-/
def check_e3b6f3942ad4_56 : Rule := ⟨.time, "公安机关交通管理部门对交通技术监控设备记录的道路交通违法行为确认后，", "及时", "录入道路交通违法信息管理系统"⟩
theorem rule_e3b6f3942ad4_56 (e : Evidence) :
    review check_e3b6f3942ad4_56 e = .complete ↔ fulfilled check_e3b6f3942ad4_56 e :=
  complete_iff check_e3b6f3942ad4_56 e
example : tests check_e3b6f3942ad4_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第十八条（节选）　对无法转交或者误收的邮件，应当及时通知邮政企业收回。
及时办理
-/
def check_263f170233a2_18 : Rule := ⟨.time, "对无法转交或者误收的邮件，", "及时", "通知邮政企业收回"⟩
theorem rule_263f170233a2_18 (e : Evidence) :
    review check_263f170233a2_18 e = .complete ↔ fulfilled check_263f170233a2_18 e :=
  complete_iff check_263f170233a2_18 e
example : tests check_263f170233a2_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第十一条（节选）　市交通运输行政主管部门应当及时设置长江桥梁隧道安全保护区的标桩、界桩，
及时办理
-/
def check_0bd80b8b2bd0_11 : Rule := ⟨.time, "市交通运输行政主管部门", "及时", "设置长江桥梁隧道安全保护区的标桩、界桩"⟩
theorem rule_0bd80b8b2bd0_11 (e : Evidence) :
    review check_0bd80b8b2bd0_11 e = .complete ↔ fulfilled check_0bd80b8b2bd0_11 e :=
  complete_iff check_0bd80b8b2bd0_11 e
example : tests check_0bd80b8b2bd0_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第二十八条（节选）　市交通运输行政主管部门和运营管理单位应当及时发布有关交通管制信息，
及时办理
-/
def check_0bd80b8b2bd0_28 : Rule := ⟨.time, "市交通运输行政主管部门和运营管理单位", "及时", "发布有关交通管制信息"⟩
theorem rule_0bd80b8b2bd0_28 (e : Evidence) :
    review check_0bd80b8b2bd0_28 e = .complete ↔ fulfilled check_0bd80b8b2bd0_28 e :=
  complete_iff check_0bd80b8b2bd0_28 e
example : tests check_0bd80b8b2bd0_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第四十条（节选）　运营管理单位应当定期组织对长江桥梁隧道所在水域水流、水深等水文情况进行测量、跟踪和评估；
周期办理
-/
def check_0bd80b8b2bd0_40 : Rule := ⟨.period, "运营管理单位", "定期", "组织对长江桥梁隧道所在水域水流、水深等水文情况进行测量、跟踪和评估"⟩
theorem rule_0bd80b8b2bd0_40 (e : Evidence) :
    review check_0bd80b8b2bd0_40 e = .complete ↔ fulfilled check_0bd80b8b2bd0_40 e :=
  complete_iff check_0bd80b8b2bd0_40 e
example : tests check_0bd80b8b2bd0_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第四十四条（节选）　遇有自然灾害或者其他突发事件，运营管理单位和其他有关单位应当按照应急预案的规定采取有效措施，
依指定依据办理
-/
def check_0bd80b8b2bd0_44 : Rule := ⟨.basis, "遇有自然灾害或者其他突发事件，运营管理单位和其他有关单位", "按照应急预案的规定", "采取有效措施"⟩
theorem rule_0bd80b8b2bd0_44 (e : Evidence) :
    review check_0bd80b8b2bd0_44 e = .complete ↔ fulfilled check_0bd80b8b2bd0_44 e :=
  complete_iff check_0bd80b8b2bd0_44 e
example : tests check_0bd80b8b2bd0_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第二十五条（节选）　水行政主管部门和水利工程管理机构应当定期对防洪堤进行安全检查，
周期办理
-/
def check_4a06e3ccb353_25 : Rule := ⟨.period, "水行政主管部门和水利工程管理机构", "定期", "对防洪堤进行安全检查"⟩
theorem rule_4a06e3ccb353_25 (e : Evidence) :
    review check_4a06e3ccb353_25 e = .complete ↔ fulfilled check_4a06e3ccb353_25 e :=
  complete_iff check_4a06e3ccb353_25 e
example : tests check_4a06e3ccb353_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第三十一条（节选）　市急救中心、急救网络医院应当按照有关规定实行收费公示和结算清单制度，
依指定依据办理
-/
def check_fffddb5d76b9_31 : Rule := ⟨.basis, "市急救中心、急救网络医院", "按照有关规定", "实行收费公示和结算清单制度"⟩
theorem rule_fffddb5d76b9_31 (e : Evidence) :
    review check_fffddb5d76b9_31 e = .complete ↔ fulfilled check_fffddb5d76b9_31 e :=
  complete_iff check_fffddb5d76b9_31 e
example : tests check_fffddb5d76b9_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第十九条（节选）　文化行政主管部门应当会同规划、国土资源等部门制定保护区专项规划，
会同办理
-/
def check_d17ffa001aa2_19 : Rule := ⟨.joint, "文化行政主管部门", "会同规划、国土资源等部门", "制定保护区专项规划"⟩
theorem rule_d17ffa001aa2_19 (e : Evidence) :
    review check_d17ffa001aa2_19 e = .complete ↔ fulfilled check_d17ffa001aa2_19 e :=
  complete_iff check_d17ffa001aa2_19 e
example : tests check_d17ffa001aa2_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
