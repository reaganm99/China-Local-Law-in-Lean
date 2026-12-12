import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第十八条（节选）　全民健身设施建设用地应当符合国土空间规划，
规划方案核对
-/
def check_786d8fad970a_18 : Rule := ⟨.planning, "全民健身设施建设用地", "符合", "国土空间规划", []⟩
theorem rule_786d8fad970a_18 (e : Evidence) :
    review check_786d8fad970a_18 e = .unmet ↔ gap check_786d8fad970a_18 e :=
  gap_iff check_786d8fad970a_18 e
example : tests check_786d8fad970a_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第十四条（节选）　公园设计方案应当符合国家有关技术规范、安全标准及城市绿地系统规划、公园建设与保护专项规划。
规划方案核对
-/
def check_d3134a3c0314_14 : Rule := ⟨.planning, "公园设计方案", "符合", "国家有关技术规范、安全标准及城市绿地系统规划、公园建设与保护专项规划", []⟩
theorem rule_d3134a3c0314_14 (e : Evidence) :
    review check_d3134a3c0314_14 e = .unmet ↔ gap check_d3134a3c0314_14 e :=
  gap_iff check_d3134a3c0314_14 e
example : tests check_d3134a3c0314_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第十八条（节选）　公园内设置水、电、气、暖、通信等管线和其他市政设施，应当符合公园景观和相关安全规范要求，
规定要求核对
-/
def check_d3134a3c0314_18 : Rule := ⟨.provisions, "公园内设置水、电、气、暖、通信等管线和其他市政设施，", "符合", "公园景观和相关安全规范要求", []⟩
theorem rule_d3134a3c0314_18 (e : Evidence) :
    review check_d3134a3c0314_18 e = .unmet ↔ gap check_d3134a3c0314_18 e :=
  gap_iff check_d3134a3c0314_18 e
example : tests check_d3134a3c0314_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第三十五条（节选）　在公园内举办大型群众性活动，应当符合大型群众性活动安全管理有关规定。
规定要求核对
-/
def check_d3134a3c0314_35 : Rule := ⟨.provisions, "在公园内举办大型群众性活动，", "符合", "大型群众性活动安全管理有关规定", []⟩
theorem rule_d3134a3c0314_35 (e : Evidence) :
    review check_d3134a3c0314_35 e = .unmet ↔ gap check_d3134a3c0314_35 e :=
  gap_iff check_d3134a3c0314_35 e
example : tests check_d3134a3c0314_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第三十六条（节选）　在公园开展健身、娱乐等活动的组织者和参与者应当遵守公园管理规定，
规定要求核对
-/
def check_d3134a3c0314_36 : Rule := ⟨.provisions, "在公园开展健身、娱乐等活动的组织者和参与者", "遵守", "公园管理规定", []⟩
theorem rule_d3134a3c0314_36 (e : Evidence) :
    review check_d3134a3c0314_36 e = .unmet ↔ gap check_d3134a3c0314_36 e :=
  gap_iff check_d3134a3c0314_36 e
example : tests check_d3134a3c0314_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第三条（节选）　制定地方性法规，应当遵守法律关于设区的市立法权限和立法程序的规定。
规定要求核对
-/
def check_7c2358d84109_3 : Rule := ⟨.provisions, "制定地方性法规，", "遵守", "法律关于设区的市立法权限和立法程序的规定", []⟩
theorem rule_7c2358d84109_3 (e : Evidence) :
    review check_7c2358d84109_3 e = .unmet ↔ gap check_7c2358d84109_3 e :=
  gap_iff check_7c2358d84109_3 e
example : tests check_7c2358d84109_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第三条（节选）　大气污染防治应当遵循生态优先、规划先行、源头控制、防治结合、综合治理、损害担责的原则。
并列原则核对
-/
def check_0246cfbb068a_3 : Rule := ⟨.principles, "大气污染防治", "遵循", "生态优先", ["规划先行", "源头控制", "防治结合", "综合治理", "损害担责"]⟩
theorem rule_0246cfbb068a_3 (e : Evidence) :
    review check_0246cfbb068a_3 e = .unmet ↔ gap check_0246cfbb068a_3 e :=
  gap_iff check_0246cfbb068a_3 e
example : tests check_0246cfbb068a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第十二条（节选）　新建、改建、扩建排放大气污染物的建设项目，应当遵守国家、省、市有关建设项目生态环境保护管理的规定。
规定要求核对
-/
def check_0246cfbb068a_12 : Rule := ⟨.provisions, "新建、改建、扩建排放大气污染物的建设项目，", "遵守", "国家、省、市有关建设项目生态环境保护管理的规定", []⟩
theorem rule_0246cfbb068a_12 (e : Evidence) :
    review check_0246cfbb068a_12 e = .unmet ↔ gap check_0246cfbb068a_12 e :=
  gap_iff check_0246cfbb068a_12 e
example : tests check_0246cfbb068a_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第二十条（节选）　茶叶衍生品的加工应当符合法律法规和相关技术标准的规定。
规定要求核对
-/
def check_c8919a5c769c_20 : Rule := ⟨.provisions, "茶叶衍生品的加工", "符合", "法律法规和相关技术标准的规定", []⟩
theorem rule_c8919a5c769c_20 (e : Evidence) :
    review check_c8919a5c769c_20 e = .unmet ↔ gap check_c8919a5c769c_20 e :=
  gap_iff check_c8919a5c769c_20 e
example : tests check_c8919a5c769c_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第十二条（节选）　海岸带保护与利用规划应当遵循国土空间规划，
规划方案核对
-/
def check_12cac828da32_12 : Rule := ⟨.planning, "海岸带保护与利用规划", "遵循", "国土空间规划", []⟩
theorem rule_12cac828da32_12 (e : Evidence) :
    review check_12cac828da32_12 e = .unmet ↔ gap check_12cac828da32_12 e :=
  gap_iff check_12cac828da32_12 e
example : tests check_12cac828da32_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第三条（节选）　海洋牧场的发展应当遵循生态优先、科学规划、有序开发和协同管理的原则。
并列原则核对
-/
def check_8be92b1744b7_3 : Rule := ⟨.principles, "海洋牧场的发展", "遵循", "生态优先", ["科学规划", "有序开发和协同管理"]⟩
theorem rule_8be92b1744b7_3 (e : Evidence) :
    review check_8be92b1744b7_3 e = .unmet ↔ gap check_8be92b1744b7_3 e :=
  gap_iff check_8be92b1744b7_3 e
example : tests check_8be92b1744b7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第三条（节选）　物业管理应当坚持党建引领、政府监管、部门协同、属地管理、业主自治、行业自律、专业服务的原则。
并列原则核对
-/
def check_72c390d7a7aa_3 : Rule := ⟨.principles, "物业管理", "坚持", "党建引领", ["政府监管", "部门协同", "属地管理", "业主自治", "行业自律", "专业服务"]⟩
theorem rule_72c390d7a7aa_3 (e : Evidence) :
    review check_72c390d7a7aa_3 e = .unmet ↔ gap check_72c390d7a7aa_3 e :=
  gap_iff check_72c390d7a7aa_3 e
example : tests check_72c390d7a7aa_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第三十条（节选）　住宅专项维修资金、共有部分经营收益、业主大会和业主委员会工作经费等的收支管理，应当符合财务管理规定，
规定要求核对
-/
def check_72c390d7a7aa_30 : Rule := ⟨.provisions, "住宅专项维修资金、共有部分经营收益、业主大会和业主委员会工作经费等的收支管理，", "符合", "财务管理规定", []⟩
theorem rule_72c390d7a7aa_30 (e : Evidence) :
    review check_72c390d7a7aa_30 e = .unmet ↔ gap check_72c390d7a7aa_30 e :=
  gap_iff check_72c390d7a7aa_30 e
example : tests check_72c390d7a7aa_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第二十三条（节选）　产品生产者、销售者和有关服务提供者应当执行国家、省有关限制过度包装的规定，
规定要求核对
-/
def check_39147acbc030_23 : Rule := ⟨.provisions, "产品生产者、销售者和有关服务提供者", "执行", "国家、省有关限制过度包装的规定", []⟩
theorem rule_39147acbc030_23 (e : Evidence) :
    review check_39147acbc030_23 e = .unmet ↔ gap check_39147acbc030_23 e :=
  gap_iff check_39147acbc030_23 e
example : tests check_39147acbc030_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
