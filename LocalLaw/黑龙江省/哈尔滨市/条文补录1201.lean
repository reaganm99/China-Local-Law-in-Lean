import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第六条（节选）　对新发现的东北抗联革命文物，应当及时列入名录。
及时办理
-/
def check_99afa30fb275_6 : Rule := ⟨.time, "对新发现的东北抗联革命文物，", "及时", "列入名录"⟩
theorem rule_99afa30fb275_6 (e : Evidence) :
    review check_99afa30fb275_6 e = .complete ↔ fulfilled check_99afa30fb275_6 e :=
  complete_iff check_99afa30fb275_6 e
example : tests check_99afa30fb275_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第二十八条（节选）　作业单位在实施人工影响天气作业中，接到市气象主管机构停止使用空域的指令或者发射装置出现故障时，应当立即停止作业。
立即办理
-/
def check_b2d3751c88c0_28 : Rule := ⟨.time, "作业单位在实施人工影响天气作业中，接到市气象主管机构停止使用空域的指令或者发射装置出现故障时，", "立即", "停止作业"⟩
theorem rule_b2d3751c88c0_28 (e : Evidence) :
    review check_b2d3751c88c0_28 e = .complete ↔ fulfilled check_b2d3751c88c0_28 e :=
  complete_iff check_b2d3751c88c0_28 e
example : tests check_b2d3751c88c0_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第三十条（节选）　人工影响天气作业后，区、县（市）人工影响天气主管机构应当及时进行安全检查和效果调查，
及时办理
-/
def check_b2d3751c88c0_30 : Rule := ⟨.time, "人工影响天气作业后，区、县（市）人工影响天气主管机构", "及时", "进行安全检查和效果调查"⟩
theorem rule_b2d3751c88c0_30 (e : Evidence) :
    review check_b2d3751c88c0_30 e = .complete ↔ fulfilled check_b2d3751c88c0_30 e :=
  complete_iff check_b2d3751c88c0_30 e
example : tests check_b2d3751c88c0_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第三十一条（节选）　实施人工影响天气作业发生安全事故，应当及时向区、县（市）有关部门和市气象主管机构报告，
及时办理
-/
def check_b2d3751c88c0_31 : Rule := ⟨.time, "实施人工影响天气作业发生安全事故，", "及时", "向区、县（市）有关部门和市气象主管机构报告"⟩
theorem rule_b2d3751c88c0_31 (e : Evidence) :
    review check_b2d3751c88c0_31 e = .complete ↔ fulfilled check_b2d3751c88c0_31 e :=
  complete_iff check_b2d3751c88c0_31 e
example : tests check_b2d3751c88c0_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第二十六条（节选）　经营中发生安全事故的，经营者应当及时采取有效措施，
及时办理
-/
def check_9caed8fef630_26 : Rule := ⟨.time, "经营中发生安全事故的，经营者", "及时", "采取有效措施"⟩
theorem rule_9caed8fef630_26 (e : Evidence) :
    review check_9caed8fef630_26 e = .complete ↔ fulfilled check_9caed8fef630_26 e :=
  complete_iff check_9caed8fef630_26 e
example : tests check_9caed8fef630_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第三十条（节选）　养犬登记证书、犬牌或者犬只电子身份标识遗失、损毁的，养犬人应当及时到公安机关补办或者补植。
及时办理
-/
def check_fe3a14d16910_30 : Rule := ⟨.time, "养犬登记证书、犬牌或者犬只电子身份标识遗失、损毁的，养犬人", "及时", "到公安机关补办或者补植"⟩
theorem rule_fe3a14d16910_30 (e : Evidence) :
    review check_fe3a14d16910_30 e = .complete ↔ fulfilled check_fe3a14d16910_30 e :=
  complete_iff check_fe3a14d16910_30 e
example : tests check_fe3a14d16910_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第六条（节选）　市、区县（市）人民政府及其有关部门应当及时加强冰雪运动及冰雪运动产业政策的宣传、推广和国际传播。
及时办理
-/
def check_f34730251f66_6 : Rule := ⟨.time, "市、区县（市）人民政府及其有关部门", "及时", "加强冰雪运动及冰雪运动产业政策的宣传、推广和国际传播"⟩
theorem rule_f34730251f66_6 (e : Evidence) :
    review check_f34730251f66_6 e = .complete ↔ fulfilled check_f34730251f66_6 e :=
  complete_iff check_f34730251f66_6 e
example : tests check_f34730251f66_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第三十二条（节选）　发现问题应当及时纠正、处理。
及时办理
-/
def check_826390397154_32 : Rule := ⟨.time, "发现问题", "及时", "纠正、处理"⟩
theorem rule_826390397154_32 (e : Evidence) :
    review check_826390397154_32 e = .complete ↔ fulfilled check_826390397154_32 e :=
  complete_iff check_826390397154_32 e
example : tests check_826390397154_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第二十条（节选）　园林绿地管护责任单位应当及时清除枯枝死树，
及时办理
-/
def check_3dc8d3147aba_20 : Rule := ⟨.time, "园林绿地管护责任单位", "及时", "清除枯枝死树"⟩
theorem rule_3dc8d3147aba_20 (e : Evidence) :
    review check_3dc8d3147aba_20 e = .complete ↔ fulfilled check_3dc8d3147aba_20 e :=
  complete_iff check_3dc8d3147aba_20 e
example : tests check_3dc8d3147aba_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第三十七条（节选）　生态环境部门应当定期对餐厨废弃物处置进行监督检查。
周期办理
-/
def check_3dc8d3147aba_37 : Rule := ⟨.period, "生态环境部门", "定期", "对餐厨废弃物处置进行监督检查"⟩
theorem rule_3dc8d3147aba_37 (e : Evidence) :
    review check_3dc8d3147aba_37 e = .complete ↔ fulfilled check_3dc8d3147aba_37 e :=
  complete_iff check_3dc8d3147aba_37 e
example : tests check_3dc8d3147aba_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第四十四条（节选）　宠物在公共场所排泄的，饲养人应当及时清除排泄物。
及时办理
-/
def check_3dc8d3147aba_44 : Rule := ⟨.time, "宠物在公共场所排泄的，饲养人", "及时", "清除排泄物"⟩
theorem rule_3dc8d3147aba_44 (e : Evidence) :
    review check_3dc8d3147aba_44 e = .complete ↔ fulfilled check_3dc8d3147aba_44 e :=
  complete_iff check_3dc8d3147aba_44 e
example : tests check_3dc8d3147aba_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第六十四条（节选）　开发建设小区和规划建设新村，建设单位应当按照有关规定设置配套的环境卫生设施。
依指定依据办理
-/
def check_3dc8d3147aba_64 : Rule := ⟨.basis, "开发建设小区和规划建设新村，建设单位", "按照有关规定", "设置配套的环境卫生设施"⟩
theorem rule_3dc8d3147aba_64 (e : Evidence) :
    review check_3dc8d3147aba_64 e = .complete ↔ fulfilled check_3dc8d3147aba_64 e :=
  complete_iff check_3dc8d3147aba_64 e
example : tests check_3dc8d3147aba_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第七十四条（节选）　城管执法部门对投诉、举报、报告以及检查中发现违反容貌和环境卫生管理规定的行为，应当及时立案查处。
及时办理
-/
def check_3dc8d3147aba_74 : Rule := ⟨.time, "城管执法部门对投诉、举报、报告以及检查中发现违反容貌和环境卫生管理规定的行为，", "及时", "立案查处"⟩
theorem rule_3dc8d3147aba_74 (e : Evidence) :
    review check_3dc8d3147aba_74 e = .complete ↔ fulfilled check_3dc8d3147aba_74 e :=
  complete_iff check_3dc8d3147aba_74 e
example : tests check_3dc8d3147aba_74 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第五十五条（节选）　市、县（市）和乡、镇人民政府应当每年向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况；
逐年办理
-/
def check_74a9f6ad62ef_55 : Rule := ⟨.period, "市、县（市）和乡、镇人民政府", "每年", "向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况"⟩
theorem rule_74a9f6ad62ef_55 (e : Evidence) :
    review check_74a9f6ad62ef_55 e = .complete ↔ fulfilled check_74a9f6ad62ef_55 e :=
  complete_iff check_74a9f6ad62ef_55 e
example : tests check_74a9f6ad62ef_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第四十条（节选）　用户发现计量器具损坏的，应当及时通知供水单位，
及时办理
-/
def check_5631913bfe46_40 : Rule := ⟨.time, "用户发现计量器具损坏的，", "及时", "通知供水单位"⟩
theorem rule_5631913bfe46_40 (e : Evidence) :
    review check_5631913bfe46_40 e = .complete ↔ fulfilled check_5631913bfe46_40 e :=
  complete_iff check_5631913bfe46_40 e
example : tests check_5631913bfe46_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第二十六条（节选）　建设经过居民居住区的高架路、轻轨道路、快速路，建设单位应当按照国家规定设置声屏障或者采取其他有效防治环境噪声污染的措施。
依指定依据办理
-/
def check_bc0254bd9d34_26 : Rule := ⟨.basis, "建设经过居民居住区的高架路、轻轨道路、快速路，建设单位", "按照国家规定", "设置声屏障或者采取其他有效防治环境噪声污染的措施"⟩
theorem rule_bc0254bd9d34_26 (e : Evidence) :
    review check_bc0254bd9d34_26 e = .complete ↔ fulfilled check_bc0254bd9d34_26 e :=
  complete_iff check_bc0254bd9d34_26 e
example : tests check_bc0254bd9d34_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第五十四条（节选）　城市绿化主管部门发现违反城市绿化管理的行为时，应当及时告知城市管理行政执法部门，
及时办理
-/
def check_89070957948b_54 : Rule := ⟨.time, "城市绿化主管部门发现违反城市绿化管理的行为时，", "及时", "告知城市管理行政执法部门"⟩
theorem rule_89070957948b_54 (e : Evidence) :
    review check_89070957948b_54 e = .complete ↔ fulfilled check_89070957948b_54 e :=
  complete_iff check_89070957948b_54 e
example : tests check_89070957948b_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第十四条（节选）　城市轨道交通施工单位应当按照相关规定采取降噪、减振、防尘等措施，
依指定依据办理
-/
def check_8bb90a4ad258_14 : Rule := ⟨.basis, "城市轨道交通施工单位", "按照相关规定", "采取降噪、减振、防尘等措施"⟩
theorem rule_8bb90a4ad258_14 (e : Evidence) :
    review check_8bb90a4ad258_14 e = .complete ↔ fulfilled check_8bb90a4ad258_14 e :=
  complete_iff check_8bb90a4ad258_14 e
example : tests check_8bb90a4ad258_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第二十八条（节选）　城市轨道交通运行过程中发生故障影响运营的，城市轨道交通经营单位应当及时排除故障，
及时办理
-/
def check_8bb90a4ad258_28 : Rule := ⟨.time, "城市轨道交通运行过程中发生故障影响运营的，城市轨道交通经营单位", "及时", "排除故障"⟩
theorem rule_8bb90a4ad258_28 (e : Evidence) :
    review check_8bb90a4ad258_28 e = .complete ↔ fulfilled check_8bb90a4ad258_28 e :=
  complete_iff check_8bb90a4ad258_28 e
example : tests check_8bb90a4ad258_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第四十七条（节选）　有关部门接到报告后应当及时到达现场，
及时办理
-/
def check_8bb90a4ad258_47 : Rule := ⟨.time, "有关部门接到报告后", "及时", "到达现场"⟩
theorem rule_8bb90a4ad258_47 (e : Evidence) :
    review check_8bb90a4ad258_47 e = .complete ↔ fulfilled check_8bb90a4ad258_47 e :=
  complete_iff check_8bb90a4ad258_47 e
example : tests check_8bb90a4ad258_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第十四条（节选）　学校应当每年举办两次全员参与的体育节或者运动会，
逐年办理
-/
def check_a8eb9c3d8121_14 : Rule := ⟨.period, "学校", "每年", "举办两次全员参与的体育节或者运动会"⟩
theorem rule_a8eb9c3d8121_14 (e : Evidence) :
    review check_a8eb9c3d8121_14 e = .complete ↔ fulfilled check_a8eb9c3d8121_14 e :=
  complete_iff check_a8eb9c3d8121_14 e
example : tests check_a8eb9c3d8121_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第二十八条（节选）　博物馆、科技馆、美术馆、文化馆、标本馆等场馆（含高校场馆）应当按照有关规定对学生免费或者优惠开放，
依指定依据办理
-/
def check_a8eb9c3d8121_28 : Rule := ⟨.basis, "博物馆、科技馆、美术馆、文化馆、标本馆等场馆（含高校场馆）", "按照有关规定", "对学生免费或者优惠开放"⟩
theorem rule_a8eb9c3d8121_28 (e : Evidence) :
    review check_a8eb9c3d8121_28 e = .complete ↔ fulfilled check_a8eb9c3d8121_28 e :=
  complete_iff check_a8eb9c3d8121_28 e
example : tests check_a8eb9c3d8121_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第三十六条（节选）　市、县（市）交通运输部门应当定期免费对客运出租汽车车辆进行查验。
周期办理
-/
def check_cde91cab2cd8_36 : Rule := ⟨.period, "市、县（市）交通运输部门", "定期", "免费对客运出租汽车车辆进行查验"⟩
theorem rule_cde91cab2cd8_36 (e : Evidence) :
    review check_cde91cab2cd8_36 e = .complete ↔ fulfilled check_cde91cab2cd8_36 e :=
  complete_iff check_cde91cab2cd8_36 e
example : tests check_cde91cab2cd8_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第六条（节选）　市、县（市）民政部门应当会同本级自然资源和规划等部门组织编制居家养老服务设施专项规划，
会同办理
-/
def check_4e8c88a4fc02_6 : Rule := ⟨.joint, "市、县（市）民政部门", "会同本级自然资源和规划等部门", "组织编制居家养老服务设施专项规划"⟩
theorem rule_4e8c88a4fc02_6 (e : Evidence) :
    review check_4e8c88a4fc02_6 e = .complete ↔ fulfilled check_4e8c88a4fc02_6 e :=
  complete_iff check_4e8c88a4fc02_6 e
example : tests check_4e8c88a4fc02_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第二十五条（节选）　危险房屋危及公共安全，房屋使用安全责任人不具备解危能力的，区县（市）住房和城乡建设主管部门应当立即组织相关部门采取必要的措施排除险情，
立即办理
-/
def check_5c720787244a_25 : Rule := ⟨.time, "危险房屋危及公共安全，房屋使用安全责任人不具备解危能力的，区县（市）住房和城乡建设主管部门", "立即", "组织相关部门采取必要的措施排除险情"⟩
theorem rule_5c720787244a_25 (e : Evidence) :
    review check_5c720787244a_25 e = .complete ↔ fulfilled check_5c720787244a_25 e :=
  complete_iff check_5c720787244a_25 e
example : tests check_5c720787244a_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第六条（节选）　市、县（市、区）人民政府应当定期向本级人民代表大会常务委员会报告改造后老旧住宅小区物业管理相关工作。
周期办理
-/
def check_335e4d9a679b_6 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "向本级人民代表大会常务委员会报告改造后老旧住宅小区物业管理相关工作"⟩
theorem rule_335e4d9a679b_6 (e : Evidence) :
    review check_335e4d9a679b_6 e = .complete ↔ fulfilled check_335e4d9a679b_6 e :=
  complete_iff check_335e4d9a679b_6 e
example : tests check_335e4d9a679b_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第二十二条（节选）　综合档案馆、专业档案馆保管的经济、技术、文化、科学等类档案，应当按照国家规定向社会开放，
依指定依据办理
-/
def check_0dff670eab84_22 : Rule := ⟨.basis, "综合档案馆、专业档案馆保管的经济、技术、文化、科学等类档案，", "按照国家规定", "向社会开放"⟩
theorem rule_0dff670eab84_22 (e : Evidence) :
    review check_0dff670eab84_22 e = .complete ↔ fulfilled check_0dff670eab84_22 e :=
  complete_iff check_0dff670eab84_22 e
example : tests check_0dff670eab84_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第十七条（节选）　对殡仪专用车辆和用具应当定期进行消毒，
周期办理
-/
def check_1b7ca53c8619_17 : Rule := ⟨.period, "对殡仪专用车辆和用具", "定期", "进行消毒"⟩
theorem rule_1b7ca53c8619_17 (e : Evidence) :
    review check_1b7ca53c8619_17 e = .complete ↔ fulfilled check_1b7ca53c8619_17 e :=
  complete_iff check_1b7ca53c8619_17 e
example : tests check_1b7ca53c8619_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第六条（节选）　行业协会、商会应当及时反映民营企业合理诉求，
及时办理
-/
def check_afde33c0db01_6 : Rule := ⟨.time, "行业协会、商会", "及时", "反映民营企业合理诉求"⟩
theorem rule_afde33c0db01_6 (e : Evidence) :
    review check_afde33c0db01_6 e = .complete ↔ fulfilled check_afde33c0db01_6 e :=
  complete_iff check_afde33c0db01_6 e
example : tests check_afde33c0db01_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第十一条（节选）　河道整治工程需要占用土地，应当按照国家有关法律、法规的规定办理审批手续；
依指定依据办理
-/
def check_1011717703fe_11 : Rule := ⟨.basis, "河道整治工程需要占用土地，", "按照国家有关法律、法规的规定", "办理审批手续"⟩
theorem rule_1011717703fe_11 (e : Evidence) :
    review check_1011717703fe_11 e = .complete ↔ fulfilled check_1011717703fe_11 e :=
  complete_iff check_1011717703fe_11 e
example : tests check_1011717703fe_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第十三条（节选）　建筑工程施工单位应当及时清运施工过程中产生的建筑垃圾等固体废物，
及时办理
-/
def check_1f3345a79058_13 : Rule := ⟨.time, "建筑工程施工单位", "及时", "清运施工过程中产生的建筑垃圾等固体废物"⟩
theorem rule_1f3345a79058_13 (e : Evidence) :
    review check_1f3345a79058_13 e = .complete ↔ fulfilled check_1f3345a79058_13 e :=
  complete_iff check_1f3345a79058_13 e
example : tests check_1f3345a79058_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第四十七条（节选）　区、县（市）特种设备安全监督管理部门在接到电梯存在严重事故隐患的报告后，应当及时到达现场，
及时办理
-/
def check_7772e4cc1411_47 : Rule := ⟨.time, "区、县（市）特种设备安全监督管理部门在接到电梯存在严重事故隐患的报告后，", "及时", "到达现场"⟩
theorem rule_7772e4cc1411_47 (e : Evidence) :
    review check_7772e4cc1411_47 e = .complete ↔ fulfilled check_7772e4cc1411_47 e :=
  complete_iff check_7772e4cc1411_47 e
example : tests check_7772e4cc1411_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第三十二条（节选）　城市供水企业发现危害输水管线设施安全的情形，应当及时报告市水务行政主管部门或者其委托的单位。
及时办理
-/
def check_11efe21df3fe_32 : Rule := ⟨.time, "城市供水企业发现危害输水管线设施安全的情形，", "及时", "报告市水务行政主管部门或者其委托的单位"⟩
theorem rule_11efe21df3fe_32 (e : Evidence) :
    review check_11efe21df3fe_32 e = .complete ↔ fulfilled check_11efe21df3fe_32 e :=
  complete_iff check_11efe21df3fe_32 e
example : tests check_11efe21df3fe_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第十二条（节选）　政府投资项目所需资金应当按照国家有关规定落实到位，
依指定依据办理
-/
def check_94544702489d_12 : Rule := ⟨.basis, "政府投资项目所需资金", "按照国家有关规定", "落实到位"⟩
theorem rule_94544702489d_12 (e : Evidence) :
    review check_94544702489d_12 e = .complete ↔ fulfilled check_94544702489d_12 e :=
  complete_iff check_94544702489d_12 e
example : tests check_94544702489d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第二十条（节选）　听证陈述人应当按时参加听证会。
按时办理
-/
def check_38db80434386_20 : Rule := ⟨.time, "听证陈述人", "按时", "参加听证会"⟩
theorem rule_38db80434386_20 (e : Evidence) :
    review check_38db80434386_20 e = .complete ↔ fulfilled check_38db80434386_20 e :=
  complete_iff check_38db80434386_20 e
example : tests check_38db80434386_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第十三条（节选）　广播、电视、报刊、网络等媒体应当定期开展医疗急救公益宣传，
周期办理
-/
def check_f83d7fcb1036_13 : Rule := ⟨.period, "广播、电视、报刊、网络等媒体", "定期", "开展医疗急救公益宣传"⟩
theorem rule_f83d7fcb1036_13 (e : Evidence) :
    review check_f83d7fcb1036_13 e = .complete ↔ fulfilled check_f83d7fcb1036_13 e :=
  complete_iff check_f83d7fcb1036_13 e
example : tests check_f83d7fcb1036_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第十五条（节选）　雷电灾害防御重点单位目录应当每年更新一次。
逐年办理
-/
def check_3f0691cf53a6_15 : Rule := ⟨.period, "雷电灾害防御重点单位目录", "每年", "更新一次"⟩
theorem rule_3f0691cf53a6_15 (e : Evidence) :
    review check_3f0691cf53a6_15 e = .complete ↔ fulfilled check_3f0691cf53a6_15 e :=
  complete_iff check_3f0691cf53a6_15 e
example : tests check_3f0691cf53a6_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第十七条（节选）　市、区县（市）气象主管机构所属气象台站，应当及时向本级人民政府及其有关主管部门报告雷电灾害预警信息。
及时办理
-/
def check_3f0691cf53a6_17 : Rule := ⟨.time, "市、区县（市）气象主管机构所属气象台站，", "及时", "向本级人民政府及其有关主管部门报告雷电灾害预警信息"⟩
theorem rule_3f0691cf53a6_17 (e : Evidence) :
    review check_3f0691cf53a6_17 e = .complete ↔ fulfilled check_3f0691cf53a6_17 e :=
  complete_iff check_3f0691cf53a6_17 e
example : tests check_3f0691cf53a6_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第二十一条（节选）　市、区县（市）气象主管机构应当定期统计分析本辖区内的雷电活动和雷电灾害发生情况，
周期办理
-/
def check_3f0691cf53a6_21 : Rule := ⟨.period, "市、区县（市）气象主管机构", "定期", "统计分析本辖区内的雷电活动和雷电灾害发生情况"⟩
theorem rule_3f0691cf53a6_21 (e : Evidence) :
    review check_3f0691cf53a6_21 e = .complete ↔ fulfilled check_3f0691cf53a6_21 e :=
  complete_iff check_3f0691cf53a6_21 e
example : tests check_3f0691cf53a6_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市高水平开放促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
原文节选
第五条（节选）　市、区县（市）人民政府及有关部门应当及时跟踪研究国际经贸规则与行业国际标准，
及时办理
-/
def check_d11c90ac11e8_5 : Rule := ⟨.time, "市、区县（市）人民政府及有关部门", "及时", "跟踪研究国际经贸规则与行业国际标准"⟩
theorem rule_d11c90ac11e8_5 (e : Evidence) :
    review check_d11c90ac11e8_5 e = .complete ↔ fulfilled check_d11c90ac11e8_5 e :=
  complete_iff check_d11c90ac11e8_5 e
example : tests check_d11c90ac11e8_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
