import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第三条（节选）　国家固边兴边富民行动示范区创建，应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持新时代党的治藏方略，坚持屯兵和安民并举、固边和兴边并重。
核对同一事项的多项行动记录
-/
def check_a6a525d62e0b_3 : Rule :=
  ⟨"国家固边兴边富民行动示范区创建，应当", ["坚持中国共产党的领导", "坚持以习近平新时代中国特色社会主义思想为指导", "坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线", "坚持新时代党的治藏方略", "坚持屯兵和安民并举、固边和兴边并重"]⟩
theorem rule_a6a525d62e0b_3 (e : Evidence) :
    (review check_a6a525d62e0b_3 e = .supported ↔
      check_a6a525d62e0b_3.actions ≠ [] ∧ e.scope check_a6a525d62e0b_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a6a525d62e0b_3.actions, e.action s = .yes) ∧
    (review check_a6a525d62e0b_3 e = .gap ↔
      check_a6a525d62e0b_3.actions ≠ [] ∧ e.scope check_a6a525d62e0b_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a6a525d62e0b_3.actions, e.action s = .no) :=
  outcomes check_a6a525d62e0b_3 e
example : tests check_a6a525d62e0b_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第三十四条（节选）　国家固边兴边富民行动示范区创建，应当贯彻以人民为中心的发展思想，完善边境地区社会保障体系，健全社会保险、社会救助、社会福利、优抚安置等社会保障制度，全面提升社会保障能力和基本公共服务水平。
核对同一事项的多项行动记录
-/
def check_a6a525d62e0b_34 : Rule :=
  ⟨"国家固边兴边富民行动示范区创建，应当", ["贯彻以人民为中心的发展思想", "完善边境地区社会保障体系", "健全社会保险、社会救助、社会福利、优抚安置等社会保障制度", "全面提升社会保障能力和基本公共服务水平"]⟩
theorem rule_a6a525d62e0b_34 (e : Evidence) :
    (review check_a6a525d62e0b_34 e = .supported ↔
      check_a6a525d62e0b_34.actions ≠ [] ∧ e.scope check_a6a525d62e0b_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a6a525d62e0b_34.actions, e.action s = .yes) ∧
    (review check_a6a525d62e0b_34 e = .gap ↔
      check_a6a525d62e0b_34.actions ≠ [] ∧ e.scope check_a6a525d62e0b_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a6a525d62e0b_34.actions, e.action s = .no) :=
  outcomes check_a6a525d62e0b_34 e
example : tests check_a6a525d62e0b_34 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第四十条（节选）　建设国家生态文明高地，应当加快推进国家生态文明建设示范区创建工作，坚持整体规划、示范引领、有序推进、精准落实。
核对同一事项的多项行动记录
-/
def check_a6481f2fc140_40 : Rule :=
  ⟨"建设国家生态文明高地，应当", ["加快推进国家生态文明建设示范区创建工作", "坚持整体规划、示范引领、有序推进、精准落实"]⟩
theorem rule_a6481f2fc140_40 (e : Evidence) :
    (review check_a6481f2fc140_40 e = .supported ↔
      check_a6481f2fc140_40.actions ≠ [] ∧ e.scope check_a6481f2fc140_40.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a6481f2fc140_40.actions, e.action s = .yes) ∧
    (review check_a6481f2fc140_40 e = .gap ↔
      check_a6481f2fc140_40.actions ≠ [] ∧ e.scope check_a6481f2fc140_40.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a6481f2fc140_40.actions, e.action s = .no) :=
  outcomes check_a6481f2fc140_40 e
example : tests check_a6481f2fc140_40 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第十五条（节选）　城乡社区治理应当坚持党建引领，构建党组织统筹、组织联建、工作联动、队伍联合、服务联办、保障联享、责任联查的工作机制，统筹社区内治理资源及各单位、各组织共同参与社区治理工作。
核对同一事项的多项行动记录
-/
def check_c4abc0ad9c84_15 : Rule :=
  ⟨"城乡社区治理应当", ["坚持党建引领", "构建党组织统筹、组织联建、工作联动、队伍联合、服务联办、保障联享、责任联查的工作机制", "统筹社区内治理资源及各单位、各组织共同参与社区治理工作"]⟩
theorem rule_c4abc0ad9c84_15 (e : Evidence) :
    (review check_c4abc0ad9c84_15 e = .supported ↔
      check_c4abc0ad9c84_15.actions ≠ [] ∧ e.scope check_c4abc0ad9c84_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c4abc0ad9c84_15.actions, e.action s = .yes) ∧
    (review check_c4abc0ad9c84_15 e = .gap ↔
      check_c4abc0ad9c84_15.actions ≠ [] ∧ e.scope check_c4abc0ad9c84_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c4abc0ad9c84_15.actions, e.action s = .no) :=
  outcomes check_c4abc0ad9c84_15 e
example : tests check_c4abc0ad9c84_15 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第二十五条（节选）　对利用财政资金设立的具有市场应用前景、产业目标明确的科技项目，政府有关部门、管理机构应当发挥企业在研究开发方向选择、项目实施和成果应用中的主导作用，鼓励企业、研究开发机构、高等院校及其他组织共同实施。
核对同一事项的多项行动记录
-/
def check_62a7c8aac3fc_25 : Rule :=
  ⟨"对利用财政资金设立的具有市场应用前景、产业目标明确的科技项目，政府有关部门、管理机构应当", ["发挥企业在研究开发方向选择、项目实施和成果应用中的主导作用", "鼓励企业、研究开发机构、高等院校及其他组织共同实施"]⟩
theorem rule_62a7c8aac3fc_25 (e : Evidence) :
    (review check_62a7c8aac3fc_25 e = .supported ↔
      check_62a7c8aac3fc_25.actions ≠ [] ∧ e.scope check_62a7c8aac3fc_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_62a7c8aac3fc_25.actions, e.action s = .yes) ∧
    (review check_62a7c8aac3fc_25 e = .gap ↔
      check_62a7c8aac3fc_25.actions ≠ [] ∧ e.scope check_62a7c8aac3fc_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_62a7c8aac3fc_25.actions, e.action s = .no) :=
  outcomes check_62a7c8aac3fc_25 e
example : tests check_62a7c8aac3fc_25 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第二十五条（节选）　凡由组织正式调入自治区短期工作而未办理户口迁移的援藏人员，应当进行选民登记，参加工作所在选区的选举。
核对同一事项的多项行动记录
-/
def check_758e72528b0c_25 : Rule :=
  ⟨"凡由组织正式调入自治区短期工作而未办理户口迁移的援藏人员，应当", ["进行选民登记", "参加工作所在选区的选举"]⟩
theorem rule_758e72528b0c_25 (e : Evidence) :
    (review check_758e72528b0c_25 e = .supported ↔
      check_758e72528b0c_25.actions ≠ [] ∧ e.scope check_758e72528b0c_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_758e72528b0c_25.actions, e.action s = .yes) ∧
    (review check_758e72528b0c_25 e = .gap ↔
      check_758e72528b0c_25.actions ≠ [] ∧ e.scope check_758e72528b0c_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_758e72528b0c_25.actions, e.action s = .no) :=
  outcomes check_758e72528b0c_25 e
example : tests check_758e72528b0c_25 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第三条（节选）　人大常委会行使监督职权，应当坚持和发展全过程人民民主，尊重和保障人权，维护和促进社会公平正义。
核对同一事项的多项行动记录
-/
def check_f88e84215aea_3 : Rule :=
  ⟨"人大常委会行使监督职权，应当", ["坚持和发展全过程人民民主", "尊重和保障人权", "维护和促进社会公平正义"]⟩
theorem rule_f88e84215aea_3 (e : Evidence) :
    (review check_f88e84215aea_3 e = .supported ↔
      check_f88e84215aea_3.actions ≠ [] ∧ e.scope check_f88e84215aea_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f88e84215aea_3.actions, e.action s = .yes) ∧
    (review check_f88e84215aea_3 e = .gap ↔
      check_f88e84215aea_3.actions ≠ [] ∧ e.scope check_f88e84215aea_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f88e84215aea_3.actions, e.action s = .no) :=
  outcomes check_f88e84215aea_3 e
example : tests check_f88e84215aea_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第十五条（节选）　各级人民政府教育行政部门、学校和未成年人的监护人应当依法履行各自职责，保障女性适龄儿童完成九年义务教育。
核对同一事项的多项行动记录
-/
def check_c06d4353a3e2_15 : Rule :=
  ⟨"各级人民政府教育行政部门、学校和未成年人的监护人应当", ["依法履行各自职责", "保障女性适龄儿童完成九年义务教育"]⟩
theorem rule_c06d4353a3e2_15 (e : Evidence) :
    (review check_c06d4353a3e2_15 e = .supported ↔
      check_c06d4353a3e2_15.actions ≠ [] ∧ e.scope check_c06d4353a3e2_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c06d4353a3e2_15.actions, e.action s = .yes) ∧
    (review check_c06d4353a3e2_15 e = .gap ↔
      check_c06d4353a3e2_15.actions ≠ [] ∧ e.scope check_c06d4353a3e2_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c06d4353a3e2_15.actions, e.action s = .no) :=
  outcomes check_c06d4353a3e2_15 e
example : tests check_c06d4353a3e2_15 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第二条（节选）　工会工作应当坚持中国共产党的领导，建立健全重大事项及时向同级党组织请示报告制度。
核对同一事项的多项行动记录
-/
def check_6b3e1c481ee2_2 : Rule :=
  ⟨"工会工作应当", ["坚持中国共产党的领导", "建立健全重大事项及时向同级党组织请示报告制度"]⟩
theorem rule_6b3e1c481ee2_2 (e : Evidence) :
    (review check_6b3e1c481ee2_2 e = .supported ↔
      check_6b3e1c481ee2_2.actions ≠ [] ∧ e.scope check_6b3e1c481ee2_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6b3e1c481ee2_2.actions, e.action s = .yes) ∧
    (review check_6b3e1c481ee2_2 e = .gap ↔
      check_6b3e1c481ee2_2.actions ≠ [] ∧ e.scope check_6b3e1c481ee2_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6b3e1c481ee2_2.actions, e.action s = .no) :=
  outcomes check_6b3e1c481ee2_2 e
example : tests check_6b3e1c481ee2_2 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第三条（节选）　开发、利用、节约、保护水资源和防治水害，应当全面规划、统筹兼顾、标本兼治、综合利用、讲求效益，发挥水资源的多种功能，协调好生活、生产经营和生态环境用水。
核对同一事项的多项行动记录
-/
def check_2a384ddce6c1_3 : Rule :=
  ⟨"开发、利用、节约、保护水资源和防治水害，应当", ["全面规划、统筹兼顾、标本兼治、综合利用、讲求效益", "发挥水资源的多种功能", "协调好生活、生产经营和生态环境用水"]⟩
theorem rule_2a384ddce6c1_3 (e : Evidence) :
    (review check_2a384ddce6c1_3 e = .supported ↔
      check_2a384ddce6c1_3.actions ≠ [] ∧ e.scope check_2a384ddce6c1_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2a384ddce6c1_3.actions, e.action s = .yes) ∧
    (review check_2a384ddce6c1_3 e = .gap ↔
      check_2a384ddce6c1_3.actions ≠ [] ∧ e.scope check_2a384ddce6c1_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2a384ddce6c1_3.actions, e.action s = .no) :=
  outcomes check_2a384ddce6c1_3 e
example : tests check_2a384ddce6c1_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第三十二条（节选）　经营者应当建立并严格执行进货检查验收制度，保存进货时的各种原始发票、单证等能够证明进货来源的文件资料，并建立台帐。
核对同一事项的多项行动记录
-/
def check_eb986fca3ed3_32 : Rule :=
  ⟨"经营者应当", ["建立并严格执行进货检查验收制度", "保存进货时的各种原始发票、单证等能够证明进货来源的文件资料", "并建立台帐"]⟩
theorem rule_eb986fca3ed3_32 (e : Evidence) :
    (review check_eb986fca3ed3_32 e = .supported ↔
      check_eb986fca3ed3_32.actions ≠ [] ∧ e.scope check_eb986fca3ed3_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eb986fca3ed3_32.actions, e.action s = .yes) ∧
    (review check_eb986fca3ed3_32 e = .gap ↔
      check_eb986fca3ed3_32.actions ≠ [] ∧ e.scope check_eb986fca3ed3_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eb986fca3ed3_32.actions, e.action s = .no) :=
  outcomes check_eb986fca3ed3_32 e
example : tests check_eb986fca3ed3_32 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第五条（节选）　民族团结进步模范区创建，应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持走中国特色解决民族问题的正确道路，坚持新时代党的民族工作大政方针，坚持新时代党的治藏方略，坚持增进共同性、尊重和包容差异性的原则。
核对同一事项的多项行动记录
-/
def check_a8e2555458c8_5 : Rule :=
  ⟨"民族团结进步模范区创建，应当", ["坚持中国共产党的领导", "坚持以习近平新时代中国特色社会主义思想为指导", "坚持走中国特色解决民族问题的正确道路", "坚持新时代党的民族工作大政方针", "坚持新时代党的治藏方略", "坚持增进共同性、尊重和包容差异性的原则"]⟩
theorem rule_a8e2555458c8_5 (e : Evidence) :
    (review check_a8e2555458c8_5 e = .supported ↔
      check_a8e2555458c8_5.actions ≠ [] ∧ e.scope check_a8e2555458c8_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a8e2555458c8_5.actions, e.action s = .yes) ∧
    (review check_a8e2555458c8_5 e = .gap ↔
      check_a8e2555458c8_5.actions ≠ [] ∧ e.scope check_a8e2555458c8_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a8e2555458c8_5.actions, e.action s = .no) :=
  outcomes check_a8e2555458c8_5 e
example : tests check_a8e2555458c8_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
