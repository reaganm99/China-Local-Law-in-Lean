import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第十七条（节选）　承办单位办理代表建议、批评和意见，应当建立由主要领导负总责、分管领导具体负责的领导责任制，建立和健全工作机制，加强工作保障，强化工作考核，注重办理落实。
核对同一事项的多项行动记录
-/
def check_4dde4c1cf394_17 : Rule :=
  ⟨"承办单位办理代表建议、批评和意见，应当", ["建立由主要领导负总责、分管领导具体负责的领导责任制", "建立和健全工作机制", "加强工作保障", "强化工作考核", "注重办理落实"]⟩
theorem rule_4dde4c1cf394_17 (e : Evidence) :
    (review check_4dde4c1cf394_17 e = .supported ↔
      check_4dde4c1cf394_17.actions ≠ [] ∧ e.scope check_4dde4c1cf394_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4dde4c1cf394_17.actions, e.action s = .yes) ∧
    (review check_4dde4c1cf394_17 e = .gap ↔
      check_4dde4c1cf394_17.actions ≠ [] ∧ e.scope check_4dde4c1cf394_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4dde4c1cf394_17.actions, e.action s = .no) :=
  outcomes check_4dde4c1cf394_17 e
example : tests check_4dde4c1cf394_17 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第四十一条（节选）　政务服务中心应当设立综合服务窗口，实行统一收件、分类办理、统一出件。
核对同一事项的多项行动记录
-/
def check_f5a18c8da102_41 : Rule :=
  ⟨"政务服务中心应当", ["设立综合服务窗口", "实行统一收件、分类办理、统一出件"]⟩
theorem rule_f5a18c8da102_41 (e : Evidence) :
    (review check_f5a18c8da102_41 e = .supported ↔
      check_f5a18c8da102_41.actions ≠ [] ∧ e.scope check_f5a18c8da102_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f5a18c8da102_41.actions, e.action s = .yes) ∧
    (review check_f5a18c8da102_41 e = .gap ↔
      check_f5a18c8da102_41.actions ≠ [] ∧ e.scope check_f5a18c8da102_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f5a18c8da102_41.actions, e.action s = .no) :=
  outcomes check_f5a18c8da102_41 e
example : tests check_f5a18c8da102_41 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第五条（节选）　各级国家机关、公立非营利机构和人民团体，应当增强开放意识，推进改革创新，提高开放能力，制定和实施本地、本单位扩大开放的目标与措施，促进本市全方位、宽领域、多层次开放。
核对同一事项的多项行动记录
-/
def check_6021afe05ab6_5 : Rule :=
  ⟨"各级国家机关、公立非营利机构和人民团体，应当", ["增强开放意识", "推进改革创新", "提高开放能力", "制定和实施本地、本单位扩大开放的目标与措施", "促进本市全方位、宽领域、多层次开放"]⟩
theorem rule_6021afe05ab6_5 (e : Evidence) :
    (review check_6021afe05ab6_5 e = .supported ↔
      check_6021afe05ab6_5.actions ≠ [] ∧ e.scope check_6021afe05ab6_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6021afe05ab6_5.actions, e.action s = .yes) ∧
    (review check_6021afe05ab6_5 e = .gap ↔
      check_6021afe05ab6_5.actions ≠ [] ∧ e.scope check_6021afe05ab6_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6021afe05ab6_5.actions, e.action s = .no) :=
  outcomes check_6021afe05ab6_5 e
example : tests check_6021afe05ab6_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第三条（节选）　养老服务应当坚持中国共产党的领导，坚持以人民为中心，坚持政府主导、社会参与、家庭尽责，坚持统筹发展、保障基本、市场运作、普惠多样。
核对同一事项的多项行动记录
-/
def check_d1e863f783fb_3 : Rule :=
  ⟨"养老服务应当", ["坚持中国共产党的领导", "坚持以人民为中心", "坚持政府主导、社会参与、家庭尽责", "坚持统筹发展、保障基本、市场运作、普惠多样"]⟩
theorem rule_d1e863f783fb_3 (e : Evidence) :
    (review check_d1e863f783fb_3 e = .supported ↔
      check_d1e863f783fb_3.actions ≠ [] ∧ e.scope check_d1e863f783fb_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d1e863f783fb_3.actions, e.action s = .yes) ∧
    (review check_d1e863f783fb_3 e = .gap ↔
      check_d1e863f783fb_3.actions ≠ [] ∧ e.scope check_d1e863f783fb_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d1e863f783fb_3.actions, e.action s = .no) :=
  outcomes check_d1e863f783fb_3 e
example : tests check_d1e863f783fb_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82
原文节选
第八条（节选）　人大街道工委应当建立健全会议制度、代表活动制度、代表联系选民制度等，推动人大街道工委工作的制度化和规范化建设。
核对同一事项的多项行动记录
-/
def check_678f18e02841_8 : Rule :=
  ⟨"人大街道工委应当", ["建立健全会议制度、代表活动制度、代表联系选民制度等", "推动人大街道工委工作的制度化和规范化建设"]⟩
theorem rule_678f18e02841_8 (e : Evidence) :
    (review check_678f18e02841_8 e = .supported ↔
      check_678f18e02841_8.actions ≠ [] ∧ e.scope check_678f18e02841_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_678f18e02841_8.actions, e.action s = .yes) ∧
    (review check_678f18e02841_8 e = .gap ↔
      check_678f18e02841_8.actions ≠ [] ∧ e.scope check_678f18e02841_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_678f18e02841_8.actions, e.action s = .no) :=
  outcomes check_678f18e02841_8 e
example : tests check_678f18e02841_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第六条（节选）　人大常委会行使监督职权，应当坚持和发展全过程人民民主，尊重和保障人权，维护和促进社会公平正义。
核对同一事项的多项行动记录
-/
def check_5da8a2c44507_6 : Rule :=
  ⟨"人大常委会行使监督职权，应当", ["坚持和发展全过程人民民主", "尊重和保障人权", "维护和促进社会公平正义"]⟩
theorem rule_5da8a2c44507_6 (e : Evidence) :
    (review check_5da8a2c44507_6 e = .supported ↔
      check_5da8a2c44507_6.actions ≠ [] ∧ e.scope check_5da8a2c44507_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5da8a2c44507_6.actions, e.action s = .yes) ∧
    (review check_5da8a2c44507_6 e = .gap ↔
      check_5da8a2c44507_6.actions ≠ [] ∧ e.scope check_5da8a2c44507_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5da8a2c44507_6.actions, e.action s = .no) :=
  outcomes check_5da8a2c44507_6 e
example : tests check_5da8a2c44507_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第三条（节选）　职业教育必须坚持中国共产党的领导，坚持社会主义办学方向，贯彻国家的教育方针，坚持立德树人、德技并修，坚持产教融合、校企合作，坚持面向市场、促进就业，坚持面向实践、强化能力，坚持面向人人、因材施教。
核对同一事项的多项行动记录
-/
def check_7886f47ea6fe_3 : Rule :=
  ⟨"职业教育必须", ["坚持中国共产党的领导", "坚持社会主义办学方向", "贯彻国家的教育方针", "坚持立德树人、德技并修", "坚持产教融合、校企合作", "坚持面向市场、促进就业", "坚持面向实践、强化能力", "坚持面向人人、因材施教"]⟩
theorem rule_7886f47ea6fe_3 (e : Evidence) :
    (review check_7886f47ea6fe_3 e = .supported ↔
      check_7886f47ea6fe_3.actions ≠ [] ∧ e.scope check_7886f47ea6fe_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7886f47ea6fe_3.actions, e.action s = .yes) ∧
    (review check_7886f47ea6fe_3 e = .gap ↔
      check_7886f47ea6fe_3.actions ≠ [] ∧ e.scope check_7886f47ea6fe_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7886f47ea6fe_3.actions, e.action s = .no) :=
  outcomes check_7886f47ea6fe_3 e
example : tests check_7886f47ea6fe_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第十四条（节选）　经济信息、数据等部门应当支持和指导企业、工业设计机构加强人工智能、云计算、大数据、物联网、数字孪生等现代技术手段在工业设计中的应用，提升设计质量和效率。
核对同一事项的多项行动记录
-/
def check_0603ba94536e_14 : Rule :=
  ⟨"经济信息、数据等部门应当", ["支持和指导企业、工业设计机构加强人工智能、云计算、大数据、物联网、数字孪生等现代技术手段在工业设计中的应用", "提升设计质量和效率"]⟩
theorem rule_0603ba94536e_14 (e : Evidence) :
    (review check_0603ba94536e_14 e = .supported ↔
      check_0603ba94536e_14.actions ≠ [] ∧ e.scope check_0603ba94536e_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0603ba94536e_14.actions, e.action s = .yes) ∧
    (review check_0603ba94536e_14 e = .gap ↔
      check_0603ba94536e_14.actions ≠ [] ∧ e.scope check_0603ba94536e_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0603ba94536e_14.actions, e.action s = .no) :=
  outcomes check_0603ba94536e_14 e
example : tests check_0603ba94536e_14 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府主导、社会协同、公众参与的原则，建立健全法治与德治、培育与治理、自律与他律相结合的长效工作机制。
核对同一事项的多项行动记录
-/
def check_5d1e7e210deb_3 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持党委领导、政府主导、社会协同、公众参与的原则", "建立健全法治与德治、培育与治理、自律与他律相结合的长效工作机制"]⟩
theorem rule_5d1e7e210deb_3 (e : Evidence) :
    (review check_5d1e7e210deb_3 e = .supported ↔
      check_5d1e7e210deb_3.actions ≠ [] ∧ e.scope check_5d1e7e210deb_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5d1e7e210deb_3.actions, e.action s = .yes) ∧
    (review check_5d1e7e210deb_3 e = .gap ↔
      check_5d1e7e210deb_3.actions ≠ [] ∧ e.scope check_5d1e7e210deb_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5d1e7e210deb_3.actions, e.action s = .no) :=
  outcomes check_5d1e7e210deb_3 e
example : tests check_5d1e7e210deb_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第四条（节选）　文明行为促进工作应当弘扬红岩精神、三峡移民精神等优秀文化，传承坚韧顽强、开放包容等优秀品质，维护重庆文明形象。
核对同一事项的多项行动记录
-/
def check_5d1e7e210deb_4 : Rule :=
  ⟨"文明行为促进工作应当", ["弘扬红岩精神、三峡移民精神等优秀文化", "传承坚韧顽强、开放包容等优秀品质", "维护重庆文明形象"]⟩
theorem rule_5d1e7e210deb_4 (e : Evidence) :
    (review check_5d1e7e210deb_4 e = .supported ↔
      check_5d1e7e210deb_4.actions ≠ [] ∧ e.scope check_5d1e7e210deb_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5d1e7e210deb_4.actions, e.action s = .yes) ∧
    (review check_5d1e7e210deb_4 e = .gap ↔
      check_5d1e7e210deb_4.actions ≠ [] ∧ e.scope check_5d1e7e210deb_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5d1e7e210deb_4.actions, e.action s = .no) :=
  outcomes check_5d1e7e210deb_4 e
example : tests check_5d1e7e210deb_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第二条（节选）　残疾人应当遵守法律、法规，履行应尽的义务，遵守公共秩序，尊重社会公德。
核对同一事项的多项行动记录
-/
def check_f2bf49c1e2d0_2 : Rule :=
  ⟨"残疾人应当", ["遵守法律、法规", "履行应尽的义务", "遵守公共秩序", "尊重社会公德"]⟩
theorem rule_f2bf49c1e2d0_2 (e : Evidence) :
    (review check_f2bf49c1e2d0_2 e = .supported ↔
      check_f2bf49c1e2d0_2.actions ≠ [] ∧ e.scope check_f2bf49c1e2d0_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f2bf49c1e2d0_2.actions, e.action s = .yes) ∧
    (review check_f2bf49c1e2d0_2 e = .gap ↔
      check_f2bf49c1e2d0_2.actions ≠ [] ∧ e.scope check_f2bf49c1e2d0_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f2bf49c1e2d0_2.actions, e.action s = .no) :=
  outcomes check_f2bf49c1e2d0_2 e
example : tests check_f2bf49c1e2d0_2 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第六十五条（节选）　有关部门应当建立创新容错机制，鼓励科学技术人员自由探索、勇于承担风险，营造鼓励创新、宽容失败的良好氛围。
核对同一事项的多项行动记录
-/
def check_5d8cb914bc4c_65 : Rule :=
  ⟨"有关部门应当", ["建立创新容错机制", "鼓励科学技术人员自由探索、勇于承担风险", "营造鼓励创新、宽容失败的良好氛围"]⟩
theorem rule_5d8cb914bc4c_65 (e : Evidence) :
    (review check_5d8cb914bc4c_65 e = .supported ↔
      check_5d8cb914bc4c_65.actions ≠ [] ∧ e.scope check_5d8cb914bc4c_65.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5d8cb914bc4c_65.actions, e.action s = .yes) ∧
    (review check_5d8cb914bc4c_65 e = .gap ↔
      check_5d8cb914bc4c_65.actions ≠ [] ∧ e.scope check_5d8cb914bc4c_65.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5d8cb914bc4c_65.actions, e.action s = .no) :=
  outcomes check_5d8cb914bc4c_65 e
example : tests check_5d8cb914bc4c_65 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
