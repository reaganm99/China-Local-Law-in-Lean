import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第二十八条（节选）　促进海洋经济高质量发展应当坚持科技创新引领，构建以企业为主体、市场为导向、产学研深度融合的协同创新体系。
核对同一事项的多项行动记录
-/
def check_16d08a6506ba_28 : Rule :=
  ⟨"促进海洋经济高质量发展应当", ["坚持科技创新引领", "构建以企业为主体、市场为导向、产学研深度融合的协同创新体系"]⟩
theorem rule_16d08a6506ba_28 (e : Evidence) :
    (review check_16d08a6506ba_28 e = .supported ↔
      check_16d08a6506ba_28.actions ≠ [] ∧ e.scope check_16d08a6506ba_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_16d08a6506ba_28.actions, e.action s = .yes) ∧
    (review check_16d08a6506ba_28 e = .gap ↔
      check_16d08a6506ba_28.actions ≠ [] ∧ e.scope check_16d08a6506ba_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_16d08a6506ba_28.actions, e.action s = .no) :=
  outcomes check_16d08a6506ba_28 e
example : tests check_16d08a6506ba_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第三条（节选）　公共文化服务应当坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领，遵循政府主导、社会参与、均衡发展、共建共享的原则。
核对同一事项的多项行动记录
-/
def check_984b277318d8_3 : Rule :=
  ⟨"公共文化服务应当", ["坚持社会主义先进文化前进方向", "坚持以人民为中心", "坚持以社会主义核心价值观为引领", "遵循政府主导、社会参与、均衡发展、共建共享的原则"]⟩
theorem rule_984b277318d8_3 (e : Evidence) :
    (review check_984b277318d8_3 e = .supported ↔
      check_984b277318d8_3.actions ≠ [] ∧ e.scope check_984b277318d8_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_984b277318d8_3.actions, e.action s = .yes) ∧
    (review check_984b277318d8_3 e = .gap ↔
      check_984b277318d8_3.actions ≠ [] ∧ e.scope check_984b277318d8_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_984b277318d8_3.actions, e.action s = .no) :=
  outcomes check_984b277318d8_3 e
example : tests check_984b277318d8_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第四条（节选）　备案审查应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，切实保证党中央决策部署贯彻落实，保障宪法和法律实施，发展全过程人民民主，推进全面依法治省和法治广东建设。
核对同一事项的多项行动记录
-/
def check_b392c501fc4c_4 : Rule :=
  ⟨"备案审查应当", ["坚持以习近平新时代中国特色社会主义思想为指导", "贯彻习近平法治思想", "坚持党的领导、人民当家作主、依法治国有机统一", "切实保证党中央决策部署贯彻落实", "保障宪法和法律实施", "发展全过程人民民主", "推进全面依法治省和法治广东建设"]⟩
theorem rule_b392c501fc4c_4 (e : Evidence) :
    (review check_b392c501fc4c_4 e = .supported ↔
      check_b392c501fc4c_4.actions ≠ [] ∧ e.scope check_b392c501fc4c_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b392c501fc4c_4.actions, e.action s = .yes) ∧
    (review check_b392c501fc4c_4 e = .gap ↔
      check_b392c501fc4c_4.actions ≠ [] ∧ e.scope check_b392c501fc4c_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b392c501fc4c_4.actions, e.action s = .no) :=
  outcomes check_b392c501fc4c_4 e
example : tests check_b392c501fc4c_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第十九条（节选）　对依法纳入成本监审目录管理的商品价格和服务价格，政府价格主管部门应当进行定价成本监审，实行制定价格前监审和定期监审。
核对同一事项的多项行动记录
-/
def check_a286ee24b324_19 : Rule :=
  ⟨"对依法纳入成本监审目录管理的商品价格和服务价格，政府价格主管部门应当", ["进行定价成本监审", "实行制定价格前监审和定期监审"]⟩
theorem rule_a286ee24b324_19 (e : Evidence) :
    (review check_a286ee24b324_19 e = .supported ↔
      check_a286ee24b324_19.actions ≠ [] ∧ e.scope check_a286ee24b324_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a286ee24b324_19.actions, e.action s = .yes) ∧
    (review check_a286ee24b324_19 e = .gap ↔
      check_a286ee24b324_19.actions ≠ [] ∧ e.scope check_a286ee24b324_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a286ee24b324_19.actions, e.action s = .no) :=
  outcomes check_a286ee24b324_19 e
example : tests check_a286ee24b324_19 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第三十条（节选）　县级以上人民政府教育行政、人力资源社会保障、网信等部门以及妇女联合会应当加强妇女网络素养教育，提升妇女对媒介信息选择、判断和有效利用的能力。
核对同一事项的多项行动记录
-/
def check_085a7ebd5578_30 : Rule :=
  ⟨"县级以上人民政府教育行政、人力资源社会保障、网信等部门以及妇女联合会应当", ["加强妇女网络素养教育", "提升妇女对媒介信息选择、判断和有效利用的能力"]⟩
theorem rule_085a7ebd5578_30 (e : Evidence) :
    (review check_085a7ebd5578_30 e = .supported ↔
      check_085a7ebd5578_30.actions ≠ [] ∧ e.scope check_085a7ebd5578_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_085a7ebd5578_30.actions, e.action s = .yes) ∧
    (review check_085a7ebd5578_30 e = .gap ↔
      check_085a7ebd5578_30.actions ≠ [] ∧ e.scope check_085a7ebd5578_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_085a7ebd5578_30.actions, e.action s = .no) :=
  outcomes check_085a7ebd5578_30 e
example : tests check_085a7ebd5578_30 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第四条（节选）　实施规划纲要应当坚持科学发展原则，鼓励改革创新、先行先试。
核对同一事项的多项行动记录
-/
def check_7ac62ae1d96d_4 : Rule :=
  ⟨"实施规划纲要应当", ["坚持科学发展原则", "鼓励改革创新、先行先试"]⟩
theorem rule_7ac62ae1d96d_4 (e : Evidence) :
    (review check_7ac62ae1d96d_4 e = .supported ↔
      check_7ac62ae1d96d_4.actions ≠ [] ∧ e.scope check_7ac62ae1d96d_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7ac62ae1d96d_4.actions, e.action s = .yes) ∧
    (review check_7ac62ae1d96d_4 e = .gap ↔
      check_7ac62ae1d96d_4.actions ≠ [] ∧ e.scope check_7ac62ae1d96d_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7ac62ae1d96d_4.actions, e.action s = .no) :=
  outcomes check_7ac62ae1d96d_4 e
example : tests check_7ac62ae1d96d_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文节选
第三条（节选）　村务公开应当坚持依法、全面、真实、及时、规范的原则，实行事前、事中、事后全过程公开，保障村民的知情权、决策权、参与权和监督权。
核对同一事项的多项行动记录
-/
def check_1cfec205f617_3 : Rule :=
  ⟨"村务公开应当", ["坚持依法、全面、真实、及时、规范的原则", "实行事前、事中、事后全过程公开", "保障村民的知情权、决策权、参与权和监督权"]⟩
theorem rule_1cfec205f617_3 (e : Evidence) :
    (review check_1cfec205f617_3 e = .supported ↔
      check_1cfec205f617_3.actions ≠ [] ∧ e.scope check_1cfec205f617_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1cfec205f617_3.actions, e.action s = .yes) ∧
    (review check_1cfec205f617_3 e = .gap ↔
      check_1cfec205f617_3.actions ≠ [] ∧ e.scope check_1cfec205f617_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1cfec205f617_3.actions, e.action s = .no) :=
  outcomes check_1cfec205f617_3 e
example : tests check_1cfec205f617_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第二十六条（节选）　合作区应当坚持规划引领、基础先行、平台带动、城乡融合的发展模式，推动建设创新发展、宜居宜业宜游的现代化滨海新区、产业新城、田园都市。
核对同一事项的多项行动记录
-/
def check_4b047e1ff6a9_26 : Rule :=
  ⟨"合作区应当", ["坚持规划引领、基础先行、平台带动、城乡融合的发展模式", "推动建设创新发展、宜居宜业宜游的现代化滨海新区、产业新城、田园都市"]⟩
theorem rule_4b047e1ff6a9_26 (e : Evidence) :
    (review check_4b047e1ff6a9_26 e = .supported ↔
      check_4b047e1ff6a9_26.actions ≠ [] ∧ e.scope check_4b047e1ff6a9_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4b047e1ff6a9_26.actions, e.action s = .yes) ∧
    (review check_4b047e1ff6a9_26 e = .gap ↔
      check_4b047e1ff6a9_26.actions ≠ [] ∧ e.scope check_4b047e1ff6a9_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4b047e1ff6a9_26.actions, e.action s = .no) :=
  outcomes check_4b047e1ff6a9_26 e
example : tests check_4b047e1ff6a9_26 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第五十三条（节选）　科技人才评价应当突出用人单位主体地位，发挥政府、市场、社会组织等多元评价作用，实施分类评价，合理确定薪酬待遇、配置学术资源、设置评价周期。
核对同一事项的多项行动记录
-/
def check_85cd4dd0c58e_53 : Rule :=
  ⟨"科技人才评价应当", ["突出用人单位主体地位", "发挥政府、市场、社会组织等多元评价作用", "实施分类评价", "合理确定薪酬待遇、配置学术资源、设置评价周期"]⟩
theorem rule_85cd4dd0c58e_53 (e : Evidence) :
    (review check_85cd4dd0c58e_53 e = .supported ↔
      check_85cd4dd0c58e_53.actions ≠ [] ∧ e.scope check_85cd4dd0c58e_53.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_85cd4dd0c58e_53.actions, e.action s = .yes) ∧
    (review check_85cd4dd0c58e_53 e = .gap ↔
      check_85cd4dd0c58e_53.actions ≠ [] ∧ e.scope check_85cd4dd0c58e_53.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_85cd4dd0c58e_53.actions, e.action s = .no) :=
  outcomes check_85cd4dd0c58e_53 e
example : tests check_85cd4dd0c58e_53 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第三条（节选）　铁路安全管理应当坚持安全第一、预防为主、综合治理的方针，建立健全铁路安全相关生产经营单位负责、政府监管、行业自律和社会监督的工作机制。
核对同一事项的多项行动记录
-/
def check_e0da50bc38ba_3 : Rule :=
  ⟨"铁路安全管理应当", ["坚持安全第一、预防为主、综合治理的方针", "建立健全铁路安全相关生产经营单位负责、政府监管、行业自律和社会监督的工作机制"]⟩
theorem rule_e0da50bc38ba_3 (e : Evidence) :
    (review check_e0da50bc38ba_3 e = .supported ↔
      check_e0da50bc38ba_3.actions ≠ [] ∧ e.scope check_e0da50bc38ba_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e0da50bc38ba_3.actions, e.action s = .yes) ∧
    (review check_e0da50bc38ba_3 e = .gap ↔
      check_e0da50bc38ba_3.actions ≠ [] ∧ e.scope check_e0da50bc38ba_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e0da50bc38ba_3.actions, e.action s = .no) :=
  outcomes check_e0da50bc38ba_3 e
example : tests check_e0da50bc38ba_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
