import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第五十八条（节选）　城市、县人民政府应当在历史文化名镇、名村、街区的核心保护范围设立保护标志。城市、县人民政府城乡规划主管部门应当在传统镇街、村落和场所的核心保护范围设立保护标志。
两项义务分句核对
-/
def check_af315c3996bd_58 : Rule :=
  ⟨⟨"城市、县人民政府", .must, "在历史文化名镇、名村、街区的核心保护范围设立保护标志"⟩, ⟨"城市、县人民政府城乡规划主管部门", .must, "在传统镇街、村落和场所的核心保护范围设立保护标志"⟩⟩
theorem rule_af315c3996bd_58 (e : Evidence) :
    review check_af315c3996bd_58 e = (.satisfied, .satisfied) ↔
      (e.applies true check_af315c3996bd_58.first = .yes ∧ e.happened true check_af315c3996bd_58.first = desired .must) ∧
      (e.applies false check_af315c3996bd_58.second = .yes ∧ e.happened false check_af315c3996bd_58.second = desired .must) :=
  both_iff check_af315c3996bd_58 e
example : tests check_af315c3996bd_58 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第五十三条（节选）　律师应当依法履行法律援助义务，为受援人提供符合标准的法律服务，不得拖延、懈怠履行、停止履行法律援助职责，或者擅自将法律援助案件转交其他人员办理。
先义务后禁止分句核对
-/
def check_3f7309f9e04f_53 : Rule :=
  ⟨⟨"律师", .must, "依法履行法律援助义务，为受援人提供符合标准的法律服务"⟩, ⟨"律师", .mustNot, "拖延、懈怠履行、停止履行法律援助职责，或者擅自将法律援助案件转交其他人员办理"⟩⟩
theorem rule_3f7309f9e04f_53 (e : Evidence) :
    review check_3f7309f9e04f_53 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3f7309f9e04f_53.first = .yes ∧ e.happened true check_3f7309f9e04f_53.first = desired .must) ∧
      (e.applies false check_3f7309f9e04f_53.second = .yes ∧ e.happened false check_3f7309f9e04f_53.second = desired .mustNot) :=
  both_iff check_3f7309f9e04f_53 e
example : tests check_3f7309f9e04f_53 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第三十五条（节选）　各级人民政府及其监管部门应当维护市场统一和公平竞争规则，清理和废除妨碍市场统一和公平竞争的规定和做法，不得排除或者限制竞争。
先义务后禁止分句核对
-/
def check_4dc9ee201108_35 : Rule :=
  ⟨⟨"各级人民政府及其监管部门", .must, "维护市场统一和公平竞争规则，清理和废除妨碍市场统一和公平竞争的规定和做法"⟩, ⟨"各级人民政府及其监管部门", .mustNot, "排除或者限制竞争"⟩⟩
theorem rule_4dc9ee201108_35 (e : Evidence) :
    review check_4dc9ee201108_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4dc9ee201108_35.first = .yes ∧ e.happened true check_4dc9ee201108_35.first = desired .must) ∧
      (e.applies false check_4dc9ee201108_35.second = .yes ∧ e.happened false check_4dc9ee201108_35.second = desired .mustNot) :=
  both_iff check_4dc9ee201108_35 e
example : tests check_4dc9ee201108_35 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第二十九条（节选）　快递经营企业应当按照规定及时报送统计资料，保证统计资料的真实、准确、完整，不得转移、隐匿、篡改、毁弃原始记录和凭证等资料。
先义务后禁止分句核对
-/
def check_cddbaa8c4725_29 : Rule :=
  ⟨⟨"快递经营企业", .must, "按照规定及时报送统计资料，保证统计资料的真实、准确、完整"⟩, ⟨"快递经营企业", .mustNot, "转移、隐匿、篡改、毁弃原始记录和凭证等资料"⟩⟩
theorem rule_cddbaa8c4725_29 (e : Evidence) :
    review check_cddbaa8c4725_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_cddbaa8c4725_29.first = .yes ∧ e.happened true check_cddbaa8c4725_29.first = desired .must) ∧
      (e.applies false check_cddbaa8c4725_29.second = .yes ∧ e.happened false check_cddbaa8c4725_29.second = desired .mustNot) :=
  both_iff check_cddbaa8c4725_29 e
example : tests check_cddbaa8c4725_29 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第十五条（节选）　机动车的所有人、驾驶人应当加强对机动车的维护保养，保持机动车排气污染控制装置的正常运行，避免装置失效造成机动车排气污染超过规定标准，不得擅自拆除、闲置或者更改在用机动车排气污染控制装置。
先义务后禁止分句核对
-/
def check_648788fd1c7e_15 : Rule :=
  ⟨⟨"机动车的所有人、驾驶人", .must, "加强对机动车的维护保养，保持机动车排气污染控制装置的正常运行，避免装置失效造成机动车排气污染超过规定标准"⟩, ⟨"机动车的所有人、驾驶人", .mustNot, "擅自拆除、闲置或者更改在用机动车排气污染控制装置"⟩⟩
theorem rule_648788fd1c7e_15 (e : Evidence) :
    review check_648788fd1c7e_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_648788fd1c7e_15.first = .yes ∧ e.happened true check_648788fd1c7e_15.first = desired .must) ∧
      (e.applies false check_648788fd1c7e_15.second = .yes ∧ e.happened false check_648788fd1c7e_15.second = desired .mustNot) :=
  both_iff check_648788fd1c7e_15 e
example : tests check_648788fd1c7e_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第二十一条（节选）　无线电、通信管理部门应当按照国家有关规定为水文监测工作提供通信保障；电力部门应当为水文监测工作提供用电保障。
两项义务分句核对
-/
def check_a1b48d54ba55_21 : Rule :=
  ⟨⟨"无线电、通信管理部门", .must, "按照国家有关规定为水文监测工作提供通信保障"⟩, ⟨"电力部门", .must, "为水文监测工作提供用电保障"⟩⟩
theorem rule_a1b48d54ba55_21 (e : Evidence) :
    review check_a1b48d54ba55_21 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a1b48d54ba55_21.first = .yes ∧ e.happened true check_a1b48d54ba55_21.first = desired .must) ∧
      (e.applies false check_a1b48d54ba55_21.second = .yes ∧ e.happened false check_a1b48d54ba55_21.second = desired .must) :=
  both_iff check_a1b48d54ba55_21 e
example : tests check_a1b48d54ba55_21 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第二十七条（节选）　海域使用权人应当自填海竣工之日起三个月内，按照国家有关规定办理土地使用权登记手续。省海洋行政主管部门应当对填海后形成的土地是否符合批准的使用范围和设计要求组织查验。
两项义务分句核对
-/
def check_fc170a2f30e4_27 : Rule :=
  ⟨⟨"海域使用权人", .must, "自填海竣工之日起三个月内，按照国家有关规定办理土地使用权登记手续"⟩, ⟨"省海洋行政主管部门", .must, "对填海后形成的土地是否符合批准的使用范围和设计要求组织查验"⟩⟩
theorem rule_fc170a2f30e4_27 (e : Evidence) :
    review check_fc170a2f30e4_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fc170a2f30e4_27.first = .yes ∧ e.happened true check_fc170a2f30e4_27.first = desired .must) ∧
      (e.applies false check_fc170a2f30e4_27.second = .yes ∧ e.happened false check_fc170a2f30e4_27.second = desired .must) :=
  both_iff check_fc170a2f30e4_27 e
example : tests check_fc170a2f30e4_27 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第十四条（节选）　班车客运经营者应当按照许可的线路经营，按照公布的时间发车，不得随意变更线路、日发班次下限或者停靠站点。
先义务后禁止分句核对
-/
def check_853061e5b1f4_14 : Rule :=
  ⟨⟨"班车客运经营者", .must, "按照许可的线路经营，按照公布的时间发车"⟩, ⟨"班车客运经营者", .mustNot, "随意变更线路、日发班次下限或者停靠站点"⟩⟩
theorem rule_853061e5b1f4_14 (e : Evidence) :
    review check_853061e5b1f4_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_853061e5b1f4_14.first = .yes ∧ e.happened true check_853061e5b1f4_14.first = desired .must) ∧
      (e.applies false check_853061e5b1f4_14.second = .yes ∧ e.happened false check_853061e5b1f4_14.second = desired .mustNot) :=
  both_iff check_853061e5b1f4_14 e
example : tests check_853061e5b1f4_14 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第四十一条（节选）　铁路运输企业应当按照规定建立健全铁路旅客信用信息管理制度，对扰乱铁路站车运输秩序且危及铁路安全、造成严重社会不良影响，以及严重违反铁路运输企业安全管理规章制度的失信行为进行记录，并按照规定推送全国和地方信用信息共享平台。有关部门和铁路运输企业应当依法对失信行为实施联合惩戒。
两项义务分句核对
-/
def check_e0da50bc38ba_41 : Rule :=
  ⟨⟨"铁路运输企业", .must, "按照规定建立健全铁路旅客信用信息管理制度，对扰乱铁路站车运输秩序且危及铁路安全、造成严重社会不良影响，以及严重违反铁路运输企业安全管理规章制度的失信行为进行记录，并按照规定推送全国和地方信用信息共享平台"⟩, ⟨"有关部门和铁路运输企业", .must, "依法对失信行为实施联合惩戒"⟩⟩
theorem rule_e0da50bc38ba_41 (e : Evidence) :
    review check_e0da50bc38ba_41 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e0da50bc38ba_41.first = .yes ∧ e.happened true check_e0da50bc38ba_41.first = desired .must) ∧
      (e.applies false check_e0da50bc38ba_41.second = .yes ∧ e.happened false check_e0da50bc38ba_41.second = desired .must) :=
  both_iff check_e0da50bc38ba_41 e
example : tests check_e0da50bc38ba_41 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第二十七条（节选）　学生应当根据学校和实习单位的要求实习，接受学校和实习单位的管理和考核评定。学生应当尊重实习指导教师和实习指导人员，遵守实习单位的规章制度和劳动纪律，保守实习单位的秘密。
两项义务分句核对
-/
def check_ba9d2c273243_27 : Rule :=
  ⟨⟨"学生", .must, "根据学校和实习单位的要求实习，接受学校和实习单位的管理和考核评定"⟩, ⟨"学生", .must, "尊重实习指导教师和实习指导人员，遵守实习单位的规章制度和劳动纪律，保守实习单位的秘密"⟩⟩
theorem rule_ba9d2c273243_27 (e : Evidence) :
    review check_ba9d2c273243_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ba9d2c273243_27.first = .yes ∧ e.happened true check_ba9d2c273243_27.first = desired .must) ∧
      (e.applies false check_ba9d2c273243_27.second = .yes ∧ e.happened false check_ba9d2c273243_27.second = desired .must) :=
  both_iff check_ba9d2c273243_27 e
example : tests check_ba9d2c273243_27 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
