import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第二十五条（节选）　自贸试验区应当建立与国际国内贸易发展需求相适应的监管模式，优化贸易监管和许可要求，实行高标准的货物贸易和服务贸易便利化自由化，推动贸易转型升级。
核对同一事项的多项行动记录
-/
def check_3add263d9e0c_25 : Rule :=
  ⟨"自贸试验区应当", ["建立与国际国内贸易发展需求相适应的监管模式", "优化贸易监管和许可要求", "实行高标准的货物贸易和服务贸易便利化自由化", "推动贸易转型升级"]⟩
theorem rule_3add263d9e0c_25 (e : Evidence) :
    (review check_3add263d9e0c_25 e = .supported ↔
      check_3add263d9e0c_25.actions ≠ [] ∧ e.scope check_3add263d9e0c_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3add263d9e0c_25.actions, e.action s = .yes) ∧
    (review check_3add263d9e0c_25 e = .gap ↔
      check_3add263d9e0c_25.actions ≠ [] ∧ e.scope check_3add263d9e0c_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3add263d9e0c_25.actions, e.action s = .no) :=
  outcomes check_3add263d9e0c_25 e
example : tests check_3add263d9e0c_25 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第四条（节选）　开展乡村振兴促进工作，应当坚持中国共产党的领导，坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持城乡融合发展，坚持因地制宜、规划先行、循序渐进。
核对同一事项的多项行动记录
-/
def check_5137605e8517_4 : Rule :=
  ⟨"开展乡村振兴促进工作，应当", ["坚持中国共产党的领导", "坚持农业农村优先发展", "坚持农民主体地位", "坚持人与自然和谐共生", "坚持改革创新", "坚持城乡融合发展", "坚持因地制宜、规划先行、循序渐进"]⟩
theorem rule_5137605e8517_4 (e : Evidence) :
    (review check_5137605e8517_4 e = .supported ↔
      check_5137605e8517_4.actions ≠ [] ∧ e.scope check_5137605e8517_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5137605e8517_4.actions, e.action s = .yes) ∧
    (review check_5137605e8517_4 e = .gap ↔
      check_5137605e8517_4.actions ≠ [] ∧ e.scope check_5137605e8517_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5137605e8517_4.actions, e.action s = .no) :=
  outcomes check_5137605e8517_4 e
example : tests check_5137605e8517_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第二十条（节选）　本省在境外设立的投资促进机构应当加强与跨国公司、企业海外办事机构和海外华侨华人社团的交流对接，加强与地方各级人民政府、有关部门以及开发区、综合保税区、国际合作园区等开放平台的联动，共同做好外商投资项目引进工作。
核对同一事项的多项行动记录
-/
def check_1c670f310d5c_20 : Rule :=
  ⟨"本省在境外设立的投资促进机构应当", ["加强与跨国公司、企业海外办事机构和海外华侨华人社团的交流对接", "加强与地方各级人民政府、有关部门以及开发区、综合保税区、国际合作园区等开放平台的联动", "共同做好外商投资项目引进工作"]⟩
theorem rule_1c670f310d5c_20 (e : Evidence) :
    (review check_1c670f310d5c_20 e = .supported ↔
      check_1c670f310d5c_20.actions ≠ [] ∧ e.scope check_1c670f310d5c_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1c670f310d5c_20.actions, e.action s = .yes) ∧
    (review check_1c670f310d5c_20 e = .gap ↔
      check_1c670f310d5c_20.actions ≠ [] ∧ e.scope check_1c670f310d5c_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1c670f310d5c_20.actions, e.action s = .no) :=
  outcomes check_1c670f310d5c_20 e
example : tests check_1c670f310d5c_20 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第三十七条（节选）　对依照《中华人民共和国中外合资经营企业法》《中华人民共和国外资企业法》《中华人民共和国中外合作经营企业法》设立并保留原企业组织形式的外商投资企业，商务、市场监督管理等部门应当优化服务，指导其依法平稳完成组织形式、组织机构等转型过渡。
核对同一事项的多项行动记录
-/
def check_1c670f310d5c_37 : Rule :=
  ⟨"对依照《中华人民共和国中外合资经营企业法》《中华人民共和国外资企业法》《中华人民共和国中外合作经营企业法》设立并保留原企业组织形式的外商投资企业，商务、市场监督管理等部门应当", ["优化服务", "指导其依法平稳完成组织形式、组织机构等转型过渡"]⟩
theorem rule_1c670f310d5c_37 (e : Evidence) :
    (review check_1c670f310d5c_37 e = .supported ↔
      check_1c670f310d5c_37.actions ≠ [] ∧ e.scope check_1c670f310d5c_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1c670f310d5c_37.actions, e.action s = .yes) ∧
    (review check_1c670f310d5c_37 e = .gap ↔
      check_1c670f310d5c_37.actions ≠ [] ∧ e.scope check_1c670f310d5c_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1c670f310d5c_37.actions, e.action s = .no) :=
  outcomes check_1c670f310d5c_37 e
example : tests check_1c670f310d5c_37 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第二十四条（节选）　对利用财政性资金设立的具有市场应用前景、产业目标明确的科技项目，政府有关部门、管理机构应当发挥企业在研究开发方向选择、项目实施和成果应用中的主导作用，鼓励企业与研究开发机构、高等学校及其他组织共同实施。
核对同一事项的多项行动记录
-/
def check_dffa907e08c8_24 : Rule :=
  ⟨"对利用财政性资金设立的具有市场应用前景、产业目标明确的科技项目，政府有关部门、管理机构应当", ["发挥企业在研究开发方向选择、项目实施和成果应用中的主导作用", "鼓励企业与研究开发机构、高等学校及其他组织共同实施"]⟩
theorem rule_dffa907e08c8_24 (e : Evidence) :
    (review check_dffa907e08c8_24 e = .supported ↔
      check_dffa907e08c8_24.actions ≠ [] ∧ e.scope check_dffa907e08c8_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dffa907e08c8_24.actions, e.action s = .yes) ∧
    (review check_dffa907e08c8_24 e = .gap ↔
      check_dffa907e08c8_24.actions ≠ [] ∧ e.scope check_dffa907e08c8_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dffa907e08c8_24.actions, e.action s = .no) :=
  outcomes check_dffa907e08c8_24 e
example : tests check_dffa907e08c8_24 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第十条（节选）　地方各级人民政府、有关部门、街道办事处、村民委员会、居民委员会和新闻媒体，应当加强土壤污染防治宣传教育和科学普及，增强公众土壤污染防治意识，引导公众依法参与土壤污染防治工作。
核对同一事项的多项行动记录
-/
def check_0a2b1f5bf235_10 : Rule :=
  ⟨"地方各级人民政府、有关部门、街道办事处、村民委员会、居民委员会和新闻媒体，应当", ["加强土壤污染防治宣传教育和科学普及", "增强公众土壤污染防治意识", "引导公众依法参与土壤污染防治工作"]⟩
theorem rule_0a2b1f5bf235_10 (e : Evidence) :
    (review check_0a2b1f5bf235_10 e = .supported ↔
      check_0a2b1f5bf235_10.actions ≠ [] ∧ e.scope check_0a2b1f5bf235_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0a2b1f5bf235_10.actions, e.action s = .yes) ∧
    (review check_0a2b1f5bf235_10 e = .gap ↔
      check_0a2b1f5bf235_10.actions ≠ [] ∧ e.scope check_0a2b1f5bf235_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0a2b1f5bf235_10.actions, e.action s = .no) :=
  outcomes check_0a2b1f5bf235_10 e
example : tests check_0a2b1f5bf235_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第二十二条（节选）　水行政、住房城乡建设、自然资源、生态环境、交通运输等主管部门应当建立会商机制，加强地下工程建设的管理，防止地下工程建设破坏地下水水源涵养和补给。
核对同一事项的多项行动记录
-/
def check_3aa230e66e8c_22 : Rule :=
  ⟨"水行政、住房城乡建设、自然资源、生态环境、交通运输等主管部门应当", ["建立会商机制", "加强地下工程建设的管理", "防止地下工程建设破坏地下水水源涵养和补给"]⟩
theorem rule_3aa230e66e8c_22 (e : Evidence) :
    (review check_3aa230e66e8c_22 e = .supported ↔
      check_3aa230e66e8c_22.actions ≠ [] ∧ e.scope check_3aa230e66e8c_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3aa230e66e8c_22.actions, e.action s = .yes) ∧
    (review check_3aa230e66e8c_22 e = .gap ↔
      check_3aa230e66e8c_22.actions ≠ [] ∧ e.scope check_3aa230e66e8c_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3aa230e66e8c_22.actions, e.action s = .no) :=
  outcomes check_3aa230e66e8c_22 e
example : tests check_3aa230e66e8c_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第四十一条（节选）　通信管理部门应当依法加强对网站、移动应用程序等备案事项的审查，规范金融机构、地方金融组织网站、移动应用程序管理。
核对同一事项的多项行动记录
-/
def check_76758f2bcbd7_41 : Rule :=
  ⟨"通信管理部门应当", ["依法加强对网站、移动应用程序等备案事项的审查", "规范金融机构、地方金融组织网站、移动应用程序管理"]⟩
theorem rule_76758f2bcbd7_41 (e : Evidence) :
    (review check_76758f2bcbd7_41 e = .supported ↔
      check_76758f2bcbd7_41.actions ≠ [] ∧ e.scope check_76758f2bcbd7_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_76758f2bcbd7_41.actions, e.action s = .yes) ∧
    (review check_76758f2bcbd7_41 e = .gap ↔
      check_76758f2bcbd7_41.actions ≠ [] ∧ e.scope check_76758f2bcbd7_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_76758f2bcbd7_41.actions, e.action s = .no) :=
  outcomes check_76758f2bcbd7_41 e
example : tests check_76758f2bcbd7_41 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第四十五条（节选）　城乡规划主管部门在审批变更规划许可前应当采取公示、听证会、座谈会等形式，听取利害关系人的意见。
核对同一事项的多项行动记录
-/
def check_29cc7912d1b1_45 : Rule :=
  ⟨"城乡规划主管部门在审批变更规划许可前应当", ["采取公示、听证会、座谈会等形式", "听取利害关系人的意见"]⟩
theorem rule_29cc7912d1b1_45 (e : Evidence) :
    (review check_29cc7912d1b1_45 e = .supported ↔
      check_29cc7912d1b1_45.actions ≠ [] ∧ e.scope check_29cc7912d1b1_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_29cc7912d1b1_45.actions, e.action s = .yes) ∧
    (review check_29cc7912d1b1_45 e = .gap ↔
      check_29cc7912d1b1_45.actions ≠ [] ∧ e.scope check_29cc7912d1b1_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_29cc7912d1b1_45.actions, e.action s = .no) :=
  outcomes check_29cc7912d1b1_45 e
example : tests check_29cc7912d1b1_45 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第三条（节选）　市容环卫管理工作应当坚持以人民为中心，遵循统一领导、分级管理、公众参与、社会监督的原则。
核对同一事项的多项行动记录
-/
def check_1761c1f1f33c_3 : Rule :=
  ⟨"市容环卫管理工作应当", ["坚持以人民为中心", "遵循统一领导、分级管理、公众参与、社会监督的原则"]⟩
theorem rule_1761c1f1f33c_3 (e : Evidence) :
    (review check_1761c1f1f33c_3 e = .supported ↔
      check_1761c1f1f33c_3.actions ≠ [] ∧ e.scope check_1761c1f1f33c_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1761c1f1f33c_3.actions, e.action s = .yes) ∧
    (review check_1761c1f1f33c_3 e = .gap ↔
      check_1761c1f1f33c_3.actions ≠ [] ∧ e.scope check_1761c1f1f33c_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1761c1f1f33c_3.actions, e.action s = .no) :=
  outcomes check_1761c1f1f33c_3 e
example : tests check_1761c1f1f33c_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第四条（节选）　家庭教育应当坚持立德树人，践行社会主义核心价值观，弘扬中华优秀传统文化，传承和培育良好家风，促进未成年人德智体美劳全面发展。
核对同一事项的多项行动记录
-/
def check_fe8beeab724c_4 : Rule :=
  ⟨"家庭教育应当", ["坚持立德树人", "践行社会主义核心价值观", "弘扬中华优秀传统文化", "传承和培育良好家风", "促进未成年人德智体美劳全面发展"]⟩
theorem rule_fe8beeab724c_4 (e : Evidence) :
    (review check_fe8beeab724c_4 e = .supported ↔
      check_fe8beeab724c_4.actions ≠ [] ∧ e.scope check_fe8beeab724c_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fe8beeab724c_4.actions, e.action s = .yes) ∧
    (review check_fe8beeab724c_4 e = .gap ↔
      check_fe8beeab724c_4.actions ≠ [] ∧ e.scope check_fe8beeab724c_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fe8beeab724c_4.actions, e.action s = .no) :=
  outcomes check_fe8beeab724c_4 e
example : tests check_fe8beeab724c_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第三条（节选）　开发、利用、节约、保护水资源，应当全面规划、统筹兼顾、标本兼治、综合利用、讲求效益，发挥水资源的多种功能，协调好生活、生产经营和生态环境用水。
核对同一事项的多项行动记录
-/
def check_2ec49ccdef84_3 : Rule :=
  ⟨"开发、利用、节约、保护水资源，应当", ["全面规划、统筹兼顾、标本兼治、综合利用、讲求效益", "发挥水资源的多种功能", "协调好生活、生产经营和生态环境用水"]⟩
theorem rule_2ec49ccdef84_3 (e : Evidence) :
    (review check_2ec49ccdef84_3 e = .supported ↔
      check_2ec49ccdef84_3.actions ≠ [] ∧ e.scope check_2ec49ccdef84_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2ec49ccdef84_3.actions, e.action s = .yes) ∧
    (review check_2ec49ccdef84_3 e = .gap ↔
      check_2ec49ccdef84_3.actions ≠ [] ∧ e.scope check_2ec49ccdef84_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2ec49ccdef84_3.actions, e.action s = .no) :=
  outcomes check_2ec49ccdef84_3 e
example : tests check_2ec49ccdef84_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第三条（节选）　安全风险管理应当坚持安全第一、预防为主、综合治理，实行全面辨识、科学评估、分级管控。
核对同一事项的多项行动记录
-/
def check_b926d136596c_3 : Rule :=
  ⟨"安全风险管理应当", ["坚持安全第一、预防为主、综合治理", "实行全面辨识、科学评估、分级管控"]⟩
theorem rule_b926d136596c_3 (e : Evidence) :
    (review check_b926d136596c_3 e = .supported ↔
      check_b926d136596c_3.actions ≠ [] ∧ e.scope check_b926d136596c_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b926d136596c_3.actions, e.action s = .yes) ∧
    (review check_b926d136596c_3 e = .gap ↔
      check_b926d136596c_3.actions ≠ [] ∧ e.scope check_b926d136596c_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b926d136596c_3.actions, e.action s = .no) :=
  outcomes check_b926d136596c_3 e
example : tests check_b926d136596c_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第三条（节选）　生态环境保护工作应当坚持中国共产党的领导，贯彻习近平生态文明思想，遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
核对同一事项的多项行动记录
-/
def check_494db03361b4_3 : Rule :=
  ⟨"生态环境保护工作应当", ["坚持中国共产党的领导", "贯彻习近平生态文明思想", "遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"]⟩
theorem rule_494db03361b4_3 (e : Evidence) :
    (review check_494db03361b4_3 e = .supported ↔
      check_494db03361b4_3.actions ≠ [] ∧ e.scope check_494db03361b4_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_494db03361b4_3.actions, e.action s = .yes) ∧
    (review check_494db03361b4_3 e = .gap ↔
      check_494db03361b4_3.actions ≠ [] ∧ e.scope check_494db03361b4_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_494db03361b4_3.actions, e.action s = .no) :=
  outcomes check_494db03361b4_3 e
example : tests check_494db03361b4_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第五十条（节选）　本省环境污染防治应当坚持重点攻坚、协同治理，增强污染防治工作的系统性、整体性、协同性。
核对同一事项的多项行动记录
-/
def check_494db03361b4_50 : Rule :=
  ⟨"本省环境污染防治应当", ["坚持重点攻坚、协同治理", "增强污染防治工作的系统性、整体性、协同性"]⟩
theorem rule_494db03361b4_50 (e : Evidence) :
    (review check_494db03361b4_50 e = .supported ↔
      check_494db03361b4_50.actions ≠ [] ∧ e.scope check_494db03361b4_50.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_494db03361b4_50.actions, e.action s = .yes) ∧
    (review check_494db03361b4_50 e = .gap ↔
      check_494db03361b4_50.actions ≠ [] ∧ e.scope check_494db03361b4_50.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_494db03361b4_50.actions, e.action s = .no) :=
  outcomes check_494db03361b4_50 e
example : tests check_494db03361b4_50 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第十九条（节选）　高等学校、科研院所应当加强对科技创新成果的管理与服务，建立完善职务科技成果披露制度。
核对同一事项的多项行动记录
-/
def check_62f02681b3e1_19 : Rule :=
  ⟨"高等学校、科研院所应当", ["加强对科技创新成果的管理与服务", "建立完善职务科技成果披露制度"]⟩
theorem rule_62f02681b3e1_19 (e : Evidence) :
    (review check_62f02681b3e1_19 e = .supported ↔
      check_62f02681b3e1_19.actions ≠ [] ∧ e.scope check_62f02681b3e1_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_62f02681b3e1_19.actions, e.action s = .yes) ∧
    (review check_62f02681b3e1_19 e = .gap ↔
      check_62f02681b3e1_19.actions ≠ [] ∧ e.scope check_62f02681b3e1_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_62f02681b3e1_19.actions, e.action s = .no) :=
  outcomes check_62f02681b3e1_19 e
example : tests check_62f02681b3e1_19 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第七条（节选）　社会信用体系建设应当注重发挥行业协会商会以及其他社会组织的作用，鼓励、引导社会力量参与信用管理、服务和监督。
核对同一事项的多项行动记录
-/
def check_1e7b9c7ee0a1_7 : Rule :=
  ⟨"社会信用体系建设应当", ["注重发挥行业协会商会以及其他社会组织的作用", "鼓励、引导社会力量参与信用管理、服务和监督"]⟩
theorem rule_1e7b9c7ee0a1_7 (e : Evidence) :
    (review check_1e7b9c7ee0a1_7 e = .supported ↔
      check_1e7b9c7ee0a1_7.actions ≠ [] ∧ e.scope check_1e7b9c7ee0a1_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1e7b9c7ee0a1_7.actions, e.action s = .yes) ∧
    (review check_1e7b9c7ee0a1_7 e = .gap ↔
      check_1e7b9c7ee0a1_7.actions ≠ [] ∧ e.scope check_1e7b9c7ee0a1_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1e7b9c7ee0a1_7.actions, e.action s = .no) :=
  outcomes check_1e7b9c7ee0a1_7 e
example : tests check_1e7b9c7ee0a1_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第四十条（节选）　依法公开自然人的个人信息，应当进行脱敏处理，并采取安全保护措施。
核对同一事项的多项行动记录
-/
def check_1e7b9c7ee0a1_40 : Rule :=
  ⟨"依法公开自然人的个人信息，应当", ["进行脱敏处理", "并采取安全保护措施"]⟩
theorem rule_1e7b9c7ee0a1_40 (e : Evidence) :
    (review check_1e7b9c7ee0a1_40 e = .supported ↔
      check_1e7b9c7ee0a1_40.actions ≠ [] ∧ e.scope check_1e7b9c7ee0a1_40.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1e7b9c7ee0a1_40.actions, e.action s = .yes) ∧
    (review check_1e7b9c7ee0a1_40 e = .gap ↔
      check_1e7b9c7ee0a1_40.actions ≠ [] ∧ e.scope check_1e7b9c7ee0a1_40.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1e7b9c7ee0a1_40.actions, e.action s = .no) :=
  outcomes check_1e7b9c7ee0a1_40 e
example : tests check_1e7b9c7ee0a1_40 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第三条（节选）　社会科学普及应当坚持以马克思主义为指导，贯彻中国共产党的路线、方针、政策，培育和践行社会主义核心价值观。
核对同一事项的多项行动记录
-/
def check_7c737ddaa256_3 : Rule :=
  ⟨"社会科学普及应当", ["坚持以马克思主义为指导", "贯彻中国共产党的路线、方针、政策", "培育和践行社会主义核心价值观"]⟩
theorem rule_7c737ddaa256_3 (e : Evidence) :
    (review check_7c737ddaa256_3 e = .supported ↔
      check_7c737ddaa256_3.actions ≠ [] ∧ e.scope check_7c737ddaa256_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7c737ddaa256_3.actions, e.action s = .yes) ∧
    (review check_7c737ddaa256_3 e = .gap ↔
      check_7c737ddaa256_3.actions ≠ [] ∧ e.scope check_7c737ddaa256_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7c737ddaa256_3.actions, e.action s = .no) :=
  outcomes check_7c737ddaa256_3 e
example : tests check_7c737ddaa256_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第五条（节选）　县级以上地方红十字会应当依法完善内部治理结构，建立科学、规范、透明的管理机制，提高社会公信力。
核对同一事项的多项行动记录
-/
def check_b65dfe32da79_5 : Rule :=
  ⟨"县级以上地方红十字会应当", ["依法完善内部治理结构", "建立科学、规范、透明的管理机制", "提高社会公信力"]⟩
theorem rule_b65dfe32da79_5 (e : Evidence) :
    (review check_b65dfe32da79_5 e = .supported ↔
      check_b65dfe32da79_5.actions ≠ [] ∧ e.scope check_b65dfe32da79_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b65dfe32da79_5.actions, e.action s = .yes) ∧
    (review check_b65dfe32da79_5 e = .gap ↔
      check_b65dfe32da79_5.actions ≠ [] ∧ e.scope check_b65dfe32da79_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b65dfe32da79_5.actions, e.action s = .no) :=
  outcomes check_b65dfe32da79_5 e
example : tests check_b65dfe32da79_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第四十六条（节选）　获评爱国主义教育基地和其他基地的红色资源管理单位应当发挥示范带动作用，深入开展教育实践活动，提高红色资源的吸引力、影响力。
核对同一事项的多项行动记录
-/
def check_0b778cd6cc46_46 : Rule :=
  ⟨"获评爱国主义教育基地和其他基地的红色资源管理单位应当", ["发挥示范带动作用", "深入开展教育实践活动", "提高红色资源的吸引力、影响力"]⟩
theorem rule_0b778cd6cc46_46 (e : Evidence) :
    (review check_0b778cd6cc46_46 e = .supported ↔
      check_0b778cd6cc46_46.actions ≠ [] ∧ e.scope check_0b778cd6cc46_46.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0b778cd6cc46_46.actions, e.action s = .yes) ∧
    (review check_0b778cd6cc46_46 e = .gap ↔
      check_0b778cd6cc46_46.actions ≠ [] ∧ e.scope check_0b778cd6cc46_46.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0b778cd6cc46_46.actions, e.action s = .no) :=
  outcomes check_0b778cd6cc46_46 e
example : tests check_0b778cd6cc46_46 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第三十五条（节选）　绿色建筑发展应当坚持因地制宜、被动优先、主动优化的技术路线，推广应用自然通风、自然采光、雨水利用、余热利用技术和太阳能、浅层地温能等可再生能源。
核对同一事项的多项行动记录
-/
def check_8714c60de370_35 : Rule :=
  ⟨"绿色建筑发展应当", ["坚持因地制宜、被动优先、主动优化的技术路线", "推广应用自然通风、自然采光、雨水利用、余热利用技术和太阳能、浅层地温能等可再生能源"]⟩
theorem rule_8714c60de370_35 (e : Evidence) :
    (review check_8714c60de370_35 e = .supported ↔
      check_8714c60de370_35.actions ≠ [] ∧ e.scope check_8714c60de370_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8714c60de370_35.actions, e.action s = .yes) ∧
    (review check_8714c60de370_35 e = .gap ↔
      check_8714c60de370_35.actions ≠ [] ∧ e.scope check_8714c60de370_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8714c60de370_35.actions, e.action s = .no) :=
  outcomes check_8714c60de370_35 e
example : tests check_8714c60de370_35 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第八十一条（节选）　行政机关在政务服务中应当使用电子证照、电子公文、电子签章等，优化简化行政审批网上申请、受理、审查、决定、送达等流程。
核对同一事项的多项行动记录
-/
def check_9058c6e11002_81 : Rule :=
  ⟨"行政机关在政务服务中应当", ["使用电子证照、电子公文、电子签章等", "优化简化行政审批网上申请、受理、审查、决定、送达等流程"]⟩
theorem rule_9058c6e11002_81 (e : Evidence) :
    (review check_9058c6e11002_81 e = .supported ↔
      check_9058c6e11002_81.actions ≠ [] ∧ e.scope check_9058c6e11002_81.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9058c6e11002_81.actions, e.action s = .yes) ∧
    (review check_9058c6e11002_81 e = .gap ↔
      check_9058c6e11002_81.actions ≠ [] ∧ e.scope check_9058c6e11002_81.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9058c6e11002_81.actions, e.action s = .no) :=
  outcomes check_9058c6e11002_81 e
example : tests check_9058c6e11002_81 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
