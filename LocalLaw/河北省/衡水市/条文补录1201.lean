import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第二十条（节选）　因犬吠等影响他人正常生活的，养犬人应当及时采取有效措施予以制止。
及时办理
-/
def check_12861f829f4b_20 : Rule := ⟨.time, "因犬吠等影响他人正常生活的，养犬人", "及时", "采取有效措施予以制止"⟩
theorem rule_12861f829f4b_20 (e : Evidence) :
    review check_12861f829f4b_20 e = .complete ↔ fulfilled check_12861f829f4b_20 e :=
  complete_iff check_12861f829f4b_20 e
example : tests check_12861f829f4b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第二十四条（节选）　对疑似感染狂犬病的犬只，养犬人应当立即采取隔离控制措施，
立即办理
-/
def check_12861f829f4b_24 : Rule := ⟨.time, "对疑似感染狂犬病的犬只，养犬人", "立即", "采取隔离控制措施"⟩
theorem rule_12861f829f4b_24 (e : Evidence) :
    review check_12861f829f4b_24 e = .complete ↔ fulfilled check_12861f829f4b_24 e :=
  complete_iff check_12861f829f4b_24 e
example : tests check_12861f829f4b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第二十五条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治并先行垫付医疗费用；
立即办理
-/
def check_12861f829f4b_25 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治并先行垫付医疗费用"⟩
theorem rule_12861f829f4b_25 (e : Evidence) :
    review check_12861f829f4b_25 e = .complete ↔ fulfilled check_12861f829f4b_25 e :=
  complete_iff check_12861f829f4b_25 e
example : tests check_12861f829f4b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第七条（节选）　对在节约、保护和管理地下水工作中做出突出贡献的单位和个人，市、县级人民政府应当按照有关规定给予表彰或者奖励。
依指定依据办理
-/
def check_c03a27a1bde6_7 : Rule := ⟨.basis, "对在节约、保护和管理地下水工作中做出突出贡献的单位和个人，市、县级人民政府", "按照有关规定", "给予表彰或者奖励"⟩
theorem rule_c03a27a1bde6_7 (e : Evidence) :
    review check_c03a27a1bde6_7 e = .complete ↔ fulfilled check_c03a27a1bde6_7 e :=
  complete_iff check_c03a27a1bde6_7 e
example : tests check_c03a27a1bde6_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第二十九条（节选）　市、县级人民政府水行政主管部门应当定期组织开展本行政区域内地下水取水工程核查，
周期办理
-/
def check_c03a27a1bde6_29 : Rule := ⟨.period, "市、县级人民政府水行政主管部门", "定期", "组织开展本行政区域内地下水取水工程核查"⟩
theorem rule_c03a27a1bde6_29 (e : Evidence) :
    review check_c03a27a1bde6_29 e = .complete ↔ fulfilled check_c03a27a1bde6_29 e :=
  complete_iff check_c03a27a1bde6_29 e
example : tests check_c03a27a1bde6_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第三十六条（节选）　市、县级人民政府水行政主管部门应当会同自然资源、生态环境等主管部门完善地下水监测工作体系，
会同办理
-/
def check_c03a27a1bde6_36 : Rule := ⟨.joint, "市、县级人民政府水行政主管部门", "会同自然资源、生态环境等主管部门", "完善地下水监测工作体系"⟩
theorem rule_c03a27a1bde6_36 (e : Evidence) :
    review check_c03a27a1bde6_36 e = .complete ↔ fulfilled check_c03a27a1bde6_36 e :=
  complete_iff check_c03a27a1bde6_36 e
example : tests check_c03a27a1bde6_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第十三条（节选）　城市供水水源发生突发性污染时，生态环境行政主管部门应当立即开展应急监测，
立即办理
-/
def check_08883c70dd4b_13 : Rule := ⟨.time, "城市供水水源发生突发性污染时，生态环境行政主管部门", "立即", "开展应急监测"⟩
theorem rule_08883c70dd4b_13 (e : Evidence) :
    review check_08883c70dd4b_13 e = .complete ↔ fulfilled check_08883c70dd4b_13 e :=
  complete_iff check_08883c70dd4b_13 e
example : tests check_08883c70dd4b_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第十二条（节选）　劝阻、制止无效的，责任人应当及时向市容和环境卫生行政主管部门举报，
及时办理
-/
def check_9967c2792ecc_12 : Rule := ⟨.time, "劝阻、制止无效的，责任人", "及时", "向市容和环境卫生行政主管部门举报"⟩
theorem rule_9967c2792ecc_12 (e : Evidence) :
    review check_9967c2792ecc_12 e = .complete ↔ fulfilled check_9967c2792ecc_12 e :=
  complete_iff check_9967c2792ecc_12 e
example : tests check_9967c2792ecc_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当依照国家、省和市有关规定对见义勇为人员予以表彰、奖励和保障。
依指定依据办理
-/
def check_a072fd6734b9_22 : Rule := ⟨.basis, "市、县（市、区）人民政府", "依照国家、省和市有关规定", "对见义勇为人员予以表彰、奖励和保障"⟩
theorem rule_a072fd6734b9_22 (e : Evidence) :
    review check_a072fd6734b9_22 e = .complete ↔ fulfilled check_a072fd6734b9_22 e :=
  complete_iff check_a072fd6734b9_22 e
example : tests check_a072fd6734b9_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第四十六条（节选）　原物业服务人退出物业管理区域，业主或者业主大会尚未选聘新物业服务人的，街道办事处（乡镇人民政府）应当会同县（市、区）住房和城乡建设、城市管理、供水、市场监督管理、消防、公安、卫生等部门组织提供应急物业服务。
会同办理
-/
def check_56d1cfab6dd6_46 : Rule := ⟨.joint, "原物业服务人退出物业管理区域，业主或者业主大会尚未选聘新物业服务人的，街道办事处（乡镇人民政府）", "会同县（市、区）住房和城乡建设、城市管理、供水、市场监督管理、消防、公安、卫生等部门", "组织提供应急物业服务"⟩
theorem rule_56d1cfab6dd6_46 (e : Evidence) :
    review check_56d1cfab6dd6_46 e = .complete ↔ fulfilled check_56d1cfab6dd6_46 e :=
  complete_iff check_56d1cfab6dd6_46 e
example : tests check_56d1cfab6dd6_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第五十三条（节选）　电梯达到规定报废条件的，物业服务人应当及时向业主公示，
及时办理
-/
def check_56d1cfab6dd6_53 : Rule := ⟨.time, "电梯达到规定报废条件的，物业服务人", "及时", "向业主公示"⟩
theorem rule_56d1cfab6dd6_53 (e : Evidence) :
    review check_56d1cfab6dd6_53 e = .complete ↔ fulfilled check_56d1cfab6dd6_53 e :=
  complete_iff check_56d1cfab6dd6_53 e
example : tests check_56d1cfab6dd6_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当定期向本级人民代表大会及其常务委员会报告生态环境教育工作情况，
周期办理
-/
def check_64c2593cbcf4_27 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "向本级人民代表大会及其常务委员会报告生态环境教育工作情况"⟩
theorem rule_64c2593cbcf4_27 (e : Evidence) :
    review check_64c2593cbcf4_27 e = .complete ↔ fulfilled check_64c2593cbcf4_27 e :=
  complete_iff check_64c2593cbcf4_27 e
example : tests check_64c2593cbcf4_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
