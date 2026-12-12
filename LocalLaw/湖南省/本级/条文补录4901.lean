import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第七条（节选）　设区的市、县（市、区）人民政府应当按照国家和省有关规定，结合本地实际，科学确定农村中小学校布局，合理设置教学点或者设置寄宿制学校。设区的市、县（市、区）人民政府应当合理布局农村幼儿园，完善乡镇、村学前教育网络。
两项义务分句核对
-/
def check_a8312104dc2c_7 : Rule :=
  ⟨⟨"设区的市、县（市、区）人民政府", .must, "按照国家和省有关规定，结合本地实际，科学确定农村中小学校布局，合理设置教学点或者设置寄宿制学校"⟩, ⟨"设区的市、县（市、区）人民政府", .must, "合理布局农村幼儿园，完善乡镇、村学前教育网络"⟩⟩
theorem rule_a8312104dc2c_7 (e : Evidence) :
    review check_a8312104dc2c_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a8312104dc2c_7.first = .yes ∧ e.happened true check_a8312104dc2c_7.first = desired .must) ∧
      (e.applies false check_a8312104dc2c_7.second = .yes ∧ e.happened false check_a8312104dc2c_7.second = desired .must) :=
  both_iff check_a8312104dc2c_7 e
example : tests check_a8312104dc2c_7 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第二十三条（节选）　行业组织应当遵守价格法律、法规，加强价格自律，不得组织本行业经营者相互串通操纵市场价格。
先义务后禁止分句核对
-/
def check_44b241a4025d_23 : Rule :=
  ⟨⟨"行业组织", .must, "遵守价格法律、法规，加强价格自律"⟩, ⟨"行业组织", .mustNot, "组织本行业经营者相互串通操纵市场价格"⟩⟩
theorem rule_44b241a4025d_23 (e : Evidence) :
    review check_44b241a4025d_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_44b241a4025d_23.first = .yes ∧ e.happened true check_44b241a4025d_23.first = desired .must) ∧
      (e.applies false check_44b241a4025d_23.second = .yes ∧ e.happened false check_44b241a4025d_23.second = desired .mustNot) :=
  both_iff check_44b241a4025d_23 e
example : tests check_44b241a4025d_23 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第十四条（节选）　学生应当主动学习心理健康知识和技能，养成良好行为习惯，践行健康生活方式，学会调节自我情绪，提高社会适应能力。学生应当增强自助、求助、互助意识，在发现自己或者同学出现情绪长期低落、独处寡言、厌学厌世等异常情况时，主动及时向父母或者其他监护人、教师、同学反映和求助。
两项义务分句核对
-/
def check_f33475c3527e_14 : Rule :=
  ⟨⟨"学生", .must, "主动学习心理健康知识和技能，养成良好行为习惯，践行健康生活方式，学会调节自我情绪，提高社会适应能力"⟩, ⟨"学生", .must, "增强自助、求助、互助意识，在发现自己或者同学出现情绪长期低落、独处寡言、厌学厌世等异常情况时，主动及时向父母或者其他监护人、教师、同学反映和求助"⟩⟩
theorem rule_f33475c3527e_14 (e : Evidence) :
    review check_f33475c3527e_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f33475c3527e_14.first = .yes ∧ e.happened true check_f33475c3527e_14.first = desired .must) ∧
      (e.applies false check_f33475c3527e_14.second = .yes ∧ e.happened false check_f33475c3527e_14.second = desired .must) :=
  both_iff check_f33475c3527e_14 e
example : tests check_f33475c3527e_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖南省促进金融支持科技型中小企业创新发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961433cb5c4fe7
原文节选
第九条（节选）　省、设区的市（自治州）人民政府及其有关部门应当尊重科技创新类投资基金发展规律和项目投资特点，依法合规履行监管职责，不得以行政手段干预基金日常管理事务和具体项目投资决策。
先义务后禁止分句核对
-/
def check_1e4949aef3e2_9 : Rule :=
  ⟨⟨"省、设区的市（自治州）人民政府及其有关部门", .must, "尊重科技创新类投资基金发展规律和项目投资特点，依法合规履行监管职责"⟩, ⟨"省、设区的市（自治州）人民政府及其有关部门", .mustNot, "以行政手段干预基金日常管理事务和具体项目投资决策"⟩⟩
theorem rule_1e4949aef3e2_9 (e : Evidence) :
    review check_1e4949aef3e2_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1e4949aef3e2_9.first = .yes ∧ e.happened true check_1e4949aef3e2_9.first = desired .must) ∧
      (e.applies false check_1e4949aef3e2_9.second = .yes ∧ e.happened false check_1e4949aef3e2_9.second = desired .mustNot) :=
  both_iff check_1e4949aef3e2_9 e
example : tests check_1e4949aef3e2_9 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第十二条（节选）　县级以上人民政府及其有关部门、乡镇人民政府应当在农村推广先进适用的省柴节煤灶以及制茶、烤烟、砖瓦生产等方面的节能技术。用能单位和个人应当逐步淘汰或者改造高能耗设备和工艺。
两项义务分句核对
-/
def check_3c4cde2b26c8_12 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门、乡镇人民政府", .must, "在农村推广先进适用的省柴节煤灶以及制茶、烤烟、砖瓦生产等方面的节能技术"⟩, ⟨"用能单位和个人", .must, "逐步淘汰或者改造高能耗设备和工艺"⟩⟩
theorem rule_3c4cde2b26c8_12 (e : Evidence) :
    review check_3c4cde2b26c8_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3c4cde2b26c8_12.first = .yes ∧ e.happened true check_3c4cde2b26c8_12.first = desired .must) ∧
      (e.applies false check_3c4cde2b26c8_12.second = .yes ∧ e.happened false check_3c4cde2b26c8_12.second = desired .must) :=
  both_iff check_3c4cde2b26c8_12 e
example : tests check_3c4cde2b26c8_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第十八条（节选）　县级以上人民政府及其教育行政部门应当促进学校均衡发展，缩小学校之间办学条件的差距，不得将学校分为或者变相分为重点学校和非重点学校。
先义务后禁止分句核对
-/
def check_86fa7b368847_18 : Rule :=
  ⟨⟨"县级以上人民政府及其教育行政部门", .must, "促进学校均衡发展，缩小学校之间办学条件的差距"⟩, ⟨"县级以上人民政府及其教育行政部门", .mustNot, "将学校分为或者变相分为重点学校和非重点学校"⟩⟩
theorem rule_86fa7b368847_18 (e : Evidence) :
    review check_86fa7b368847_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_86fa7b368847_18.first = .yes ∧ e.happened true check_86fa7b368847_18.first = desired .must) ∧
      (e.applies false check_86fa7b368847_18.second = .yes ∧ e.happened false check_86fa7b368847_18.second = desired .mustNot) :=
  both_iff check_86fa7b368847_18 e
example : tests check_86fa7b368847_18 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第三十八条（节选）　不动产登记机构不得办理权属登记手续。镇、乡人民政府应当对农村村民住宅建设是否符合乡村建设规划许可证予以核实。
先禁止后义务分句核对
-/
def check_b1c5fb2e22f5_38 : Rule :=
  ⟨⟨"不动产登记机构", .mustNot, "办理权属登记手续"⟩, ⟨"镇、乡人民政府", .must, "对农村村民住宅建设是否符合乡村建设规划许可证予以核实"⟩⟩
theorem rule_b1c5fb2e22f5_38 (e : Evidence) :
    review check_b1c5fb2e22f5_38 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b1c5fb2e22f5_38.first = .yes ∧ e.happened true check_b1c5fb2e22f5_38.first = desired .mustNot) ∧
      (e.applies false check_b1c5fb2e22f5_38.second = .yes ∧ e.happened false check_b1c5fb2e22f5_38.second = desired .must) :=
  both_iff check_b1c5fb2e22f5_38 e
example : tests check_b1c5fb2e22f5_38 =
    [.forbidden, .satisfied, .satisfied, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第九条（节选）　新闻媒体应当开展公益性血防宣传教育。重点血防区新闻媒体应当在血吸虫病易感季节、学校暑假和较大洪涝灾害等时期，集中开展公益性血防宣传教育。
两项义务分句核对
-/
def check_1d70a33be870_9 : Rule :=
  ⟨⟨"新闻媒体", .must, "开展公益性血防宣传教育"⟩, ⟨"重点血防区新闻媒体", .must, "在血吸虫病易感季节、学校暑假和较大洪涝灾害等时期，集中开展公益性血防宣传教育"⟩⟩
theorem rule_1d70a33be870_9 (e : Evidence) :
    review check_1d70a33be870_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1d70a33be870_9.first = .yes ∧ e.happened true check_1d70a33be870_9.first = desired .must) ∧
      (e.applies false check_1d70a33be870_9.second = .yes ∧ e.happened false check_1d70a33be870_9.second = desired .must) :=
  both_iff check_1d70a33be870_9 e
example : tests check_1d70a33be870_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第八条（节选）　行政执法人员应当具备有关的法律知识和专业知识。行政执法机关应当对行政执法人员进行有关的法律知识和专业知识培训。
两项义务分句核对
-/
def check_012111d661a3_8 : Rule :=
  ⟨⟨"行政执法人员", .must, "具备有关的法律知识和专业知识"⟩, ⟨"行政执法机关", .must, "对行政执法人员进行有关的法律知识和专业知识培训"⟩⟩
theorem rule_012111d661a3_8 (e : Evidence) :
    review check_012111d661a3_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_012111d661a3_8.first = .yes ∧ e.happened true check_012111d661a3_8.first = desired .must) ∧
      (e.applies false check_012111d661a3_8.second = .yes ∧ e.happened false check_012111d661a3_8.second = desired .must) :=
  both_iff check_012111d661a3_8 e
example : tests check_012111d661a3_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
