import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第十七条（节选）　金融机构应当按照国家相关规定规范收费行为，提高服务收费透明度，不得违规向服务对象收取不合理费用或者变相收费。
先义务后禁止分句核对
-/
def check_0935029951d5_17 : Rule :=
  ⟨⟨"金融机构", .must, "按照国家相关规定规范收费行为，提高服务收费透明度"⟩, ⟨"金融机构", .mustNot, "违规向服务对象收取不合理费用或者变相收费"⟩⟩
theorem rule_0935029951d5_17 (e : Evidence) :
    review check_0935029951d5_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0935029951d5_17.first = .yes ∧ e.happened true check_0935029951d5_17.first = desired .must) ∧
      (e.applies false check_0935029951d5_17.second = .yes ∧ e.happened false check_0935029951d5_17.second = desired .mustNot) :=
  both_iff check_0935029951d5_17 e
example : tests check_0935029951d5_17 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第二十九条（节选）　相关部门应当根据法定权责,制定实行告知承诺的政务服务事项目录清单和办事指南,并向社会公布。相关部门应当加强事中事后监管,定期对承诺人履行承诺的情况进行抽查,将承诺人履行承诺情况纳入本市公共信用信息管理系统。
两项义务分句核对
-/
def check_0935029951d5_29 : Rule :=
  ⟨⟨"相关部门", .must, "根据法定权责,制定实行告知承诺的政务服务事项目录清单和办事指南,并向社会公布"⟩, ⟨"相关部门", .must, "加强事中事后监管,定期对承诺人履行承诺的情况进行抽查,将承诺人履行承诺情况纳入本市公共信用信息管理系统"⟩⟩
theorem rule_0935029951d5_29 (e : Evidence) :
    review check_0935029951d5_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0935029951d5_29.first = .yes ∧ e.happened true check_0935029951d5_29.first = desired .must) ∧
      (e.applies false check_0935029951d5_29.second = .yes ∧ e.happened false check_0935029951d5_29.second = desired .must) :=
  both_iff check_0935029951d5_29 e
example : tests check_0935029951d5_29 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第十四条（节选）　地方铁路产权单位或者使用单位应当依照法律、法规规定，制定铁路运输安全管理制度，完善相关作业程序。地方铁路产权单位或者使用单位应当对铁路专业技术岗位和主要行车工种岗位从业人员进行业务培训和安全培训。
两项义务分句核对
-/
def check_cb0a7a86f671_14 : Rule :=
  ⟨⟨"地方铁路产权单位或者使用单位", .must, "依照法律、法规规定，制定铁路运输安全管理制度，完善相关作业程序"⟩, ⟨"地方铁路产权单位或者使用单位", .must, "对铁路专业技术岗位和主要行车工种岗位从业人员进行业务培训和安全培训"⟩⟩
theorem rule_cb0a7a86f671_14 (e : Evidence) :
    review check_cb0a7a86f671_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_cb0a7a86f671_14.first = .yes ∧ e.happened true check_cb0a7a86f671_14.first = desired .must) ∧
      (e.applies false check_cb0a7a86f671_14.second = .yes ∧ e.happened false check_cb0a7a86f671_14.second = desired .must) :=
  both_iff check_cb0a7a86f671_14 e
example : tests check_cb0a7a86f671_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
