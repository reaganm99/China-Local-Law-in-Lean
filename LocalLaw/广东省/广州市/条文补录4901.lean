import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第三十六条（节选）　市中级人民法院、广州海事法院应当建立与仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构的工作协调机制，优化仲裁司法审查、仲裁裁决执行流程，定期发布仲裁司法审查典型案例，为推进国际商事仲裁中心建设提供优质高效的司法保障。市中级人民法院、广州海事法院应当优化港澳仲裁裁决在本市的执行流程，畅通线上线下快速立案通道，提升执行效率。
两项义务分句核对
-/
def check_30f6a0731878_36 : Rule :=
  ⟨⟨"市中级人民法院、广州海事法院", .must, "建立与仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构的工作协调机制，优化仲裁司法审查、仲裁裁决执行流程，定期发布仲裁司法审查典型案例，为推进国际商事仲裁中心建设提供优质高效的司法保障"⟩, ⟨"市中级人民法院、广州海事法院", .must, "优化港澳仲裁裁决在本市的执行流程，畅通线上线下快速立案通道，提升执行效率"⟩⟩
theorem rule_30f6a0731878_36 (e : Evidence) :
    review check_30f6a0731878_36 e = (.satisfied, .satisfied) ↔
      (e.applies true check_30f6a0731878_36.first = .yes ∧ e.happened true check_30f6a0731878_36.first = desired .must) ∧
      (e.applies false check_30f6a0731878_36.second = .yes ∧ e.happened false check_30f6a0731878_36.second = desired .must) :=
  both_iff check_30f6a0731878_36 e
example : tests check_30f6a0731878_36 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广州市南沙人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752
原文节选
第十三条（节选）　市人民政府、南沙区人民政府应当在南沙落实全国人才管理改革试验区、粤港澳人才合作示范区、国际化人才特区关于改革创新、先行先试的要求，充分借鉴前海深港现代服务业合作区、河套深港科技创新合作区、横琴粤澳深度合作区关于港澳人才政策的做法，探索开展粤港澳人才评价标准衔接互认、执业资格互认工作。市人力资源和社会保障行政管理部门应当会同市相关行业主管部门、南沙区人民政府结合南沙产业发展需求，在南沙建立境外职业资格与境内职业技能等级、职称比照认定机制，制定并动态管理比照认定目录。
两项义务分句核对
-/
def check_8a8bb6c8741e_13 : Rule :=
  ⟨⟨"市人民政府、南沙区人民政府", .must, "在南沙落实全国人才管理改革试验区、粤港澳人才合作示范区、国际化人才特区关于改革创新、先行先试的要求，充分借鉴前海深港现代服务业合作区、河套深港科技创新合作区、横琴粤澳深度合作区关于港澳人才政策的做法，探索开展粤港澳人才评价标准衔接互认、执业资格互认工作"⟩, ⟨"市人力资源和社会保障行政管理部门", .must, "会同市相关行业主管部门、南沙区人民政府结合南沙产业发展需求，在南沙建立境外职业资格与境内职业技能等级、职称比照认定机制，制定并动态管理比照认定目录"⟩⟩
theorem rule_8a8bb6c8741e_13 (e : Evidence) :
    review check_8a8bb6c8741e_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8a8bb6c8741e_13.first = .yes ∧ e.happened true check_8a8bb6c8741e_13.first = desired .must) ∧
      (e.applies false check_8a8bb6c8741e_13.second = .yes ∧ e.happened false check_8a8bb6c8741e_13.second = desired .must) :=
  both_iff check_8a8bb6c8741e_13 e
example : tests check_8a8bb6c8741e_13 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第二十二条（节选）　工会应当通过12351工会服务职工热线电话、网络、信箱等多种形式畅通职工诉求表达渠道，及时受理、处理职工诉求。工会应当自觉接受职工的监督。
两项义务分句核对
-/
def check_74b8b6e1b7e0_22 : Rule :=
  ⟨⟨"工会", .must, "通过12351工会服务职工热线电话、网络、信箱等多种形式畅通职工诉求表达渠道，及时受理、处理职工诉求"⟩, ⟨"工会", .must, "自觉接受职工的监督"⟩⟩
theorem rule_74b8b6e1b7e0_22 (e : Evidence) :
    review check_74b8b6e1b7e0_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_74b8b6e1b7e0_22.first = .yes ∧ e.happened true check_74b8b6e1b7e0_22.first = desired .must) ∧
      (e.applies false check_74b8b6e1b7e0_22.second = .yes ∧ e.happened false check_74b8b6e1b7e0_22.second = desired .must) :=
  both_iff check_74b8b6e1b7e0_22 e
example : tests check_74b8b6e1b7e0_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第三十三条（节选）　市、区人民政府及其有关部门应当鼓励民营经济组织参与公共资源交易，依法加强采购需求管理，对民营经济组织中的中小企业按照规定落实预留采购份额、价格评审优惠、优先采购等政策措施，不得违法设置限制或者排斥民营经济组织的条件。
先义务后禁止分句核对
-/
def check_74a02a9f1691_33 : Rule :=
  ⟨⟨"市、区人民政府及其有关部门", .must, "鼓励民营经济组织参与公共资源交易，依法加强采购需求管理，对民营经济组织中的中小企业按照规定落实预留采购份额、价格评审优惠、优先采购等政策措施"⟩, ⟨"市、区人民政府及其有关部门", .mustNot, "违法设置限制或者排斥民营经济组织的条件"⟩⟩
theorem rule_74a02a9f1691_33 (e : Evidence) :
    review check_74a02a9f1691_33 e = (.satisfied, .satisfied) ↔
      (e.applies true check_74a02a9f1691_33.first = .yes ∧ e.happened true check_74a02a9f1691_33.first = desired .must) ∧
      (e.applies false check_74a02a9f1691_33.second = .yes ∧ e.happened false check_74a02a9f1691_33.second = desired .mustNot) :=
  both_iff check_74a02a9f1691_33 e
example : tests check_74a02a9f1691_33 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第二十三条（节选）　普通高等院校、中等职业学校应当对师范类专业学生开设特殊教育课程。幼儿园、普通学校中从事特殊教育的教师和特殊教育机构的教师应当完成规定课时的特殊教育培训课程。
两项义务分句核对
-/
def check_44d37c6babfb_23 : Rule :=
  ⟨⟨"普通高等院校、中等职业学校", .must, "对师范类专业学生开设特殊教育课程"⟩, ⟨"幼儿园、普通学校中从事特殊教育的教师和特殊教育机构的教师", .must, "完成规定课时的特殊教育培训课程"⟩⟩
theorem rule_44d37c6babfb_23 (e : Evidence) :
    review check_44d37c6babfb_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_44d37c6babfb_23.first = .yes ∧ e.happened true check_44d37c6babfb_23.first = desired .must) ∧
      (e.applies false check_44d37c6babfb_23.second = .yes ∧ e.happened false check_44d37c6babfb_23.second = desired .must) :=
  both_iff check_44d37c6babfb_23 e
example : tests check_44d37c6babfb_23 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第三十一条（节选）　税务行政管理部门应当按照国家有关规定减免税款；有关行政管理部门应当按照规定免收管理类、登记类和证照类的行政事业性收费。
两项义务分句核对
-/
def check_44d37c6babfb_31 : Rule :=
  ⟨⟨"税务行政管理部门", .must, "按照国家有关规定减免税款"⟩, ⟨"有关行政管理部门", .must, "按照规定免收管理类、登记类和证照类的行政事业性收费"⟩⟩
theorem rule_44d37c6babfb_31 (e : Evidence) :
    review check_44d37c6babfb_31 e = (.satisfied, .satisfied) ↔
      (e.applies true check_44d37c6babfb_31.first = .yes ∧ e.happened true check_44d37c6babfb_31.first = desired .must) ∧
      (e.applies false check_44d37c6babfb_31.second = .yes ∧ e.happened false check_44d37c6babfb_31.second = desired .must) :=
  both_iff check_44d37c6babfb_31 e
example : tests check_44d37c6babfb_31 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第八条（节选）　市、区人民政府应当与粤港澳大湾区其他城市加强生态环境保护合作，根据需要建立跨行政区域生态环境保护合作机制，协商生态环境保护重大事项，推动生态环境保护工作协同、资源共享和规则对接。负有生态环境保护监督管理职责的部门应当在规划编制、生态保护、环境管理、污染治理、应对气候变化、环保科研与产业等领域，组织开展粤港澳大湾区区域合作和交流，根据需要开展联合检查、联动执法、区域突发环境事件协调处理等工作。
两项义务分句核对
-/
def check_369481497de3_8 : Rule :=
  ⟨⟨"市、区人民政府", .must, "与粤港澳大湾区其他城市加强生态环境保护合作，根据需要建立跨行政区域生态环境保护合作机制，协商生态环境保护重大事项，推动生态环境保护工作协同、资源共享和规则对接"⟩, ⟨"负有生态环境保护监督管理职责的部门", .must, "在规划编制、生态保护、环境管理、污染治理、应对气候变化、环保科研与产业等领域，组织开展粤港澳大湾区区域合作和交流，根据需要开展联合检查、联动执法、区域突发环境事件协调处理等工作"⟩⟩
theorem rule_369481497de3_8 (e : Evidence) :
    review check_369481497de3_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_369481497de3_8.first = .yes ∧ e.happened true check_369481497de3_8.first = desired .must) ∧
      (e.applies false check_369481497de3_8.second = .yes ∧ e.happened false check_369481497de3_8.second = desired .must) :=
  both_iff check_369481497de3_8 e
example : tests check_369481497de3_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第四十条（节选）　餐饮、娱乐、宾馆等服务性经营者应当设置可重复使用消费用品的推荐标识，通过价格优惠等措施鼓励消费者减少或者不使用一次性消费用品。单位和个人应当减少使用或者按照规定不使用一次性消费用品，优先采购可重复使用和再利用产品。
两项义务分句核对
-/
def check_b0306e9adc9d_40 : Rule :=
  ⟨⟨"餐饮、娱乐、宾馆等服务性经营者", .must, "设置可重复使用消费用品的推荐标识，通过价格优惠等措施鼓励消费者减少或者不使用一次性消费用品"⟩, ⟨"单位和个人", .must, "减少使用或者按照规定不使用一次性消费用品，优先采购可重复使用和再利用产品"⟩⟩
theorem rule_b0306e9adc9d_40 (e : Evidence) :
    review check_b0306e9adc9d_40 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b0306e9adc9d_40.first = .yes ∧ e.happened true check_b0306e9adc9d_40.first = desired .must) ∧
      (e.applies false check_b0306e9adc9d_40.second = .yes ∧ e.happened false check_b0306e9adc9d_40.second = desired .must) :=
  both_iff check_b0306e9adc9d_40 e
example : tests check_b0306e9adc9d_40 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第三十一条（节选）　绿地保护和管理责任人应当按照国家、省和本市绿化保护和管理技术标准，以及与绿化相关的交通安全、通讯、无障碍等技术标准对绿地进行保护和管理。绿化行政主管部门应当对绿地保护和管理责任人的保护和管理工作进行监督、检查和指导。
两项义务分句核对
-/
def check_68e198947cb1_31 : Rule :=
  ⟨⟨"绿地保护和管理责任人", .must, "按照国家、省和本市绿化保护和管理技术标准，以及与绿化相关的交通安全、通讯、无障碍等技术标准对绿地进行保护和管理"⟩, ⟨"绿化行政主管部门", .must, "对绿地保护和管理责任人的保护和管理工作进行监督、检查和指导"⟩⟩
theorem rule_68e198947cb1_31 (e : Evidence) :
    review check_68e198947cb1_31 e = (.satisfied, .satisfied) ↔
      (e.applies true check_68e198947cb1_31.first = .yes ∧ e.happened true check_68e198947cb1_31.first = desired .must) ∧
      (e.applies false check_68e198947cb1_31.second = .yes ∧ e.happened false check_68e198947cb1_31.second = desired .must) :=
  both_iff check_68e198947cb1_31 e
example : tests check_68e198947cb1_31 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
