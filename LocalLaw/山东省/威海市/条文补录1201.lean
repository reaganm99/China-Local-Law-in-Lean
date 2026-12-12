import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第六十七条（节选）　地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在《威海市人民代表大会常务委员会公报》、威海人大网站和《威海日报》上刊载。
及时办理
-/
def check_8dabf71afec6_67 : Rule := ⟨.time, "地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在《威海市人民代表大会常务委员会公报》、威海人大网站和《威海日报》上刊载"⟩
theorem rule_8dabf71afec6_67 (e : Evidence) :
    review check_8dabf71afec6_67 e = .complete ↔ fulfilled check_8dabf71afec6_67 e :=
  complete_iff check_8dabf71afec6_67 e
example : tests check_8dabf71afec6_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第二十三条（节选）　划定的城市绿线、蓝线、紫线是对应区域的城市风貌保护范围，城乡规划主管部门应当会同相关部门编制详细规划，
会同办理
-/
def check_aa6d0d64f364_23 : Rule := ⟨.joint, "划定的城市绿线、蓝线、紫线是对应区域的城市风貌保护范围，城乡规划主管部门", "会同相关部门", "编制详细规划"⟩
theorem rule_aa6d0d64f364_23 (e : Evidence) :
    review check_aa6d0d64f364_23 e = .complete ↔ fulfilled check_aa6d0d64f364_23 e :=
  complete_iff check_aa6d0d64f364_23 e
example : tests check_aa6d0d64f364_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第四十三条（节选）　养老机构应当定期向老年人或者其代理人（监护人）通报机构服务和运营管理的有关情况，
周期办理
-/
def check_f9d788f9021c_43 : Rule := ⟨.period, "养老机构", "定期", "向老年人或者其代理人（监护人）通报机构服务和运营管理的有关情况"⟩
theorem rule_f9d788f9021c_43 (e : Evidence) :
    review check_f9d788f9021c_43 e = .complete ↔ fulfilled check_f9d788f9021c_43 e :=
  complete_iff check_f9d788f9021c_43 e
example : tests check_f9d788f9021c_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第五十六条（节选）　市、区（县级市）民政部门对接到的投诉、举报，应当及时核实处理，
及时办理
-/
def check_f9d788f9021c_56 : Rule := ⟨.time, "市、区（县级市）民政部门对接到的投诉、举报，", "及时", "核实处理"⟩
theorem rule_f9d788f9021c_56 (e : Evidence) :
    review check_f9d788f9021c_56 e = .complete ↔ fulfilled check_f9d788f9021c_56 e :=
  complete_iff check_f9d788f9021c_56 e
example : tests check_f9d788f9021c_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第七条（节选）　市、区（县级市）人民政府对在山体保护工作中做出突出贡献的单位和个人，应当按照国家有关规定给予表彰、奖励。
依指定依据办理
-/
def check_59c3e7be575d_7 : Rule := ⟨.basis, "市、区（县级市）人民政府对在山体保护工作中做出突出贡献的单位和个人，", "按照国家有关规定", "给予表彰、奖励"⟩
theorem rule_59c3e7be575d_7 (e : Evidence) :
    review check_59c3e7be575d_7 e = .complete ↔ fulfilled check_59c3e7be575d_7 e :=
  complete_iff check_59c3e7be575d_7 e
example : tests check_59c3e7be575d_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第二十四条（节选）　破损山体应当及时修复治理，
及时办理
-/
def check_59c3e7be575d_24 : Rule := ⟨.time, "破损山体", "及时", "修复治理"⟩
theorem rule_59c3e7be575d_24 (e : Evidence) :
    review check_59c3e7be575d_24 e = .complete ↔ fulfilled check_59c3e7be575d_24 e :=
  complete_iff check_59c3e7be575d_24 e
example : tests check_59c3e7be575d_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第十五条（节选）　市人民政府农业农村主管部门应当会同文登区人民政府编制文登西洋参产业发展规划，
会同办理
-/
def check_f1b72052fde5_15 : Rule := ⟨.joint, "市人民政府农业农村主管部门", "会同文登区人民政府", "编制文登西洋参产业发展规划"⟩
theorem rule_f1b72052fde5_15 (e : Evidence) :
    review check_f1b72052fde5_15 e = .complete ↔ fulfilled check_f1b72052fde5_15 e :=
  complete_iff check_f1b72052fde5_15 e
example : tests check_f1b72052fde5_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第十七条（节选）　森林防火区内的石油天然气管道、风力发电设备、基站、电力和电信线路等的经营或者建设单位，应当每年在森林防火期组织人员，
逐年办理
-/
def check_58940e2b3e6b_17 : Rule := ⟨.period, "森林防火区内的石油天然气管道、风力发电设备、基站、电力和电信线路等的经营或者建设单位，", "每年", "在森林防火期组织人员"⟩
theorem rule_58940e2b3e6b_17 (e : Evidence) :
    review check_58940e2b3e6b_17 e = .complete ↔ fulfilled check_58940e2b3e6b_17 e :=
  complete_iff check_58940e2b3e6b_17 e
example : tests check_58940e2b3e6b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第二十五条（节选）　森林火灾发生后，森林、林木、林地的经营单位和个人应当及时采取更新造林措施，
及时办理
-/
def check_58940e2b3e6b_25 : Rule := ⟨.time, "森林火灾发生后，森林、林木、林地的经营单位和个人", "及时", "采取更新造林措施"⟩
theorem rule_58940e2b3e6b_25 (e : Evidence) :
    review check_58940e2b3e6b_25 e = .complete ↔ fulfilled check_58940e2b3e6b_25 e :=
  complete_iff check_58940e2b3e6b_25 e
example : tests check_58940e2b3e6b_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第十三条（节选）　遇有恶劣天气或者紧急情况，船舶、人员应当按照国家、省有关规定采取必要的应急安全防范措施。
依指定依据办理
-/
def check_8fc48d1f0467_13 : Rule := ⟨.basis, "遇有恶劣天气或者紧急情况，船舶、人员", "按照国家、省有关规定", "采取必要的应急安全防范措施"⟩
theorem rule_8fc48d1f0467_13 (e : Evidence) :
    review check_8fc48d1f0467_13 e = .complete ↔ fulfilled check_8fc48d1f0467_13 e :=
  complete_iff check_8fc48d1f0467_13 e
example : tests check_8fc48d1f0467_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第四十三条（节选）　遇险船舶、海上设施、航空器，参与搜寻救助行动的单位或者搜救力量，应当及时将现场搜寻救助进展信息报告海上搜救中心。
及时办理
-/
def check_8fc48d1f0467_43 : Rule := ⟨.time, "遇险船舶、海上设施、航空器，参与搜寻救助行动的单位或者搜救力量，", "及时", "将现场搜寻救助进展信息报告海上搜救中心"⟩
theorem rule_8fc48d1f0467_43 (e : Evidence) :
    review check_8fc48d1f0467_43 e = .complete ↔ fulfilled check_8fc48d1f0467_43 e :=
  complete_iff check_8fc48d1f0467_43 e
example : tests check_8fc48d1f0467_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第四十五条（节选）　市、区（县级市）人民政府及其相关部门应当依照国家、省有关规定做好海难救助的善后处理事宜。
依指定依据办理
-/
def check_8fc48d1f0467_45 : Rule := ⟨.basis, "市、区（县级市）人民政府及其相关部门", "依照国家、省有关规定", "做好海难救助的善后处理事宜"⟩
theorem rule_8fc48d1f0467_45 (e : Evidence) :
    review check_8fc48d1f0467_45 e = .complete ↔ fulfilled check_8fc48d1f0467_45 e :=
  complete_iff check_8fc48d1f0467_45 e
example : tests check_8fc48d1f0467_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第二十六条（节选）　从事温泉洗浴、游泳的温泉资源开采单位应当定期对取用的温泉水进行水质卫生检测，
周期办理
-/
def check_5aebaae81f5b_26 : Rule := ⟨.period, "从事温泉洗浴、游泳的温泉资源开采单位", "定期", "对取用的温泉水进行水质卫生检测"⟩
theorem rule_5aebaae81f5b_26 (e : Evidence) :
    review check_5aebaae81f5b_26 e = .complete ↔ fulfilled check_5aebaae81f5b_26 e :=
  complete_iff check_5aebaae81f5b_26 e
example : tests check_5aebaae81f5b_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第六十六条（节选）　政府投资兴建的海水浴场应当免费向公众提供服务。
免费办理
-/
def check_a351da003a05_66 : Rule := ⟨.free, "政府投资兴建的海水浴场", "免费", "向公众提供服务"⟩
theorem rule_a351da003a05_66 (e : Evidence) :
    review check_a351da003a05_66 e = .complete ↔ fulfilled check_a351da003a05_66 e :=
  complete_iff check_a351da003a05_66 e
example : tests check_a351da003a05_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第八十二条（节选）　公安机关交通管理部门或者城市建设管理主管部门应当定期通过公共媒体公示被拖移车辆信息，
周期办理
-/
def check_a351da003a05_82 : Rule := ⟨.period, "公安机关交通管理部门或者城市建设管理主管部门", "定期", "通过公共媒体公示被拖移车辆信息"⟩
theorem rule_a351da003a05_82 (e : Evidence) :
    review check_a351da003a05_82 e = .complete ↔ fulfilled check_a351da003a05_82 e :=
  complete_iff check_a351da003a05_82 e
example : tests check_a351da003a05_82 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第十六条（节选）　市、区（县级市）水行政主管部门应当根据国家和省有关规定建立水平衡测试制度，
依指定依据办理
-/
def check_96c2df1d4fe3_16 : Rule := ⟨.basis, "市、区（县级市）水行政主管部门", "根据国家和省有关规定", "建立水平衡测试制度"⟩
theorem rule_96c2df1d4fe3_16 (e : Evidence) :
    review check_96c2df1d4fe3_16 e = .complete ↔ fulfilled check_96c2df1d4fe3_16 e :=
  complete_iff check_96c2df1d4fe3_16 e
example : tests check_96c2df1d4fe3_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
