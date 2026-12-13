import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第二十五条（节选）　管委会应当采取措施，依法做好风景区内的环境保护和环境卫生工作。
核对同一事项的多项行动记录
-/
def check_e398a73395eb_25 : Rule :=
  ⟨"管委会应当", ["采取措施", "依法做好风景区内的环境保护和环境卫生工作"]⟩
theorem rule_e398a73395eb_25 (e : Evidence) :
    (review check_e398a73395eb_25 e = .supported ↔
      check_e398a73395eb_25.actions ≠ [] ∧ e.scope check_e398a73395eb_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e398a73395eb_25.actions, e.action s = .yes) ∧
    (review check_e398a73395eb_25 e = .gap ↔
      check_e398a73395eb_25.actions ≠ [] ∧ e.scope check_e398a73395eb_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e398a73395eb_25.actions, e.action s = .no) :=
  outcomes check_e398a73395eb_25 e
example : tests check_e398a73395eb_25 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第二条（节选）　省人民代表大会常务委员会任免地方国家机关工作人员，应当坚持中国共产党的领导，贯彻新时代党的组织路线和干部工作方针政策，坚持党管干部原则，坚持充分发扬民主，坚持严格依法办事。
核对同一事项的多项行动记录
-/
def check_71f958398023_2 : Rule :=
  ⟨"省人民代表大会常务委员会任免地方国家机关工作人员，应当", ["坚持中国共产党的领导", "贯彻新时代党的组织路线和干部工作方针政策", "坚持党管干部原则", "坚持充分发扬民主", "坚持严格依法办事"]⟩
theorem rule_71f958398023_2 (e : Evidence) :
    (review check_71f958398023_2 e = .supported ↔
      check_71f958398023_2.actions ≠ [] ∧ e.scope check_71f958398023_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_71f958398023_2.actions, e.action s = .yes) ∧
    (review check_71f958398023_2 e = .gap ↔
      check_71f958398023_2.actions ≠ [] ∧ e.scope check_71f958398023_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_71f958398023_2.actions, e.action s = .no) :=
  outcomes check_71f958398023_2 e
example : tests check_71f958398023_2 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第二十八条（节选）　人民调解委员会调解民间纠纷，应当制作调解笔录，记录调解结果。
核对同一事项的多项行动记录
-/
def check_d4b4f63cb8ab_28 : Rule :=
  ⟨"人民调解委员会调解民间纠纷，应当", ["制作调解笔录", "记录调解结果"]⟩
theorem rule_d4b4f63cb8ab_28 (e : Evidence) :
    (review check_d4b4f63cb8ab_28 e = .supported ↔
      check_d4b4f63cb8ab_28.actions ≠ [] ∧ e.scope check_d4b4f63cb8ab_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d4b4f63cb8ab_28.actions, e.action s = .yes) ∧
    (review check_d4b4f63cb8ab_28 e = .gap ↔
      check_d4b4f63cb8ab_28.actions ≠ [] ∧ e.scope check_d4b4f63cb8ab_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d4b4f63cb8ab_28.actions, e.action s = .no) :=
  outcomes check_d4b4f63cb8ab_28 e
example : tests check_d4b4f63cb8ab_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第三条（节选）　企业技术改造应当坚持以企业为主体、市场为导向、创新为动力，坚持以标准提升引领传统产业优化升级，支持企业用数智技术、绿色技术改造提升传统产业，发展壮大新兴产业，提升产业发展质量和效益。
核对同一事项的多项行动记录
-/
def check_df579f29d354_3 : Rule :=
  ⟨"企业技术改造应当", ["坚持以企业为主体、市场为导向、创新为动力", "坚持以标准提升引领传统产业优化升级", "支持企业用数智技术、绿色技术改造提升传统产业", "发展壮大新兴产业", "提升产业发展质量和效益"]⟩
theorem rule_df579f29d354_3 (e : Evidence) :
    (review check_df579f29d354_3 e = .supported ↔
      check_df579f29d354_3.actions ≠ [] ∧ e.scope check_df579f29d354_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_df579f29d354_3.actions, e.action s = .yes) ∧
    (review check_df579f29d354_3 e = .gap ↔
      check_df579f29d354_3.actions ≠ [] ∧ e.scope check_df579f29d354_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_df579f29d354_3.actions, e.action s = .no) :=
  outcomes check_df579f29d354_3 e
example : tests check_df579f29d354_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第十条（节选）　战略性新兴产业发展规划和实施方案应当坚持项目导向，加强产业链关键环节重大项目的谋划储备，建立完善项目推进和保障机制，强化项目支撑作用。
核对同一事项的多项行动记录
-/
def check_7e7f5cd456b2_10 : Rule :=
  ⟨"战略性新兴产业发展规划和实施方案应当", ["坚持项目导向", "加强产业链关键环节重大项目的谋划储备", "建立完善项目推进和保障机制", "强化项目支撑作用"]⟩
theorem rule_7e7f5cd456b2_10 (e : Evidence) :
    (review check_7e7f5cd456b2_10 e = .supported ↔
      check_7e7f5cd456b2_10.actions ≠ [] ∧ e.scope check_7e7f5cd456b2_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7e7f5cd456b2_10.actions, e.action s = .yes) ∧
    (review check_7e7f5cd456b2_10 e = .gap ↔
      check_7e7f5cd456b2_10.actions ≠ [] ∧ e.scope check_7e7f5cd456b2_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7e7f5cd456b2_10.actions, e.action s = .no) :=
  outcomes check_7e7f5cd456b2_10 e
example : tests check_7e7f5cd456b2_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第十一条（节选）　战略性新兴产业发展规划和实施方案应当加强与土地利用、城乡建设、环境保护等规划的衔接协调，提高科学性、前瞻性和可操作性。
核对同一事项的多项行动记录
-/
def check_7e7f5cd456b2_11 : Rule :=
  ⟨"战略性新兴产业发展规划和实施方案应当", ["加强与土地利用、城乡建设、环境保护等规划的衔接协调", "提高科学性、前瞻性和可操作性"]⟩
theorem rule_7e7f5cd456b2_11 (e : Evidence) :
    (review check_7e7f5cd456b2_11 e = .supported ↔
      check_7e7f5cd456b2_11.actions ≠ [] ∧ e.scope check_7e7f5cd456b2_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7e7f5cd456b2_11.actions, e.action s = .yes) ∧
    (review check_7e7f5cd456b2_11 e = .gap ↔
      check_7e7f5cd456b2_11.actions ≠ [] ∧ e.scope check_7e7f5cd456b2_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7e7f5cd456b2_11.actions, e.action s = .no) :=
  outcomes check_7e7f5cd456b2_11 e
example : tests check_7e7f5cd456b2_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第三条（节选）　养老服务工作应当坚持党的领导，坚持以人民为中心的发展思想，坚持政府主导、部门负责、社会参与、家庭尽责，坚持统筹发展、保障基本、市场运作、普惠多样。
核对同一事项的多项行动记录
-/
def check_11ce53b2c413_3 : Rule :=
  ⟨"养老服务工作应当", ["坚持党的领导", "坚持以人民为中心的发展思想", "坚持政府主导、部门负责、社会参与、家庭尽责", "坚持统筹发展、保障基本、市场运作、普惠多样"]⟩
theorem rule_11ce53b2c413_3 (e : Evidence) :
    (review check_11ce53b2c413_3 e = .supported ↔
      check_11ce53b2c413_3.actions ≠ [] ∧ e.scope check_11ce53b2c413_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_11ce53b2c413_3.actions, e.action s = .yes) ∧
    (review check_11ce53b2c413_3 e = .gap ↔
      check_11ce53b2c413_3.actions ≠ [] ∧ e.scope check_11ce53b2c413_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_11ce53b2c413_3.actions, e.action s = .no) :=
  outcomes check_11ce53b2c413_3 e
example : tests check_11ce53b2c413_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第六条（节选）　工会、共青团、妇联、残联、红十字会以及养老服务行业组织、老年人组织、慈善组织、志愿服务组织等，应当发挥各自优势，做好养老服务相关工作。
核对同一事项的多项行动记录
-/
def check_11ce53b2c413_6 : Rule :=
  ⟨"工会、共青团、妇联、残联、红十字会以及养老服务行业组织、老年人组织、慈善组织、志愿服务组织等，应当", ["发挥各自优势", "做好养老服务相关工作"]⟩
theorem rule_11ce53b2c413_6 (e : Evidence) :
    (review check_11ce53b2c413_6 e = .supported ↔
      check_11ce53b2c413_6.actions ≠ [] ∧ e.scope check_11ce53b2c413_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_11ce53b2c413_6.actions, e.action s = .yes) ∧
    (review check_11ce53b2c413_6 e = .gap ↔
      check_11ce53b2c413_6.actions ≠ [] ∧ e.scope check_11ce53b2c413_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_11ce53b2c413_6.actions, e.action s = .no) :=
  outcomes check_11ce53b2c413_6 e
example : tests check_11ce53b2c413_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第三条（节选）　凌家滩遗址保护工作应当坚持有效保护、统筹规划、合理利用、科学管理，确保遗址的真实性、完整性，保持周边环境与遗址的协调。
核对同一事项的多项行动记录
-/
def check_a3468dc7078a_3 : Rule :=
  ⟨"凌家滩遗址保护工作应当", ["坚持有效保护、统筹规划、合理利用、科学管理", "确保遗址的真实性、完整性", "保持周边环境与遗址的协调"]⟩
theorem rule_a3468dc7078a_3 (e : Evidence) :
    (review check_a3468dc7078a_3 e = .supported ↔
      check_a3468dc7078a_3.actions ≠ [] ∧ e.scope check_a3468dc7078a_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a3468dc7078a_3.actions, e.action s = .yes) ∧
    (review check_a3468dc7078a_3 e = .gap ↔
      check_a3468dc7078a_3.actions ≠ [] ∧ e.scope check_a3468dc7078a_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a3468dc7078a_3.actions, e.action s = .no) :=
  outcomes check_a3468dc7078a_3 e
example : tests check_a3468dc7078a_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第十七条（节选）　受赠人应当公开接受捐赠的情况和受赠财产的使用、管理情况，接受监督。
核对同一事项的多项行动记录
-/
def check_0cd88a91fe5b_17 : Rule :=
  ⟨"受赠人应当", ["公开接受捐赠的情况和受赠财产的使用、管理情况", "接受监督"]⟩
theorem rule_0cd88a91fe5b_17 (e : Evidence) :
    (review check_0cd88a91fe5b_17 e = .supported ↔
      check_0cd88a91fe5b_17.actions ≠ [] ∧ e.scope check_0cd88a91fe5b_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0cd88a91fe5b_17.actions, e.action s = .yes) ∧
    (review check_0cd88a91fe5b_17 e = .gap ↔
      check_0cd88a91fe5b_17.actions ≠ [] ∧ e.scope check_0cd88a91fe5b_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0cd88a91fe5b_17.actions, e.action s = .no) :=
  outcomes check_0cd88a91fe5b_17 e
example : tests check_0cd88a91fe5b_17 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第三条（节选）　发展学前教育，应当坚持公益性和普惠性，坚持政府主导、社会参与、公办民办并举的办园体制，大力发展公办幼儿园，鼓励社会力量以多种形式举办幼儿园，扶持普惠性民办幼儿园发展。
核对同一事项的多项行动记录
-/
def check_4a2203e96636_3 : Rule :=
  ⟨"发展学前教育，应当", ["坚持公益性和普惠性", "坚持政府主导、社会参与、公办民办并举的办园体制", "大力发展公办幼儿园", "鼓励社会力量以多种形式举办幼儿园", "扶持普惠性民办幼儿园发展"]⟩
theorem rule_4a2203e96636_3 (e : Evidence) :
    (review check_4a2203e96636_3 e = .supported ↔
      check_4a2203e96636_3.actions ≠ [] ∧ e.scope check_4a2203e96636_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4a2203e96636_3.actions, e.action s = .yes) ∧
    (review check_4a2203e96636_3 e = .gap ↔
      check_4a2203e96636_3.actions ≠ [] ∧ e.scope check_4a2203e96636_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4a2203e96636_3.actions, e.action s = .no) :=
  outcomes check_4a2203e96636_3 e
example : tests check_4a2203e96636_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第三条（节选）　学校安全工作应当坚持党的领导，坚持以人为本、全面防控，坚持政府负责、学校尽责、属地管理、社会协同、综合治理。
核对同一事项的多项行动记录
-/
def check_1e50f183f091_3 : Rule :=
  ⟨"学校安全工作应当", ["坚持党的领导", "坚持以人为本、全面防控", "坚持政府负责、学校尽责、属地管理、社会协同、综合治理"]⟩
theorem rule_1e50f183f091_3 (e : Evidence) :
    (review check_1e50f183f091_3 e = .supported ↔
      check_1e50f183f091_3.actions ≠ [] ∧ e.scope check_1e50f183f091_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1e50f183f091_3.actions, e.action s = .yes) ∧
    (review check_1e50f183f091_3 e = .gap ↔
      check_1e50f183f091_3.actions ≠ [] ∧ e.scope check_1e50f183f091_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1e50f183f091_3.actions, e.action s = .no) :=
  outcomes check_1e50f183f091_3 e
example : tests check_1e50f183f091_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第二十五条（节选）　在国土空间规划确定的土地开垦区内开发土地，应当保护和改善生态环境，进行土壤改良，防止砂化、酸化、盐渍化、潜育化和水土流失。
核对同一事项的多项行动记录
-/
def check_9f8569187095_25 : Rule :=
  ⟨"在国土空间规划确定的土地开垦区内开发土地，应当", ["保护和改善生态环境", "进行土壤改良", "防止砂化、酸化、盐渍化、潜育化和水土流失"]⟩
theorem rule_9f8569187095_25 (e : Evidence) :
    (review check_9f8569187095_25 e = .supported ↔
      check_9f8569187095_25.actions ≠ [] ∧ e.scope check_9f8569187095_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9f8569187095_25.actions, e.action s = .yes) ∧
    (review check_9f8569187095_25 e = .gap ↔
      check_9f8569187095_25.actions ≠ [] ∧ e.scope check_9f8569187095_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9f8569187095_25.actions, e.action s = .no) :=
  outcomes check_9f8569187095_25 e
example : tests check_9f8569187095_25 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第三条（节选）　家庭教育工作应当坚持党的领导，实行政府主导、家庭实施、学校指导、社会参与的工作机制。
核对同一事项的多项行动记录
-/
def check_129b2d25c469_3 : Rule :=
  ⟨"家庭教育工作应当", ["坚持党的领导", "实行政府主导、家庭实施、学校指导、社会参与的工作机制"]⟩
theorem rule_129b2d25c469_3 (e : Evidence) :
    (review check_129b2d25c469_3 e = .supported ↔
      check_129b2d25c469_3.actions ≠ [] ∧ e.scope check_129b2d25c469_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_129b2d25c469_3.actions, e.action s = .yes) ∧
    (review check_129b2d25c469_3 e = .gap ↔
      check_129b2d25c469_3.actions ≠ [] ∧ e.scope check_129b2d25c469_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_129b2d25c469_3.actions, e.action s = .no) :=
  outcomes check_129b2d25c469_3 e
example : tests check_129b2d25c469_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第十三条（节选）　农业生产应当推行节水灌溉方式和节水耕作技术，合理调整农、林、牧、渔业生产布局以及作物种植结构，采取必要措施，提高用水效率。
核对同一事项的多项行动记录
-/
def check_38276d6bed22_13 : Rule :=
  ⟨"农业生产应当", ["推行节水灌溉方式和节水耕作技术", "合理调整农、林、牧、渔业生产布局以及作物种植结构", "采取必要措施", "提高用水效率"]⟩
theorem rule_38276d6bed22_13 (e : Evidence) :
    (review check_38276d6bed22_13 e = .supported ↔
      check_38276d6bed22_13.actions ≠ [] ∧ e.scope check_38276d6bed22_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_38276d6bed22_13.actions, e.action s = .yes) ∧
    (review check_38276d6bed22_13 e = .gap ↔
      check_38276d6bed22_13.actions ≠ [] ∧ e.scope check_38276d6bed22_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_38276d6bed22_13.actions, e.action s = .no) :=
  outcomes check_38276d6bed22_13 e
example : tests check_38276d6bed22_13 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第二十五条（节选）　因经营性活动需要提供水文专项咨询服务的，当事人双方应当签订有偿服务合同，明确双方的权利和义务。
核对同一事项的多项行动记录
-/
def check_bca1ff00ceb9_25 : Rule :=
  ⟨"因经营性活动需要提供水文专项咨询服务的，当事人双方应当", ["签订有偿服务合同", "明确双方的权利和义务"]⟩
theorem rule_bca1ff00ceb9_25 (e : Evidence) :
    (review check_bca1ff00ceb9_25 e = .supported ↔
      check_bca1ff00ceb9_25.actions ≠ [] ∧ e.scope check_bca1ff00ceb9_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bca1ff00ceb9_25.actions, e.action s = .yes) ∧
    (review check_bca1ff00ceb9_25 e = .gap ↔
      check_bca1ff00ceb9_25.actions ≠ [] ∧ e.scope check_bca1ff00ceb9_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bca1ff00ceb9_25.actions, e.action s = .no) :=
  outcomes check_bca1ff00ceb9_25 e
example : tests check_bca1ff00ceb9_25 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第十七条（节选）　城市规划区内的湖泊应当规划和建设环湖截污管网，纳入城市污水处理系统。
核对同一事项的多项行动记录
-/
def check_859254ef0180_17 : Rule :=
  ⟨"城市规划区内的湖泊应当", ["规划和建设环湖截污管网", "纳入城市污水处理系统"]⟩
theorem rule_859254ef0180_17 (e : Evidence) :
    (review check_859254ef0180_17 e = .supported ↔
      check_859254ef0180_17.actions ≠ [] ∧ e.scope check_859254ef0180_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_859254ef0180_17.actions, e.action s = .yes) ∧
    (review check_859254ef0180_17 e = .gap ↔
      check_859254ef0180_17.actions ≠ [] ∧ e.scope check_859254ef0180_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_859254ef0180_17.actions, e.action s = .no) :=
  outcomes check_859254ef0180_17 e
example : tests check_859254ef0180_17 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第十六条（节选）　老年教育机构开展教育活动应当遵守法律、法规，执行国家方针政策，依法接受监督。
核对同一事项的多项行动记录
-/
def check_43e4e6395104_16 : Rule :=
  ⟨"老年教育机构开展教育活动应当", ["遵守法律、法规", "执行国家方针政策", "依法接受监督"]⟩
theorem rule_43e4e6395104_16 (e : Evidence) :
    (review check_43e4e6395104_16 e = .supported ↔
      check_43e4e6395104_16.actions ≠ [] ∧ e.scope check_43e4e6395104_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_43e4e6395104_16.actions, e.action s = .yes) ∧
    (review check_43e4e6395104_16 e = .gap ↔
      check_43e4e6395104_16.actions ≠ [] ∧ e.scope check_43e4e6395104_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_43e4e6395104_16.actions, e.action s = .no) :=
  outcomes check_43e4e6395104_16 e
example : tests check_43e4e6395104_16 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第五条（节选）　全社会都应当弘扬见义勇为精神，尊重和保护见义勇为人员。
核对同一事项的多项行动记录
-/
def check_24a5bc6495e9_5 : Rule :=
  ⟨"全社会都应当", ["弘扬见义勇为精神", "尊重和保护见义勇为人员"]⟩
theorem rule_24a5bc6495e9_5 (e : Evidence) :
    (review check_24a5bc6495e9_5 e = .supported ↔
      check_24a5bc6495e9_5.actions ≠ [] ∧ e.scope check_24a5bc6495e9_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_24a5bc6495e9_5.actions, e.action s = .yes) ∧
    (review check_24a5bc6495e9_5 e = .gap ↔
      check_24a5bc6495e9_5.actions ≠ [] ∧ e.scope check_24a5bc6495e9_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_24a5bc6495e9_5.actions, e.action s = .no) :=
  outcomes check_24a5bc6495e9_5 e
example : tests check_24a5bc6495e9_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第三十一条（节选）　巢湖流域其他地区应当采取措施，推进雨水、污水分流。
核对同一事项的多项行动记录
-/
def check_f2a9deaf6849_31 : Rule :=
  ⟨"巢湖流域其他地区应当", ["采取措施", "推进雨水、污水分流"]⟩
theorem rule_f2a9deaf6849_31 (e : Evidence) :
    (review check_f2a9deaf6849_31 e = .supported ↔
      check_f2a9deaf6849_31.actions ≠ [] ∧ e.scope check_f2a9deaf6849_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f2a9deaf6849_31.actions, e.action s = .yes) ∧
    (review check_f2a9deaf6849_31 e = .gap ↔
      check_f2a9deaf6849_31.actions ≠ [] ∧ e.scope check_f2a9deaf6849_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f2a9deaf6849_31.actions, e.action s = .no) :=
  outcomes check_f2a9deaf6849_31 e
example : tests check_f2a9deaf6849_31 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
