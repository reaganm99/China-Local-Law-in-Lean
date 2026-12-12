import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第二十六条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_53f650789672_26 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_53f650789672_26 (e : Evidence) :
    review check_53f650789672_26 e = .complete ↔ fulfilled check_53f650789672_26 e :=
  complete_iff check_53f650789672_26 e
example : tests check_53f650789672_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第二十七条（节选）　专题调研结束后，专题调研组应当及时提出专题调研报告，
及时办理
-/
def check_53f650789672_27 : Rule := ⟨.time, "专题调研结束后，专题调研组", "及时", "提出专题调研报告"⟩
theorem rule_53f650789672_27 (e : Evidence) :
    review check_53f650789672_27 e = .complete ↔ fulfilled check_53f650789672_27 e :=
  complete_iff check_53f650789672_27 e
example : tests check_53f650789672_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第五十六条（节选）　市人民代表大会通过的决议、决定，发布的公告，应当及时在市人民代表大会常务委员会公报和市人大网上刊载。
及时办理
-/
def check_ebd26707a46a_56 : Rule := ⟨.time, "市人民代表大会通过的决议、决定，发布的公告，", "及时", "在市人民代表大会常务委员会公报和市人大网上刊载"⟩
theorem rule_ebd26707a46a_56 (e : Evidence) :
    review check_ebd26707a46a_56 e = .complete ↔ fulfilled check_ebd26707a46a_56 e :=
  complete_iff check_ebd26707a46a_56 e
example : tests check_ebd26707a46a_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第三十四条（节选）　文化和旅游主管部门应当会同相关部门指导旅游经营者提升服务质量，
会同办理
-/
def check_f15b0f499e32_34 : Rule := ⟨.joint, "文化和旅游主管部门", "会同相关部门", "指导旅游经营者提升服务质量"⟩
theorem rule_f15b0f499e32_34 (e : Evidence) :
    review check_f15b0f499e32_34 e = .complete ↔ fulfilled check_f15b0f499e32_34 e :=
  complete_iff check_f15b0f499e32_34 e
example : tests check_f15b0f499e32_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第四十四条（节选）　旅游景区（点）应当按照有关规定对现役军人、老年人、残疾人、学生等特定对象减免门票价格。
依指定依据办理
-/
def check_f15b0f499e32_44 : Rule := ⟨.basis, "旅游景区（点）", "按照有关规定", "对现役军人、老年人、残疾人、学生等特定对象减免门票价格"⟩
theorem rule_f15b0f499e32_44 (e : Evidence) :
    review check_f15b0f499e32_44 e = .complete ↔ fulfilled check_f15b0f499e32_44 e :=
  complete_iff check_f15b0f499e32_44 e
example : tests check_f15b0f499e32_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第二十七条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗卫生机构进行治疗并垫付医疗费用。
立即办理
-/
def check_d62ee5de5ed7_27 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗卫生机构进行治疗并垫付医疗费用"⟩
theorem rule_d62ee5de5ed7_27 (e : Evidence) :
    review check_d62ee5de5ed7_27 e = .complete ↔ fulfilled check_d62ee5de5ed7_27 e :=
  complete_iff check_d62ee5de5ed7_27 e
example : tests check_d62ee5de5ed7_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第七条（节选）　自然资源行政主管部门或者其他有关部门对举报或者控告，应当及时受理并组织核查、处理。
及时办理
-/
def check_e7117aa80d4e_7 : Rule := ⟨.time, "自然资源行政主管部门或者其他有关部门对举报或者控告，", "及时", "受理并组织核查、处理"⟩
theorem rule_e7117aa80d4e_7 (e : Evidence) :
    review check_e7117aa80d4e_7 e = .complete ↔ fulfilled check_e7117aa80d4e_7 e :=
  complete_iff check_e7117aa80d4e_7 e
example : tests check_e7117aa80d4e_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第十四条（节选）　市、县（区）人民政府城市管理主管部门应当定期检查维护城市排水设施，
周期办理
-/
def check_4cba56d63f79_14 : Rule := ⟨.period, "市、县（区）人民政府城市管理主管部门", "定期", "检查维护城市排水设施"⟩
theorem rule_4cba56d63f79_14 (e : Evidence) :
    review check_4cba56d63f79_14 e = .complete ↔ fulfilled check_4cba56d63f79_14 e :=
  complete_iff check_4cba56d63f79_14 e
example : tests check_4cba56d63f79_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第四十五条（节选）　公共厕所的维护管理责任人应当及时清掏粪便，
及时办理
-/
def check_bd5b83cfad63_45 : Rule := ⟨.time, "公共厕所的维护管理责任人", "及时", "清掏粪便"⟩
theorem rule_bd5b83cfad63_45 (e : Evidence) :
    review check_bd5b83cfad63_45 e = .complete ↔ fulfilled check_bd5b83cfad63_45 e :=
  complete_iff check_bd5b83cfad63_45 e
example : tests check_bd5b83cfad63_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第五十条（节选）　公共厕所的维护管理责任人，应当按照有关规定对公共厕所进行维护和管理。
依指定依据办理
-/
def check_bd5b83cfad63_50 : Rule := ⟨.basis, "公共厕所的维护管理责任人，", "按照有关规定", "对公共厕所进行维护和管理"⟩
theorem rule_bd5b83cfad63_50 (e : Evidence) :
    review check_bd5b83cfad63_50 e = .complete ↔ fulfilled check_bd5b83cfad63_50 e :=
  complete_iff check_bd5b83cfad63_50 e
example : tests check_bd5b83cfad63_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第二十五条（节选）　市、县（区）建筑垃圾主管部门应当会同有关部门建立建筑垃圾处理监督管理信息平台，
会同办理
-/
def check_d62f32ccbf35_25 : Rule := ⟨.joint, "市、县（区）建筑垃圾主管部门", "会同有关部门", "建立建筑垃圾处理监督管理信息平台"⟩
theorem rule_d62f32ccbf35_25 (e : Evidence) :
    review check_d62f32ccbf35_25 e = .complete ↔ fulfilled check_d62f32ccbf35_25 e :=
  complete_iff check_d62f32ccbf35_25 e
example : tests check_d62f32ccbf35_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第二十七条（节选）　市、县（区）建筑垃圾主管部门应当会同公安、交通运输、自然资源、住房和城乡建设、生态环境等部门建立执法联动机制，
会同办理
-/
def check_d62f32ccbf35_27 : Rule := ⟨.joint, "市、县（区）建筑垃圾主管部门", "会同公安、交通运输、自然资源、住房和城乡建设、生态环境等部门", "建立执法联动机制"⟩
theorem rule_d62f32ccbf35_27 (e : Evidence) :
    review check_d62f32ccbf35_27 e = .complete ↔ fulfilled check_d62f32ccbf35_27 e :=
  complete_iff check_d62f32ccbf35_27 e
example : tests check_d62f32ccbf35_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第十三条（节选）　县（区）人民政府住房和城乡建设行政主管部门应当无偿提供2幅以上具有民族特色和地域风格的住宅选型图，
无偿办理
-/
def check_b75d8a82e50c_13 : Rule := ⟨.free, "县（区）人民政府住房和城乡建设行政主管部门", "无偿", "提供2幅以上具有民族特色和地域风格的住宅选型图"⟩
theorem rule_b75d8a82e50c_13 (e : Evidence) :
    review check_b75d8a82e50c_13 e = .complete ↔ fulfilled check_b75d8a82e50c_13 e :=
  complete_iff check_b75d8a82e50c_13 e
example : tests check_b75d8a82e50c_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第十七条（节选）　在生活饮用水和畜禽饮用水保护区范围，应当按照国家有关规定采取有效措施，
依指定依据办理
-/
def check_d3f1b09438f5_17 : Rule := ⟨.basis, "在生活饮用水和畜禽饮用水保护区范围，", "按照国家有关规定", "采取有效措施"⟩
theorem rule_d3f1b09438f5_17 (e : Evidence) :
    review check_d3f1b09438f5_17 e = .complete ↔ fulfilled check_d3f1b09438f5_17 e :=
  complete_iff check_d3f1b09438f5_17 e
example : tests check_d3f1b09438f5_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第十九条（节选）　市、县（区）住房和城乡建设主管部门应当会同有关部门对建设项目中海绵城市设施的原材料、施工工艺、施工质量等进行监督检查，
会同办理
-/
def check_f4b7430b8971_19 : Rule := ⟨.joint, "市、县（区）住房和城乡建设主管部门", "会同有关部门", "对建设项目中海绵城市设施的原材料、施工工艺、施工质量等进行监督检查"⟩
theorem rule_f4b7430b8971_19 (e : Evidence) :
    review check_f4b7430b8971_19 e = .complete ↔ fulfilled check_f4b7430b8971_19 e :=
  complete_iff check_f4b7430b8971_19 e
example : tests check_f4b7430b8971_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第二十八条（节选）　建设单位和运行维护责任人应当及时将海绵城市建设项目的设计、建设、运行、管理等纳入海绵城市信息化平台。
及时办理
-/
def check_f4b7430b8971_28 : Rule := ⟨.time, "建设单位和运行维护责任人", "及时", "将海绵城市建设项目的设计、建设、运行、管理等纳入海绵城市信息化平台"⟩
theorem rule_f4b7430b8971_28 (e : Evidence) :
    review check_f4b7430b8971_28 e = .complete ↔ fulfilled check_f4b7430b8971_28 e :=
  complete_iff check_f4b7430b8971_28 e
example : tests check_f4b7430b8971_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第五十四条（节选）　街道办事处、乡镇人民政府应当及时指导和协助业主委员会召开业主大会，
及时办理
-/
def check_6ce3c5d2fad8_54 : Rule := ⟨.time, "街道办事处、乡镇人民政府", "及时", "指导和协助业主委员会召开业主大会"⟩
theorem rule_6ce3c5d2fad8_54 (e : Evidence) :
    review check_6ce3c5d2fad8_54 e = .complete ↔ fulfilled check_6ce3c5d2fad8_54 e :=
  complete_iff check_6ce3c5d2fad8_54 e
example : tests check_6ce3c5d2fad8_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
