import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第三十六条（节选）　天府新区应当构建绿色低碳循环发展经济体系，推动双碳科技创新，服务绿色低碳产业发展。
核对同一事项的多项行动记录
-/
def check_58ca21d3338a_36 : Rule :=
  ⟨"天府新区应当", ["构建绿色低碳循环发展经济体系", "推动双碳科技创新", "服务绿色低碳产业发展"]⟩
theorem rule_58ca21d3338a_36 (e : Evidence) :
    (review check_58ca21d3338a_36 e = .supported ↔
      check_58ca21d3338a_36.actions ≠ [] ∧ e.scope check_58ca21d3338a_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_58ca21d3338a_36.actions, e.action s = .yes) ∧
    (review check_58ca21d3338a_36 e = .gap ↔
      check_58ca21d3338a_36.actions ≠ [] ∧ e.scope check_58ca21d3338a_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_58ca21d3338a_36.actions, e.action s = .no) :=
  outcomes check_58ca21d3338a_36 e
example : tests check_58ca21d3338a_36 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展。
核对同一事项的多项行动记录
-/
def check_1760ab9b4aa8_4 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动高质量发展"]⟩
theorem rule_1760ab9b4aa8_4 (e : Evidence) :
    (review check_1760ab9b4aa8_4 e = .supported ↔
      check_1760ab9b4aa8_4.actions ≠ [] ∧ e.scope check_1760ab9b4aa8_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1760ab9b4aa8_4.actions, e.action s = .yes) ∧
    (review check_1760ab9b4aa8_4 e = .gap ↔
      check_1760ab9b4aa8_4.actions ≠ [] ∧ e.scope check_1760ab9b4aa8_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1760ab9b4aa8_4.actions, e.action s = .no) :=
  outcomes check_1760ab9b4aa8_4 e
example : tests check_1760ab9b4aa8_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第十八条（节选）　传统村落保护应当尊重村民的生活习惯和生产方式，改善传统村落生产生活条件，保障原住村民在原址居住的权利，合理开发利用，促进村落原有形态、生活方式的延续传承。
核对同一事项的多项行动记录
-/
def check_2faf9ab3acd2_18 : Rule :=
  ⟨"传统村落保护应当", ["尊重村民的生活习惯和生产方式", "改善传统村落生产生活条件", "保障原住村民在原址居住的权利", "合理开发利用", "促进村落原有形态、生活方式的延续传承"]⟩
theorem rule_2faf9ab3acd2_18 (e : Evidence) :
    (review check_2faf9ab3acd2_18 e = .supported ↔
      check_2faf9ab3acd2_18.actions ≠ [] ∧ e.scope check_2faf9ab3acd2_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2faf9ab3acd2_18.actions, e.action s = .yes) ∧
    (review check_2faf9ab3acd2_18 e = .gap ↔
      check_2faf9ab3acd2_18.actions ≠ [] ∧ e.scope check_2faf9ab3acd2_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2faf9ab3acd2_18.actions, e.action s = .no) :=
  outcomes check_2faf9ab3acd2_18 e
example : tests check_2faf9ab3acd2_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第三条（节选）　公共文化服务应当坚持党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，遵循政府主导、部门协同、社会参与、面向基层、共建共享的原则，促进优秀公共文化产品的提供和传播，推进中华优秀传统文化、革命文化、社会主义先进文化的传承和发展。
核对同一事项的多项行动记录
-/
def check_82476df2b9e5_3 : Rule :=
  ⟨"公共文化服务应当", ["坚持党的领导", "坚持以人民为中心", "坚持以社会主义核心价值观为引领", "遵循政府主导、部门协同、社会参与、面向基层、共建共享的原则", "促进优秀公共文化产品的提供和传播", "推进中华优秀传统文化、革命文化、社会主义先进文化的传承和发展"]⟩
theorem rule_82476df2b9e5_3 (e : Evidence) :
    (review check_82476df2b9e5_3 e = .supported ↔
      check_82476df2b9e5_3.actions ≠ [] ∧ e.scope check_82476df2b9e5_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_82476df2b9e5_3.actions, e.action s = .yes) ∧
    (review check_82476df2b9e5_3 e = .gap ↔
      check_82476df2b9e5_3.actions ≠ [] ∧ e.scope check_82476df2b9e5_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_82476df2b9e5_3.actions, e.action s = .no) :=
  outcomes check_82476df2b9e5_3 e
example : tests check_82476df2b9e5_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第三条（节选）　养老服务事业应当坚持中国共产党的领导，坚持以人民为中心，坚持政府主导、社会参与、家庭尽责，坚持健全网络、优化供给、保障基本、完善体系。
核对同一事项的多项行动记录
-/
def check_45cf83735c66_3 : Rule :=
  ⟨"养老服务事业应当", ["坚持中国共产党的领导", "坚持以人民为中心", "坚持政府主导、社会参与、家庭尽责", "坚持健全网络、优化供给、保障基本、完善体系"]⟩
theorem rule_45cf83735c66_3 (e : Evidence) :
    (review check_45cf83735c66_3 e = .supported ↔
      check_45cf83735c66_3.actions ≠ [] ∧ e.scope check_45cf83735c66_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_45cf83735c66_3.actions, e.action s = .yes) ∧
    (review check_45cf83735c66_3 e = .gap ↔
      check_45cf83735c66_3.actions ≠ [] ∧ e.scope check_45cf83735c66_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_45cf83735c66_3.actions, e.action s = .no) :=
  outcomes check_45cf83735c66_3 e
example : tests check_45cf83735c66_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第四条（节选）　实施教育督导应当坚持客观公正，坚持对政府履行教育工作相关职责的督导与对学校教育教学工作的督导并重，监督与指导并重。
核对同一事项的多项行动记录
-/
def check_caffaa55116a_4 : Rule :=
  ⟨"实施教育督导应当", ["坚持客观公正", "坚持对政府履行教育工作相关职责的督导与对学校教育教学工作的督导并重", "监督与指导并重"]⟩
theorem rule_caffaa55116a_4 (e : Evidence) :
    (review check_caffaa55116a_4 e = .supported ↔
      check_caffaa55116a_4.actions ≠ [] ∧ e.scope check_caffaa55116a_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_caffaa55116a_4.actions, e.action s = .yes) ∧
    (review check_caffaa55116a_4 e = .gap ↔
      check_caffaa55116a_4.actions ≠ [] ∧ e.scope check_caffaa55116a_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_caffaa55116a_4.actions, e.action s = .no) :=
  outcomes check_caffaa55116a_4 e
example : tests check_caffaa55116a_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第二十七条（节选）　各地规划建设公共文化设施应当加强与旅游服务设施的功能融合，发挥公共文化设施的旅游服务功能，推动博物馆、纪念馆、美术馆、图书馆、文化馆、体育场馆、科技馆、非物质文化遗产展示场所等成为旅游目的地。
核对同一事项的多项行动记录
-/
def check_c49cfdfca5ba_27 : Rule :=
  ⟨"各地规划建设公共文化设施应当", ["加强与旅游服务设施的功能融合", "发挥公共文化设施的旅游服务功能", "推动博物馆、纪念馆、美术馆、图书馆、文化馆、体育场馆、科技馆、非物质文化遗产展示场所等成为旅游目的地"]⟩
theorem rule_c49cfdfca5ba_27 (e : Evidence) :
    (review check_c49cfdfca5ba_27 e = .supported ↔
      check_c49cfdfca5ba_27.actions ≠ [] ∧ e.scope check_c49cfdfca5ba_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c49cfdfca5ba_27.actions, e.action s = .yes) ∧
    (review check_c49cfdfca5ba_27 e = .gap ↔
      check_c49cfdfca5ba_27.actions ≠ [] ∧ e.scope check_c49cfdfca5ba_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c49cfdfca5ba_27.actions, e.action s = .no) :=
  outcomes check_c49cfdfca5ba_27 e
example : tests check_c49cfdfca5ba_27 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第二十三条（节选）　村镇供水工程所有者是工程的管护主体，应当健全管护制度，落实管护责任，确保工程正常运行。
核对同一事项的多项行动记录
-/
def check_1bf635de57c3_23 : Rule :=
  ⟨"村镇供水工程所有者是工程的管护主体，应当", ["健全管护制度", "落实管护责任", "确保工程正常运行"]⟩
theorem rule_1bf635de57c3_23 (e : Evidence) :
    (review check_1bf635de57c3_23 e = .supported ↔
      check_1bf635de57c3_23.actions ≠ [] ∧ e.scope check_1bf635de57c3_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1bf635de57c3_23.actions, e.action s = .yes) ∧
    (review check_1bf635de57c3_23 e = .gap ↔
      check_1bf635de57c3_23.actions ≠ [] ∧ e.scope check_1bf635de57c3_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1bf635de57c3_23.actions, e.action s = .no) :=
  outcomes check_1bf635de57c3_23 e
example : tests check_1bf635de57c3_23 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第三十五条（节选）　泥炭沼泽湿地所在地县级以上地方人民政府应当加强泥炭沼泽湿地的保护，制定泥炭沼泽湿地保护专项规划。
核对同一事项的多项行动记录
-/
def check_885e8e373a45_35 : Rule :=
  ⟨"泥炭沼泽湿地所在地县级以上地方人民政府应当", ["加强泥炭沼泽湿地的保护", "制定泥炭沼泽湿地保护专项规划"]⟩
theorem rule_885e8e373a45_35 (e : Evidence) :
    (review check_885e8e373a45_35 e = .supported ↔
      check_885e8e373a45_35.actions ≠ [] ∧ e.scope check_885e8e373a45_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_885e8e373a45_35.actions, e.action s = .yes) ∧
    (review check_885e8e373a45_35 e = .gap ↔
      check_885e8e373a45_35.actions ≠ [] ∧ e.scope check_885e8e373a45_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_885e8e373a45_35.actions, e.action s = .no) :=
  outcomes check_885e8e373a45_35 e
example : tests check_885e8e373a45_35 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第五条（节选）　公民应当增强环境保护意识，采取低碳、节约的生产、生活方式，自觉履行环境保护义务。
核对同一事项的多项行动记录
-/
def check_e344322d1fe5_5 : Rule :=
  ⟨"公民应当", ["增强环境保护意识", "采取低碳、节约的生产、生活方式", "自觉履行环境保护义务"]⟩
theorem rule_e344322d1fe5_5 (e : Evidence) :
    (review check_e344322d1fe5_5 e = .supported ↔
      check_e344322d1fe5_5.actions ≠ [] ∧ e.scope check_e344322d1fe5_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e344322d1fe5_5.actions, e.action s = .yes) ∧
    (review check_e344322d1fe5_5 e = .gap ↔
      check_e344322d1fe5_5.actions ≠ [] ∧ e.scope check_e344322d1fe5_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e344322d1fe5_5.actions, e.action s = .no) :=
  outcomes check_e344322d1fe5_5 e
example : tests check_e344322d1fe5_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第三条（节选）　铁路安全管理应当坚持人民至上、安全第一、预防为主、综合治理的方针，实行行业监管与属地管理相结合，建立健全政府统筹、区域协作、行业监管、企业负责、社会共治相结合的运行机制。
核对同一事项的多项行动记录
-/
def check_48c372b2187b_3 : Rule :=
  ⟨"铁路安全管理应当", ["坚持人民至上、安全第一、预防为主、综合治理的方针", "实行行业监管与属地管理相结合", "建立健全政府统筹、区域协作、行业监管、企业负责、社会共治相结合的运行机制"]⟩
theorem rule_48c372b2187b_3 (e : Evidence) :
    (review check_48c372b2187b_3 e = .supported ↔
      check_48c372b2187b_3.actions ≠ [] ∧ e.scope check_48c372b2187b_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_48c372b2187b_3.actions, e.action s = .yes) ∧
    (review check_48c372b2187b_3 e = .gap ↔
      check_48c372b2187b_3.actions ≠ [] ∧ e.scope check_48c372b2187b_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_48c372b2187b_3.actions, e.action s = .no) :=
  outcomes check_48c372b2187b_3 e
example : tests check_48c372b2187b_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第二十九条（节选）　县级以上地方人民政府应当维护预算的严肃性，严格执行本级人民代表大会批准的预算。
核对同一事项的多项行动记录
-/
def check_d224da2c6165_29 : Rule :=
  ⟨"县级以上地方人民政府应当", ["维护预算的严肃性", "严格执行本级人民代表大会批准的预算"]⟩
theorem rule_d224da2c6165_29 (e : Evidence) :
    (review check_d224da2c6165_29 e = .supported ↔
      check_d224da2c6165_29.actions ≠ [] ∧ e.scope check_d224da2c6165_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d224da2c6165_29.actions, e.action s = .yes) ∧
    (review check_d224da2c6165_29 e = .gap ↔
      check_d224da2c6165_29.actions ≠ [] ∧ e.scope check_d224da2c6165_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d224da2c6165_29.actions, e.action s = .no) :=
  outcomes check_d224da2c6165_29 e
example : tests check_d224da2c6165_29 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第九条（节选）　三江新区管委会应当依法编制权力清单向社会公布，并及时进行动态调整。
核对同一事项的多项行动记录
-/
def check_0f9fd624a703_9 : Rule :=
  ⟨"三江新区管委会应当", ["依法编制权力清单向社会公布", "并及时进行动态调整"]⟩
theorem rule_0f9fd624a703_9 (e : Evidence) :
    (review check_0f9fd624a703_9 e = .supported ↔
      check_0f9fd624a703_9.actions ≠ [] ∧ e.scope check_0f9fd624a703_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0f9fd624a703_9.actions, e.action s = .yes) ∧
    (review check_0f9fd624a703_9 e = .gap ↔
      check_0f9fd624a703_9.actions ≠ [] ∧ e.scope check_0f9fd624a703_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0f9fd624a703_9.actions, e.action s = .no) :=
  outcomes check_0f9fd624a703_9 e
example : tests check_0f9fd624a703_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第二十八条（节选）　三江新区应当加快发展现代服务业，推动现代服务业与先进制造业、现代农业深度融合发展，建设长江上游现代服务业集聚区。
核对同一事项的多项行动记录
-/
def check_0f9fd624a703_28 : Rule :=
  ⟨"三江新区应当", ["加快发展现代服务业", "推动现代服务业与先进制造业、现代农业深度融合发展", "建设长江上游现代服务业集聚区"]⟩
theorem rule_0f9fd624a703_28 (e : Evidence) :
    (review check_0f9fd624a703_28 e = .supported ↔
      check_0f9fd624a703_28.actions ≠ [] ∧ e.scope check_0f9fd624a703_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0f9fd624a703_28.actions, e.action s = .yes) ∧
    (review check_0f9fd624a703_28 e = .gap ↔
      check_0f9fd624a703_28.actions ≠ [] ∧ e.scope check_0f9fd624a703_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0f9fd624a703_28.actions, e.action s = .no) :=
  outcomes check_0f9fd624a703_28 e
example : tests check_0f9fd624a703_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第十条（节选）　东部新区管委会应当依法编制权力清单向社会公布，并及时进行动态调整。
核对同一事项的多项行动记录
-/
def check_422eb1c415b2_10 : Rule :=
  ⟨"东部新区管委会应当", ["依法编制权力清单向社会公布", "并及时进行动态调整"]⟩
theorem rule_422eb1c415b2_10 (e : Evidence) :
    (review check_422eb1c415b2_10 e = .supported ↔
      check_422eb1c415b2_10.actions ≠ [] ∧ e.scope check_422eb1c415b2_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_422eb1c415b2_10.actions, e.action s = .yes) ∧
    (review check_422eb1c415b2_10 e = .gap ↔
      check_422eb1c415b2_10.actions ≠ [] ∧ e.scope check_422eb1c415b2_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_422eb1c415b2_10.actions, e.action s = .no) :=
  outcomes check_422eb1c415b2_10 e
example : tests check_422eb1c415b2_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第十八条（节选）　东部新区应当坚持绿色低碳高质量发展，统筹市政基础设施和公共服务设施建设、地上和地下空间利用、片区开发和项目全生命周期管理，强化数字赋能，提升智慧城市建设水平。
核对同一事项的多项行动记录
-/
def check_422eb1c415b2_18 : Rule :=
  ⟨"东部新区应当", ["坚持绿色低碳高质量发展", "统筹市政基础设施和公共服务设施建设、地上和地下空间利用、片区开发和项目全生命周期管理", "强化数字赋能", "提升智慧城市建设水平"]⟩
theorem rule_422eb1c415b2_18 (e : Evidence) :
    (review check_422eb1c415b2_18 e = .supported ↔
      check_422eb1c415b2_18.actions ≠ [] ∧ e.scope check_422eb1c415b2_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_422eb1c415b2_18.actions, e.action s = .yes) ∧
    (review check_422eb1c415b2_18 e = .gap ↔
      check_422eb1c415b2_18.actions ≠ [] ∧ e.scope check_422eb1c415b2_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_422eb1c415b2_18.actions, e.action s = .no) :=
  outcomes check_422eb1c415b2_18 e
example : tests check_422eb1c415b2_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第二十八条（节选）　东部新区应当坚持产城融合、职住平衡的发展导向，合理规划产业空间布局，推进产业集群集聚，推动龙泉山东侧先进制造业产业带和成资临空经济产业带发展。
核对同一事项的多项行动记录
-/
def check_422eb1c415b2_28 : Rule :=
  ⟨"东部新区应当", ["坚持产城融合、职住平衡的发展导向", "合理规划产业空间布局", "推进产业集群集聚", "推动龙泉山东侧先进制造业产业带和成资临空经济产业带发展"]⟩
theorem rule_422eb1c415b2_28 (e : Evidence) :
    (review check_422eb1c415b2_28 e = .supported ↔
      check_422eb1c415b2_28.actions ≠ [] ∧ e.scope check_422eb1c415b2_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_422eb1c415b2_28.actions, e.action s = .yes) ∧
    (review check_422eb1c415b2_28 e = .gap ↔
      check_422eb1c415b2_28.actions ≠ [] ∧ e.scope check_422eb1c415b2_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_422eb1c415b2_28.actions, e.action s = .no) :=
  outcomes check_422eb1c415b2_28 e
example : tests check_422eb1c415b2_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第四十一条（节选）　东部新区应当加快建设科技、金融、贸易、国际人才交流等综合服务平台，提升对外综合服务能力，促进国际经贸往来与人文交流。
核对同一事项的多项行动记录
-/
def check_422eb1c415b2_41 : Rule :=
  ⟨"东部新区应当", ["加快建设科技、金融、贸易、国际人才交流等综合服务平台", "提升对外综合服务能力", "促进国际经贸往来与人文交流"]⟩
theorem rule_422eb1c415b2_41 (e : Evidence) :
    (review check_422eb1c415b2_41 e = .supported ↔
      check_422eb1c415b2_41.actions ≠ [] ∧ e.scope check_422eb1c415b2_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_422eb1c415b2_41.actions, e.action s = .yes) ∧
    (review check_422eb1c415b2_41 e = .gap ↔
      check_422eb1c415b2_41.actions ≠ [] ∧ e.scope check_422eb1c415b2_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_422eb1c415b2_41.actions, e.action s = .no) :=
  outcomes check_422eb1c415b2_41 e
example : tests check_422eb1c415b2_41 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第四十二条（节选）　东部新区应当坚持生态优先、绿色发展，统筹环境承载能力、气候变化应对与适应、污染物排放和经济社会生态发展目标，严格落实生态环境分区管控要求。
核对同一事项的多项行动记录
-/
def check_422eb1c415b2_42 : Rule :=
  ⟨"东部新区应当", ["坚持生态优先、绿色发展", "统筹环境承载能力、气候变化应对与适应、污染物排放和经济社会生态发展目标", "严格落实生态环境分区管控要求"]⟩
theorem rule_422eb1c415b2_42 (e : Evidence) :
    (review check_422eb1c415b2_42 e = .supported ↔
      check_422eb1c415b2_42.actions ≠ [] ∧ e.scope check_422eb1c415b2_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_422eb1c415b2_42.actions, e.action s = .yes) ∧
    (review check_422eb1c415b2_42 e = .gap ↔
      check_422eb1c415b2_42.actions ≠ [] ∧ e.scope check_422eb1c415b2_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_422eb1c415b2_42.actions, e.action s = .no) :=
  outcomes check_422eb1c415b2_42 e
example : tests check_422eb1c415b2_42 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第四十八条（节选）　东部新区应当构建城市轨道交通、城市公交、慢行系统三网融合的公共交通体系，优化公共出行组织模式，推广绿色出行方式，促进城乡公共交通高质量发展。
核对同一事项的多项行动记录
-/
def check_422eb1c415b2_48 : Rule :=
  ⟨"东部新区应当", ["构建城市轨道交通、城市公交、慢行系统三网融合的公共交通体系", "优化公共出行组织模式", "推广绿色出行方式", "促进城乡公共交通高质量发展"]⟩
theorem rule_422eb1c415b2_48 (e : Evidence) :
    (review check_422eb1c415b2_48 e = .supported ↔
      check_422eb1c415b2_48.actions ≠ [] ∧ e.scope check_422eb1c415b2_48.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_422eb1c415b2_48.actions, e.action s = .yes) ∧
    (review check_422eb1c415b2_48 e = .gap ↔
      check_422eb1c415b2_48.actions ≠ [] ∧ e.scope check_422eb1c415b2_48.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_422eb1c415b2_48.actions, e.action s = .no) :=
  outcomes check_422eb1c415b2_48 e
example : tests check_422eb1c415b2_48 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第六十条（节选）　东部新区应当扶持社会组织发展，建立对社会组织的激励机制，完善持证社会工作者登记、管理和考核评价制度，引导社会组织及社会工作者专业化发展，鼓励社会组织从事公益活动和提供基层多元化社会服务。
核对同一事项的多项行动记录
-/
def check_422eb1c415b2_60 : Rule :=
  ⟨"东部新区应当", ["扶持社会组织发展", "建立对社会组织的激励机制", "完善持证社会工作者登记、管理和考核评价制度", "引导社会组织及社会工作者专业化发展", "鼓励社会组织从事公益活动和提供基层多元化社会服务"]⟩
theorem rule_422eb1c415b2_60 (e : Evidence) :
    (review check_422eb1c415b2_60 e = .supported ↔
      check_422eb1c415b2_60.actions ≠ [] ∧ e.scope check_422eb1c415b2_60.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_422eb1c415b2_60.actions, e.action s = .yes) ∧
    (review check_422eb1c415b2_60 e = .gap ↔
      check_422eb1c415b2_60.actions ≠ [] ∧ e.scope check_422eb1c415b2_60.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_422eb1c415b2_60.actions, e.action s = .no) :=
  outcomes check_422eb1c415b2_60 e
example : tests check_422eb1c415b2_60 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
