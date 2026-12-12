import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第十六条（节选）　市、区县（市）人民政府应当为中小学校建设和使用提供完备的市政公用基础设施，及时组织相关单位依法配套建设供电、供水、供气、供暖、道路、排水等市政公用基础设施，保障配套设施正常接入和使用。供电、供水、供气、供暖、道路、排水等单位应当支持和配合中小学校建设。
两项义务分句核对
-/
def check_88fd3e1c00e3_16 : Rule :=
  ⟨⟨"市、区县（市）人民政府", .must, "为中小学校建设和使用提供完备的市政公用基础设施，及时组织相关单位依法配套建设供电、供水、供气、供暖、道路、排水等市政公用基础设施，保障配套设施正常接入和使用"⟩, ⟨"供电、供水、供气、供暖、道路、排水等单位", .must, "支持和配合中小学校建设"⟩⟩
theorem rule_88fd3e1c00e3_16 (e : Evidence) :
    review check_88fd3e1c00e3_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_88fd3e1c00e3_16.first = .yes ∧ e.happened true check_88fd3e1c00e3_16.first = desired .must) ∧
      (e.applies false check_88fd3e1c00e3_16.second = .yes ∧ e.happened false check_88fd3e1c00e3_16.second = desired .must) :=
  both_iff check_88fd3e1c00e3_16 e
example : tests check_88fd3e1c00e3_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第六条（节选）　养犬人应当依法养犬，不得损害社会公共利益和他人合法权益。
先义务后禁止分句核对
-/
def check_fe3a14d16910_6 : Rule :=
  ⟨⟨"养犬人", .must, "依法养犬"⟩, ⟨"养犬人", .mustNot, "损害社会公共利益和他人合法权益"⟩⟩
theorem rule_fe3a14d16910_6 (e : Evidence) :
    review check_fe3a14d16910_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fe3a14d16910_6.first = .yes ∧ e.happened true check_fe3a14d16910_6.first = desired .must) ∧
      (e.applies false check_fe3a14d16910_6.second = .yes ∧ e.happened false check_fe3a14d16910_6.second = desired .mustNot) :=
  both_iff check_fe3a14d16910_6 e
example : tests check_fe3a14d16910_6 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第二十六条（节选）　学校和家长应当尊重学生的健康情趣，挖掘学生在科创、文学、音乐、绘画等方面的特长。学校应当通过举办科技艺术节、文化艺术节等活动，为学生展示才艺才华搭建平台。
两项义务分句核对
-/
def check_a8eb9c3d8121_26 : Rule :=
  ⟨⟨"学校和家长", .must, "尊重学生的健康情趣，挖掘学生在科创、文学、音乐、绘画等方面的特长"⟩, ⟨"学校", .must, "通过举办科技艺术节、文化艺术节等活动，为学生展示才艺才华搭建平台"⟩⟩
theorem rule_a8eb9c3d8121_26 (e : Evidence) :
    review check_a8eb9c3d8121_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a8eb9c3d8121_26.first = .yes ∧ e.happened true check_a8eb9c3d8121_26.first = desired .must) ∧
      (e.applies false check_a8eb9c3d8121_26.second = .yes ∧ e.happened false check_a8eb9c3d8121_26.second = desired .must) :=
  both_iff check_a8eb9c3d8121_26 e
example : tests check_a8eb9c3d8121_26 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第二十二条（节选）　水泥和预拌混凝土生产、经销企业应当于每月的前5个工作日内，向市建设主管部门报送上月生产、销售流向等相关报表，不得拒报、虚报、瞒报。
先义务后禁止分句核对
-/
def check_09fb2516b39b_22 : Rule :=
  ⟨⟨"水泥和预拌混凝土生产、经销企业", .must, "于每月的前5个工作日内，向市建设主管部门报送上月生产、销售流向等相关报表"⟩, ⟨"水泥和预拌混凝土生产、经销企业", .mustNot, "拒报、虚报、瞒报"⟩⟩
theorem rule_09fb2516b39b_22 (e : Evidence) :
    review check_09fb2516b39b_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_09fb2516b39b_22.first = .yes ∧ e.happened true check_09fb2516b39b_22.first = desired .must) ∧
      (e.applies false check_09fb2516b39b_22.second = .yes ∧ e.happened false check_09fb2516b39b_22.second = desired .mustNot) :=
  both_iff check_09fb2516b39b_22 e
example : tests check_09fb2516b39b_22 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第十二条（节选）　市人民政府和沿江区、县人民政府应当利用沿江冰雪资源，发展冰雪观赏、冰雪节庆、冰雪运动、冰雪赛事、冰雪游乐、冰雪演艺、冰雪度假等冰雪旅游产品，统筹设计特色冰雪旅游线路，打造冰雪旅游度假胜地。市人民政府和沿江区、县人民政府应当依托独特冰雪旅游资源，借助哈尔滨旅游品牌优势，搭建经济发展平台，开展冰雪经贸等活动，把冰雪经济作为本市经济发展新增长点。
两项义务分句核对
-/
def check_f97717d27600_12 : Rule :=
  ⟨⟨"市人民政府和沿江区、县人民政府", .must, "利用沿江冰雪资源，发展冰雪观赏、冰雪节庆、冰雪运动、冰雪赛事、冰雪游乐、冰雪演艺、冰雪度假等冰雪旅游产品，统筹设计特色冰雪旅游线路，打造冰雪旅游度假胜地"⟩, ⟨"市人民政府和沿江区、县人民政府", .must, "依托独特冰雪旅游资源，借助哈尔滨旅游品牌优势，搭建经济发展平台，开展冰雪经贸等活动，把冰雪经济作为本市经济发展新增长点"⟩⟩
theorem rule_f97717d27600_12 (e : Evidence) :
    review check_f97717d27600_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f97717d27600_12.first = .yes ∧ e.happened true check_f97717d27600_12.first = desired .must) ∧
      (e.applies false check_f97717d27600_12.second = .yes ∧ e.happened false check_f97717d27600_12.second = desired .must) :=
  both_iff check_f97717d27600_12 e
example : tests check_f97717d27600_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第十条（节选）　市和区县（市）人民政府应当拓宽民间投资领域，引导民营企业参与政府和社会资本合作，不得对民营企业设置不平等的条件。
先义务后禁止分句核对
-/
def check_afde33c0db01_10 : Rule :=
  ⟨⟨"市和区县（市）人民政府", .must, "拓宽民间投资领域，引导民营企业参与政府和社会资本合作"⟩, ⟨"市和区县（市）人民政府", .mustNot, "对民营企业设置不平等的条件"⟩⟩
theorem rule_afde33c0db01_10 (e : Evidence) :
    review check_afde33c0db01_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_afde33c0db01_10.first = .yes ∧ e.happened true check_afde33c0db01_10.first = desired .must) ∧
      (e.applies false check_afde33c0db01_10.second = .yes ∧ e.happened false check_afde33c0db01_10.second = desired .mustNot) :=
  both_iff check_afde33c0db01_10 e
example : tests check_afde33c0db01_10 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第十一条（节选）　市、区县（市）人民政府应当将推进生活垃圾源头减量、全程分类、资源化利用、无害化处理，作为编制国民经济和社会发展规划的重要内容。市、县（市）商务、生态环境、市容环卫等部门应当按照职责，会同自然资源和规划部门将生活垃圾分类管理纳入城乡固体废物分类治理专项规划。
两项义务分句核对
-/
def check_c24cfc0948b1_11 : Rule :=
  ⟨⟨"市、区县（市）人民政府", .must, "将推进生活垃圾源头减量、全程分类、资源化利用、无害化处理，作为编制国民经济和社会发展规划的重要内容"⟩, ⟨"市、县（市）商务、生态环境、市容环卫等部门", .must, "按照职责，会同自然资源和规划部门将生活垃圾分类管理纳入城乡固体废物分类治理专项规划"⟩⟩
theorem rule_c24cfc0948b1_11 (e : Evidence) :
    review check_c24cfc0948b1_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c24cfc0948b1_11.first = .yes ∧ e.happened true check_c24cfc0948b1_11.first = desired .must) ∧
      (e.applies false check_c24cfc0948b1_11.second = .yes ∧ e.happened false check_c24cfc0948b1_11.second = desired .must) :=
  both_iff check_c24cfc0948b1_11 e
example : tests check_c24cfc0948b1_11 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
