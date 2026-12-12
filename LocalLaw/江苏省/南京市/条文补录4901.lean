import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第十七条（节选）　市、区人民政府和江北新区管理机构应当推动道路、公共建筑、公共交通设施、公共交通工具、住宅区无障碍设施的建设和改造。区人民政府和江北新区管理机构应当结合老旧住宅区出新整治工程，对已建成住宅区公共出入口、坡道、走道、楼梯、电梯、厕所等服务设施进行适老化无障碍改造。
两项义务分句核对
-/
def check_bec7f38206cb_17 : Rule :=
  ⟨⟨"市、区人民政府和江北新区管理机构", .must, "推动道路、公共建筑、公共交通设施、公共交通工具、住宅区无障碍设施的建设和改造"⟩, ⟨"区人民政府和江北新区管理机构", .must, "结合老旧住宅区出新整治工程，对已建成住宅区公共出入口、坡道、走道、楼梯、电梯、厕所等服务设施进行适老化无障碍改造"⟩⟩
theorem rule_bec7f38206cb_17 (e : Evidence) :
    review check_bec7f38206cb_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bec7f38206cb_17.first = .yes ∧ e.happened true check_bec7f38206cb_17.first = desired .must) ∧
      (e.applies false check_bec7f38206cb_17.second = .yes ∧ e.happened false check_bec7f38206cb_17.second = desired .must) :=
  both_iff check_bec7f38206cb_17 e
example : tests check_bec7f38206cb_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第二十八条（节选）　区人民政府和江北新区管理机构应当自行组织或者委托养老服务组织采取上门探视、电话询问等方式，定期对重点独居老年人的生活状况进行巡访。区人民政府和江北新区管理机构民政行政主管部门应当按照相关规定为孤寡、独居、高龄等老年人配备紧急呼叫终端，与智慧养老服务平台相连接，为其提供无线定位、安全监测、实时求助、紧急救援等服务。
两项义务分句核对
-/
def check_bec7f38206cb_28 : Rule :=
  ⟨⟨"区人民政府和江北新区管理机构", .must, "自行组织或者委托养老服务组织采取上门探视、电话询问等方式，定期对重点独居老年人的生活状况进行巡访"⟩, ⟨"区人民政府和江北新区管理机构民政行政主管部门", .must, "按照相关规定为孤寡、独居、高龄等老年人配备紧急呼叫终端，与智慧养老服务平台相连接，为其提供无线定位、安全监测、实时求助、紧急救援等服务"⟩⟩
theorem rule_bec7f38206cb_28 (e : Evidence) :
    review check_bec7f38206cb_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bec7f38206cb_28.first = .yes ∧ e.happened true check_bec7f38206cb_28.first = desired .must) ∧
      (e.applies false check_bec7f38206cb_28.second = .yes ∧ e.happened false check_bec7f38206cb_28.second = desired .must) :=
  both_iff check_bec7f38206cb_28 e
example : tests check_bec7f38206cb_28 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第十二条（节选）　女职工比例较高的企业事业单位应当有一定数量的女性管理人员。企业事业单位应当建立女职工参与集体协商机制，依法保障女职工参与制定或者修改有关职工权益的规章制度、讨论涉及女职工保护事项、签订女职工权益保护专项集体合同。
两项义务分句核对
-/
def check_b4f23f7b5c93_12 : Rule :=
  ⟨⟨"女职工比例较高的企业事业单位", .must, "有一定数量的女性管理人员"⟩, ⟨"企业事业单位", .must, "建立女职工参与集体协商机制，依法保障女职工参与制定或者修改有关职工权益的规章制度、讨论涉及女职工保护事项、签订女职工权益保护专项集体合同"⟩⟩
theorem rule_b4f23f7b5c93_12 (e : Evidence) :
    review check_b4f23f7b5c93_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b4f23f7b5c93_12.first = .yes ∧ e.happened true check_b4f23f7b5c93_12.first = desired .must) ∧
      (e.applies false check_b4f23f7b5c93_12.second = .yes ∧ e.happened false check_b4f23f7b5c93_12.second = desired .must) :=
  both_iff check_b4f23f7b5c93_12 e
example : tests check_b4f23f7b5c93_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第二十二条（节选）　父母或者其他监护人应当保障适龄女性未成年人按时接受并完成义务教育。市、区人民政府和江北新区管理机构应当在入学、升学等方面采取措施，保障女性平等享有接受中高等教育的权利和机会。
两项义务分句核对
-/
def check_b4f23f7b5c93_22 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "保障适龄女性未成年人按时接受并完成义务教育"⟩, ⟨"市、区人民政府和江北新区管理机构", .must, "在入学、升学等方面采取措施，保障女性平等享有接受中高等教育的权利和机会"⟩⟩
theorem rule_b4f23f7b5c93_22 (e : Evidence) :
    review check_b4f23f7b5c93_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b4f23f7b5c93_22.first = .yes ∧ e.happened true check_b4f23f7b5c93_22.first = desired .must) ∧
      (e.applies false check_b4f23f7b5c93_22.second = .yes ∧ e.happened false check_b4f23f7b5c93_22.second = desired .must) :=
  both_iff check_b4f23f7b5c93_22 e
example : tests check_b4f23f7b5c93_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第三条（节选）　律师应当拥护中国共产党的领导、拥护社会主义法治，忠于宪法、法律，践行以人民为中心的执业理念，弘扬社会主义核心价值观，在全面依法治市中发挥重要作用。律师应当践行习近平法治思想，增强服务意识，提高专业素质和业务能力，履行社会责任，为经济和社会发展提供法律服务和法治保障。
两项义务分句核对
-/
def check_b837f99564d0_3 : Rule :=
  ⟨⟨"律师", .must, "拥护中国共产党的领导、拥护社会主义法治，忠于宪法、法律，践行以人民为中心的执业理念，弘扬社会主义核心价值观，在全面依法治市中发挥重要作用"⟩, ⟨"律师", .must, "践行习近平法治思想，增强服务意识，提高专业素质和业务能力，履行社会责任，为经济和社会发展提供法律服务和法治保障"⟩⟩
theorem rule_b837f99564d0_3 (e : Evidence) :
    review check_b837f99564d0_3 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b837f99564d0_3.first = .yes ∧ e.happened true check_b837f99564d0_3.first = desired .must) ∧
      (e.applies false check_b837f99564d0_3.second = .yes ∧ e.happened false check_b837f99564d0_3.second = desired .must) :=
  both_iff check_b837f99564d0_3 e
example : tests check_b837f99564d0_3 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第二十二条（节选）　高中阶段学校应当通过随班就读、附设特教班等方式，对残疾人实施文化教育和职业教育。高级中等以上特殊教育机构应当根据残疾人特点开展职业教育。
两项义务分句核对
-/
def check_b6dd69a2af10_22 : Rule :=
  ⟨⟨"高中阶段学校", .must, "通过随班就读、附设特教班等方式，对残疾人实施文化教育和职业教育"⟩, ⟨"高级中等以上特殊教育机构", .must, "根据残疾人特点开展职业教育"⟩⟩
theorem rule_b6dd69a2af10_22 (e : Evidence) :
    review check_b6dd69a2af10_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b6dd69a2af10_22.first = .yes ∧ e.happened true check_b6dd69a2af10_22.first = desired .must) ∧
      (e.applies false check_b6dd69a2af10_22.second = .yes ∧ e.happened false check_b6dd69a2af10_22.second = desired .must) :=
  both_iff check_b6dd69a2af10_22 e
example : tests check_b6dd69a2af10_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第四条（节选）　镇人民政府、街道办事处应当组织群众做好湿地保护相关工作，村民委员会、居民委员会依法予以协助。镇人民政府、街道办事处应当根据本区域内湿地保护需要配合有关部门开展湿地巡护工作，明确巡护责任人员。
两项义务分句核对
-/
def check_917950f65257_4 : Rule :=
  ⟨⟨"镇人民政府、街道办事处", .must, "组织群众做好湿地保护相关工作，村民委员会、居民委员会依法予以协助"⟩, ⟨"镇人民政府、街道办事处", .must, "根据本区域内湿地保护需要配合有关部门开展湿地巡护工作，明确巡护责任人员"⟩⟩
theorem rule_917950f65257_4 (e : Evidence) :
    review check_917950f65257_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_917950f65257_4.first = .yes ∧ e.happened true check_917950f65257_4.first = desired .must) ∧
      (e.applies false check_917950f65257_4.second = .yes ∧ e.happened false check_917950f65257_4.second = desired .must) :=
  both_iff check_917950f65257_4 e
example : tests check_917950f65257_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第五条（节选）　市、沿江各区人民政府和江北新区管理机构应当履行长江岸线范围内生态环境保护和修复、促进资源合理高效利用、优化产业结构和布局、维护生态安全的主体责任。沿江各街道办事处应当按照规定职责建立健全长江岸线保护巡查工作机制，及时制止违反长江岸线保护规定的违法行为。
两项义务分句核对
-/
def check_44474dc3f795_5 : Rule :=
  ⟨⟨"市、沿江各区人民政府和江北新区管理机构", .must, "履行长江岸线范围内生态环境保护和修复、促进资源合理高效利用、优化产业结构和布局、维护生态安全的主体责任"⟩, ⟨"沿江各街道办事处", .must, "按照规定职责建立健全长江岸线保护巡查工作机制，及时制止违反长江岸线保护规定的违法行为"⟩⟩
theorem rule_44474dc3f795_5 (e : Evidence) :
    review check_44474dc3f795_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_44474dc3f795_5.first = .yes ∧ e.happened true check_44474dc3f795_5.first = desired .must) ∧
      (e.applies false check_44474dc3f795_5.second = .yes ∧ e.happened false check_44474dc3f795_5.second = desired .must) :=
  both_iff check_44474dc3f795_5 e
example : tests check_44474dc3f795_5 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
