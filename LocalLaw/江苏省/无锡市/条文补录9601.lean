import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第二十一条（节选）　常务委员会组成人员应当听取人民群众的意见和建议，参加统一组织的调研等活动，认真研究法规草案，做好审议发言准备。
核对同一事项的多项行动记录
-/
def check_277a9dd402aa_21 : Rule :=
  ⟨"常务委员会组成人员应当", ["听取人民群众的意见和建议", "参加统一组织的调研等活动", "认真研究法规草案", "做好审议发言准备"]⟩
theorem rule_277a9dd402aa_21 (e : Evidence) :
    (review check_277a9dd402aa_21 e = .supported ↔
      check_277a9dd402aa_21.actions ≠ [] ∧ e.scope check_277a9dd402aa_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_277a9dd402aa_21.actions, e.action s = .yes) ∧
    (review check_277a9dd402aa_21 e = .gap ↔
      check_277a9dd402aa_21.actions ≠ [] ∧ e.scope check_277a9dd402aa_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_277a9dd402aa_21.actions, e.action s = .no) :=
  outcomes check_277a9dd402aa_21 e
example : tests check_277a9dd402aa_21 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第三条（节选）　开展和美乡村工作应当坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持城乡融合发展，坚持因地制宜、规划先行、循序渐进。
核对同一事项的多项行动记录
-/
def check_11cef00b7965_3 : Rule :=
  ⟨"开展和美乡村工作应当", ["坚持农业农村优先发展", "坚持农民主体地位", "坚持人与自然和谐共生", "坚持改革创新", "坚持城乡融合发展", "坚持因地制宜、规划先行、循序渐进"]⟩
theorem rule_11cef00b7965_3 (e : Evidence) :
    (review check_11cef00b7965_3 e = .supported ↔
      check_11cef00b7965_3.actions ≠ [] ∧ e.scope check_11cef00b7965_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_11cef00b7965_3.actions, e.action s = .yes) ∧
    (review check_11cef00b7965_3 e = .gap ↔
      check_11cef00b7965_3.actions ≠ [] ∧ e.scope check_11cef00b7965_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_11cef00b7965_3.actions, e.action s = .no) :=
  outcomes check_11cef00b7965_3 e
example : tests check_11cef00b7965_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第九条（节选）　国家机关、企业事业单位、社会组织和新闻媒体等应当广泛开展居家养老服务宣传，弘扬孝亲敬老、养老助老优秀传统文化。
核对同一事项的多项行动记录
-/
def check_61d4f2868fa2_9 : Rule :=
  ⟨"国家机关、企业事业单位、社会组织和新闻媒体等应当", ["广泛开展居家养老服务宣传", "弘扬孝亲敬老、养老助老优秀传统文化"]⟩
theorem rule_61d4f2868fa2_9 (e : Evidence) :
    (review check_61d4f2868fa2_9 e = .supported ↔
      check_61d4f2868fa2_9.actions ≠ [] ∧ e.scope check_61d4f2868fa2_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_61d4f2868fa2_9.actions, e.action s = .yes) ∧
    (review check_61d4f2868fa2_9 e = .gap ↔
      check_61d4f2868fa2_9.actions ≠ [] ∧ e.scope check_61d4f2868fa2_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_61d4f2868fa2_9.actions, e.action s = .no) :=
  outcomes check_61d4f2868fa2_9 e
example : tests check_61d4f2868fa2_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第三条（节选）　开发区人大工作应当坚持中国共产党的领导，坚持依法组织开展，坚持以人民为中心，坚持服务发展大局。
核对同一事项的多项行动记录
-/
def check_c940665d0840_3 : Rule :=
  ⟨"开发区人大工作应当", ["坚持中国共产党的领导", "坚持依法组织开展", "坚持以人民为中心", "坚持服务发展大局"]⟩
theorem rule_c940665d0840_3 (e : Evidence) :
    (review check_c940665d0840_3 e = .supported ↔
      check_c940665d0840_3.actions ≠ [] ∧ e.scope check_c940665d0840_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c940665d0840_3.actions, e.action s = .yes) ∧
    (review check_c940665d0840_3 e = .gap ↔
      check_c940665d0840_3.actions ≠ [] ∧ e.scope check_c940665d0840_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c940665d0840_3.actions, e.action s = .no) :=
  outcomes check_c940665d0840_3 e
example : tests check_c940665d0840_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第三条（节选）　科技创新促进活动应当坚持面向世界科技前沿、经济主战场、国家重大需求和人民生命健康，贯彻国家战略部署和中长期科技发展规划，加强政府引导，发挥企业、高等学校和科研院所等作用，促进创新主体间的协同，推动科技人才、创新载体、知识产权、科技金融等创新要素集聚提升，构建贯通科学研究、技术创新、成果产业化全过程的创新生态链。
核对同一事项的多项行动记录
-/
def check_89eadd110cc4_3 : Rule :=
  ⟨"科技创新促进活动应当", ["坚持面向世界科技前沿、经济主战场、国家重大需求和人民生命健康", "贯彻国家战略部署和中长期科技发展规划", "加强政府引导", "发挥企业、高等学校和科研院所等作用", "促进创新主体间的协同", "推动科技人才、创新载体、知识产权、科技金融等创新要素集聚提升", "构建贯通科学研究、技术创新、成果产业化全过程的创新生态链"]⟩
theorem rule_89eadd110cc4_3 (e : Evidence) :
    (review check_89eadd110cc4_3 e = .supported ↔
      check_89eadd110cc4_3.actions ≠ [] ∧ e.scope check_89eadd110cc4_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_89eadd110cc4_3.actions, e.action s = .yes) ∧
    (review check_89eadd110cc4_3 e = .gap ↔
      check_89eadd110cc4_3.actions ≠ [] ∧ e.scope check_89eadd110cc4_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_89eadd110cc4_3.actions, e.action s = .no) :=
  outcomes check_89eadd110cc4_3 e
example : tests check_89eadd110cc4_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第四条（节选）　职业教育必须坚持中国共产党的领导，坚持社会主义办学方向，贯彻国家的教育方针，坚持立德树人、德技并修，坚持产教融合、校企合作，坚持面向市场、促进就业，坚持面向实践、强化能力，坚持面向人人、因材施教。
核对同一事项的多项行动记录
-/
def check_1b9d89d6a25f_4 : Rule :=
  ⟨"职业教育必须", ["坚持中国共产党的领导", "坚持社会主义办学方向", "贯彻国家的教育方针", "坚持立德树人、德技并修", "坚持产教融合、校企合作", "坚持面向市场、促进就业", "坚持面向实践、强化能力", "坚持面向人人、因材施教"]⟩
theorem rule_1b9d89d6a25f_4 (e : Evidence) :
    (review check_1b9d89d6a25f_4 e = .supported ↔
      check_1b9d89d6a25f_4.actions ≠ [] ∧ e.scope check_1b9d89d6a25f_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1b9d89d6a25f_4.actions, e.action s = .yes) ∧
    (review check_1b9d89d6a25f_4 e = .gap ↔
      check_1b9d89d6a25f_4.actions ≠ [] ∧ e.scope check_1b9d89d6a25f_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1b9d89d6a25f_4.actions, e.action s = .no) :=
  outcomes check_1b9d89d6a25f_4 e
example : tests check_1b9d89d6a25f_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第三条（节选）　锡剧保护传承应当坚持以社会主义核心价值观为引领，贯彻积极保护、融合创新、传承发展的方针，坚持政府主导、部门协同、社会参与的原则。
核对同一事项的多项行动记录
-/
def check_dfae19bd5462_3 : Rule :=
  ⟨"锡剧保护传承应当", ["坚持以社会主义核心价值观为引领", "贯彻积极保护、融合创新、传承发展的方针", "坚持政府主导、部门协同、社会参与的原则"]⟩
theorem rule_dfae19bd5462_3 (e : Evidence) :
    (review check_dfae19bd5462_3 e = .supported ↔
      check_dfae19bd5462_3.actions ≠ [] ∧ e.scope check_dfae19bd5462_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dfae19bd5462_3.actions, e.action s = .yes) ∧
    (review check_dfae19bd5462_3 e = .gap ↔
      check_dfae19bd5462_3.actions ≠ [] ∧ e.scope check_dfae19bd5462_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dfae19bd5462_3.actions, e.action s = .no) :=
  outcomes check_dfae19bd5462_3 e
example : tests check_dfae19bd5462_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
