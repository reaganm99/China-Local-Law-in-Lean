import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第二十一条（节选）　智能网联车辆生产企业、销售企业应当真实、准确宣传智能网联车辆技术、产品和服务，提示安全使用注意事项，不得作虚假或者引人误解的宣传。
先义务后禁止分句核对
-/
def check_88b65eb38de8_21 : Rule :=
  ⟨⟨"智能网联车辆生产企业、销售企业", .must, "真实、准确宣传智能网联车辆技术、产品和服务，提示安全使用注意事项"⟩, ⟨"智能网联车辆生产企业、销售企业", .mustNot, "作虚假或者引人误解的宣传"⟩⟩
theorem rule_88b65eb38de8_21 (e : Evidence) :
    review check_88b65eb38de8_21 e = (.satisfied, .satisfied) ↔
      (e.applies true check_88b65eb38de8_21.first = .yes ∧ e.happened true check_88b65eb38de8_21.first = desired .must) ∧
      (e.applies false check_88b65eb38de8_21.second = .yes ∧ e.happened false check_88b65eb38de8_21.second = desired .mustNot) :=
  both_iff check_88b65eb38de8_21 e
example : tests check_88b65eb38de8_21 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第十六条（节选）　各级人民政府、新闻媒体应当培养全社会的湖笔文化保护和传承意识，积极向外宣传湖笔文化，加强国际湖笔文化交流。市、区县人民政府应当在公园、历史文化街区、公共文化场馆等规划建设中融入湖笔文化元素，展示湖笔文化。
两项义务分句核对
-/
def check_c360b4b296aa_16 : Rule :=
  ⟨⟨"各级人民政府、新闻媒体", .must, "培养全社会的湖笔文化保护和传承意识，积极向外宣传湖笔文化，加强国际湖笔文化交流"⟩, ⟨"市、区县人民政府", .must, "在公园、历史文化街区、公共文化场馆等规划建设中融入湖笔文化元素，展示湖笔文化"⟩⟩
theorem rule_c360b4b296aa_16 (e : Evidence) :
    review check_c360b4b296aa_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c360b4b296aa_16.first = .yes ∧ e.happened true check_c360b4b296aa_16.first = desired .must) ∧
      (e.applies false check_c360b4b296aa_16.second = .yes ∧ e.happened false check_c360b4b296aa_16.second = desired .must) :=
  both_iff check_c360b4b296aa_16 e
example : tests check_c360b4b296aa_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第四十七条（节选）　市、区县人民政府应当依托自然资源调查监测体系，组织开展生态产品基础信息调查，编制生态产品目录清单。市、区县人民政府应当落实行政区域单元生态产品总值和特定地域单元生态产品价值评价体系，逐步将生态产品价值核算基础数据纳入国民经济核算体系，探索建立生态产品价格形成机制。
两项义务分句核对
-/
def check_8e345b48dcf6_47 : Rule :=
  ⟨⟨"市、区县人民政府", .must, "依托自然资源调查监测体系，组织开展生态产品基础信息调查，编制生态产品目录清单"⟩, ⟨"市、区县人民政府", .must, "落实行政区域单元生态产品总值和特定地域单元生态产品价值评价体系，逐步将生态产品价值核算基础数据纳入国民经济核算体系，探索建立生态产品价格形成机制"⟩⟩
theorem rule_8e345b48dcf6_47 (e : Evidence) :
    review check_8e345b48dcf6_47 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8e345b48dcf6_47.first = .yes ∧ e.happened true check_8e345b48dcf6_47.first = desired .must) ∧
      (e.applies false check_8e345b48dcf6_47.second = .yes ∧ e.happened false check_8e345b48dcf6_47.second = desired .must) :=
  both_iff check_8e345b48dcf6_47 e
example : tests check_8e345b48dcf6_47 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第三十六条（节选）　交通运输、生态环境等部门应当与周边地区有关部门协同开展船舶污染防治工作，在行政执法互助、案件移送、行刑衔接等方面形成一体化机制，根据需要实施联合监测、联合执法，推进共同治理。交通运输、生态环境等部门应当与周边地区有关部门建立船舶污染联合应急机制，开展区域联合演练，提升协同快速反应和应急处置能力，共同应对跨区域船舶污染事故、险情。
两项义务分句核对
-/
def check_52f1fd04151d_36 : Rule :=
  ⟨⟨"交通运输、生态环境等部门", .must, "与周边地区有关部门协同开展船舶污染防治工作，在行政执法互助、案件移送、行刑衔接等方面形成一体化机制，根据需要实施联合监测、联合执法，推进共同治理"⟩, ⟨"交通运输、生态环境等部门", .must, "与周边地区有关部门建立船舶污染联合应急机制，开展区域联合演练，提升协同快速反应和应急处置能力，共同应对跨区域船舶污染事故、险情"⟩⟩
theorem rule_52f1fd04151d_36 (e : Evidence) :
    review check_52f1fd04151d_36 e = (.satisfied, .satisfied) ↔
      (e.applies true check_52f1fd04151d_36.first = .yes ∧ e.happened true check_52f1fd04151d_36.first = desired .must) ∧
      (e.applies false check_52f1fd04151d_36.second = .yes ∧ e.happened false check_52f1fd04151d_36.second = desired .must) :=
  both_iff check_52f1fd04151d_36 e
example : tests check_52f1fd04151d_36 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第三十五条（节选）　市、区县人民政府应当将绿色金融改革创新纳入财政政策体系予以专项支持。市、区县人民政府应当设立绿色产业发展引导基金,促进社会资本投入绿色产业发展。
两项义务分句核对
-/
def check_27125dec9468_35 : Rule :=
  ⟨⟨"市、区县人民政府", .must, "将绿色金融改革创新纳入财政政策体系予以专项支持"⟩, ⟨"市、区县人民政府", .must, "设立绿色产业发展引导基金,促进社会资本投入绿色产业发展"⟩⟩
theorem rule_27125dec9468_35 (e : Evidence) :
    review check_27125dec9468_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_27125dec9468_35.first = .yes ∧ e.happened true check_27125dec9468_35.first = desired .must) ∧
      (e.applies false check_27125dec9468_35.second = .yes ∧ e.happened false check_27125dec9468_35.second = desired .must) :=
  both_iff check_27125dec9468_35 e
example : tests check_27125dec9468_35 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
