import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第十四条（节选）　供水、排水、供电、供气、通信网络等公用企业事业单位应当推行服务标准化，公开服务范围、标准、收费、流程、承诺完成时限等信息，简化报装手续，优化办理流程，压缩办理时限，保障服务设施正常稳定运行。住房城乡建设主管部门应当牵头推进市政公用设施联合办理，推动供水、排水、供电、供气、通信网络等公用企业事业单位整合服务资源，开展业务协作，实现统一受理、联动办理。
两项义务分句核对
-/
def check_1b1079f1390b_14 : Rule :=
  ⟨⟨"供水、排水、供电、供气、通信网络等公用企业事业单位", .must, "推行服务标准化，公开服务范围、标准、收费、流程、承诺完成时限等信息，简化报装手续，优化办理流程，压缩办理时限，保障服务设施正常稳定运行"⟩, ⟨"住房城乡建设主管部门", .must, "牵头推进市政公用设施联合办理，推动供水、排水、供电、供气、通信网络等公用企业事业单位整合服务资源，开展业务协作，实现统一受理、联动办理"⟩⟩
theorem rule_1b1079f1390b_14 (e : Evidence) :
    review check_1b1079f1390b_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1b1079f1390b_14.first = .yes ∧ e.happened true check_1b1079f1390b_14.first = desired .must) ∧
      (e.applies false check_1b1079f1390b_14.second = .yes ∧ e.happened false check_1b1079f1390b_14.second = desired .must) :=
  both_iff check_1b1079f1390b_14 e
example : tests check_1b1079f1390b_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第十五条（节选）　市、县级市（区）人民政府及其交通运输、发展改革等部门应当提升生产服务型国家物流枢纽功能，优化综合立体交通布局，推进铁路、公路、水运、航空等交通基础设施建设，提升基础设施联通水平，畅通物流运输网络，建设安全便捷、绿色低碳的综合交通体系。交通运输主管部门应当会同有关部门创新多式联运合作机制，优化运营线路，完善信息平台，降低交通物流成本。
两项义务分句核对
-/
def check_1b1079f1390b_15 : Rule :=
  ⟨⟨"市、县级市（区）人民政府及其交通运输、发展改革等部门", .must, "提升生产服务型国家物流枢纽功能，优化综合立体交通布局，推进铁路、公路、水运、航空等交通基础设施建设，提升基础设施联通水平，畅通物流运输网络，建设安全便捷、绿色低碳的综合交通体系"⟩, ⟨"交通运输主管部门", .must, "会同有关部门创新多式联运合作机制，优化运营线路，完善信息平台，降低交通物流成本"⟩⟩
theorem rule_1b1079f1390b_15 (e : Evidence) :
    review check_1b1079f1390b_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1b1079f1390b_15.first = .yes ∧ e.happened true check_1b1079f1390b_15.first = desired .must) ∧
      (e.applies false check_1b1079f1390b_15.second = .yes ∧ e.happened false check_1b1079f1390b_15.second = desired .must) :=
  both_iff check_1b1079f1390b_15 e
example : tests check_1b1079f1390b_15 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第十条（节选）　家庭应当发挥在劳动教育中的基础作用，培养未成年人的责任意识，养成吃苦耐劳、勤俭节约的良好习惯，树立崇尚劳动的良好家风。父母或者其他监护人应当树立家庭是第一个课堂、家长是第一任老师的责任意识，自觉学习劳动教育相关知识，掌握科学的劳动教育方法，履行对未成年人进行劳动教育的义务，引导未成年人养成良好的劳动习惯。
两项义务分句核对
-/
def check_7164a3c0e01f_10 : Rule :=
  ⟨⟨"家庭", .must, "发挥在劳动教育中的基础作用，培养未成年人的责任意识，养成吃苦耐劳、勤俭节约的良好习惯，树立崇尚劳动的良好家风"⟩, ⟨"父母或者其他监护人", .must, "树立家庭是第一个课堂、家长是第一任老师的责任意识，自觉学习劳动教育相关知识，掌握科学的劳动教育方法，履行对未成年人进行劳动教育的义务，引导未成年人养成良好的劳动习惯"⟩⟩
theorem rule_7164a3c0e01f_10 (e : Evidence) :
    review check_7164a3c0e01f_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7164a3c0e01f_10.first = .yes ∧ e.happened true check_7164a3c0e01f_10.first = desired .must) ∧
      (e.applies false check_7164a3c0e01f_10.second = .yes ∧ e.happened false check_7164a3c0e01f_10.second = desired .must) :=
  both_iff check_7164a3c0e01f_10 e
example : tests check_7164a3c0e01f_10 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第十八条（节选）　市、县级市（区）人民政府及其有关部门应当积极引入绿电资源，支持企业获取可再生能源绿色电力证书、参与碳排放权交易，引导企业利用绿色电力制造产品和提供服务。发展改革部门应当会同有关部门、单位按照国家要求，加强新型电力系统建设，推动提高新能源电力利用的比例，提升配电网接纳分布式新能源的能力。
两项义务分句核对
-/
def check_5e1a84009411_18 : Rule :=
  ⟨⟨"市、县级市（区）人民政府及其有关部门", .must, "积极引入绿电资源，支持企业获取可再生能源绿色电力证书、参与碳排放权交易，引导企业利用绿色电力制造产品和提供服务"⟩, ⟨"发展改革部门", .must, "会同有关部门、单位按照国家要求，加强新型电力系统建设，推动提高新能源电力利用的比例，提升配电网接纳分布式新能源的能力"⟩⟩
theorem rule_5e1a84009411_18 (e : Evidence) :
    review check_5e1a84009411_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5e1a84009411_18.first = .yes ∧ e.happened true check_5e1a84009411_18.first = desired .must) ∧
      (e.applies false check_5e1a84009411_18.second = .yes ∧ e.happened false check_5e1a84009411_18.second = desired .must) :=
  both_iff check_5e1a84009411_18 e
example : tests check_5e1a84009411_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第三条（节选）　企业事业单位和其他生产经营者应当防止、减少水环境污染和水生态破坏，对所造成的损害依法承担责任。个人应当增强水生态环境保护意识，采取绿色低碳的生活方式，自觉履行水生态环境保护义务，遵守生态水环境法律法规，配合实施水生态环境保护措施。
两项义务分句核对
-/
def check_16696d088346_3 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .must, "防止、减少水环境污染和水生态破坏，对所造成的损害依法承担责任"⟩, ⟨"个人", .must, "增强水生态环境保护意识，采取绿色低碳的生活方式，自觉履行水生态环境保护义务，遵守生态水环境法律法规，配合实施水生态环境保护措施"⟩⟩
theorem rule_16696d088346_3 (e : Evidence) :
    review check_16696d088346_3 e = (.satisfied, .satisfied) ↔
      (e.applies true check_16696d088346_3.first = .yes ∧ e.happened true check_16696d088346_3.first = desired .must) ∧
      (e.applies false check_16696d088346_3.second = .yes ∧ e.happened false check_16696d088346_3.second = desired .must) :=
  both_iff check_16696d088346_3 e
example : tests check_16696d088346_3 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
