import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第六十三条（节选）　自贸试验区应当坚持运用法治思维、法治方式，开展行政体制、管理机制、投资、贸易、金融等各领域的改革创新，营造市场化、法治化、国际化营商环境。
核对同一事项的多项行动记录
-/
def check_614625c854e5_63 : Rule :=
  ⟨"自贸试验区应当", ["坚持运用法治思维、法治方式", "开展行政体制、管理机制、投资、贸易、金融等各领域的改革创新", "营造市场化、法治化、国际化营商环境"]⟩
theorem rule_614625c854e5_63 (e : Evidence) :
    (review check_614625c854e5_63 e = .supported ↔
      check_614625c854e5_63.actions ≠ [] ∧ e.scope check_614625c854e5_63.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_614625c854e5_63.actions, e.action s = .yes) ∧
    (review check_614625c854e5_63 e = .gap ↔
      check_614625c854e5_63.actions ≠ [] ∧ e.scope check_614625c854e5_63.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_614625c854e5_63.actions, e.action s = .no) :=
  outcomes check_614625c854e5_63 e
example : tests check_614625c854e5_63 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第三条（节选）　省人民代表大会常务委员会讨论、决定重大事项必须坚持中国共产党的领导，坚持人民主体地位，坚持围绕中心服务大局，坚持依法履职，坚持从实际出发，促进重大决策科学化、民主化、法治化。
核对同一事项的多项行动记录
-/
def check_27f331869016_3 : Rule :=
  ⟨"省人民代表大会常务委员会讨论、决定重大事项必须", ["坚持中国共产党的领导", "坚持人民主体地位", "坚持围绕中心服务大局", "坚持依法履职", "坚持从实际出发", "促进重大决策科学化、民主化、法治化"]⟩
theorem rule_27f331869016_3 (e : Evidence) :
    (review check_27f331869016_3 e = .supported ↔
      check_27f331869016_3.actions ≠ [] ∧ e.scope check_27f331869016_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_27f331869016_3.actions, e.action s = .yes) ∧
    (review check_27f331869016_3 e = .gap ↔
      check_27f331869016_3.actions ≠ [] ∧ e.scope check_27f331869016_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_27f331869016_3.actions, e.action s = .no) :=
  outcomes check_27f331869016_3 e
example : tests check_27f331869016_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第四条（节选）　人民调解工作应当坚持调防结合、预防为主的方针，遵循自愿平等、合法合理、公平公正、便民高效的原则。
核对同一事项的多项行动记录
-/
def check_5f75d21c9deb_4 : Rule :=
  ⟨"人民调解工作应当", ["坚持调防结合、预防为主的方针", "遵循自愿平等、合法合理、公平公正、便民高效的原则"]⟩
theorem rule_5f75d21c9deb_4 (e : Evidence) :
    (review check_5f75d21c9deb_4 e = .supported ↔
      check_5f75d21c9deb_4.actions ≠ [] ∧ e.scope check_5f75d21c9deb_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5f75d21c9deb_4.actions, e.action s = .yes) ∧
    (review check_5f75d21c9deb_4 e = .gap ↔
      check_5f75d21c9deb_4.actions ≠ [] ∧ e.scope check_5f75d21c9deb_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5f75d21c9deb_4.actions, e.action s = .no) :=
  outcomes check_5f75d21c9deb_4 e
example : tests check_5f75d21c9deb_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第四十六条（节选）　历史文化名城、名镇、名村的传承与利用，应当坚持以用促保，推进活化利用，传承历史文化。
核对同一事项的多项行动记录
-/
def check_d3e0ed22b841_46 : Rule :=
  ⟨"历史文化名城、名镇、名村的传承与利用，应当", ["坚持以用促保", "推进活化利用", "传承历史文化"]⟩
theorem rule_d3e0ed22b841_46 (e : Evidence) :
    (review check_d3e0ed22b841_46 e = .supported ↔
      check_d3e0ed22b841_46.actions ≠ [] ∧ e.scope check_d3e0ed22b841_46.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d3e0ed22b841_46.actions, e.action s = .yes) ∧
    (review check_d3e0ed22b841_46 e = .gap ↔
      check_d3e0ed22b841_46.actions ≠ [] ∧ e.scope check_d3e0ed22b841_46.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d3e0ed22b841_46.actions, e.action s = .no) :=
  outcomes check_d3e0ed22b841_46 e
example : tests check_d3e0ed22b841_46 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第三条（节选）　县级以上人民代表大会常务委员会开展国有资产管理情况监督工作应当坚持党的集中统一领导，坚持正确监督、有效监督、依法监督，坚持问题导向，坚持全口径、全覆盖，确保国有资产安全。
核对同一事项的多项行动记录
-/
def check_b507347d699a_3 : Rule :=
  ⟨"县级以上人民代表大会常务委员会开展国有资产管理情况监督工作应当", ["坚持党的集中统一领导", "坚持正确监督、有效监督、依法监督", "坚持问题导向", "坚持全口径、全覆盖", "确保国有资产安全"]⟩
theorem rule_b507347d699a_3 (e : Evidence) :
    (review check_b507347d699a_3 e = .supported ↔
      check_b507347d699a_3.actions ≠ [] ∧ e.scope check_b507347d699a_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b507347d699a_3.actions, e.action s = .yes) ∧
    (review check_b507347d699a_3 e = .gap ↔
      check_b507347d699a_3.actions ≠ [] ∧ e.scope check_b507347d699a_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b507347d699a_3.actions, e.action s = .no) :=
  outcomes check_b507347d699a_3 e
example : tests check_b507347d699a_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第二十六条（节选）　人大常委会应当建立健全与同级党委、人民政府、监察委员会、人民法院、人民检察院的备案审查衔接联动机制，发挥备案审查制度合力，加强在双重备案联动、移送审查、会商协调、信息共享、能力提升等方面的配合协作，增强备案审查工作整体效能。
核对同一事项的多项行动记录
-/
def check_94ecc577ad9b_26 : Rule :=
  ⟨"人大常委会应当", ["建立健全与同级党委、人民政府、监察委员会、人民法院、人民检察院的备案审查衔接联动机制", "发挥备案审查制度合力", "加强在双重备案联动、移送审查、会商协调、信息共享、能力提升等方面的配合协作", "增强备案审查工作整体效能"]⟩
theorem rule_94ecc577ad9b_26 (e : Evidence) :
    (review check_94ecc577ad9b_26 e = .supported ↔
      check_94ecc577ad9b_26.actions ≠ [] ∧ e.scope check_94ecc577ad9b_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_94ecc577ad9b_26.actions, e.action s = .yes) ∧
    (review check_94ecc577ad9b_26 e = .gap ↔
      check_94ecc577ad9b_26.actions ≠ [] ∧ e.scope check_94ecc577ad9b_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_94ecc577ad9b_26.actions, e.action s = .no) :=
  outcomes check_94ecc577ad9b_26 e
example : tests check_94ecc577ad9b_26 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第三条（节选）　地方金融工作应当坚持党的集中统一领导，发挥市场在金融资源配置中的决定性作用，坚持审慎监管和行为监管并重，促进地方金融组织合法、自主、稳健经营，维护地方金融稳定。
核对同一事项的多项行动记录
-/
def check_7c3dff007c0a_3 : Rule :=
  ⟨"地方金融工作应当", ["坚持党的集中统一领导", "发挥市场在金融资源配置中的决定性作用", "坚持审慎监管和行为监管并重", "促进地方金融组织合法、自主、稳健经营", "维护地方金融稳定"]⟩
theorem rule_7c3dff007c0a_3 (e : Evidence) :
    (review check_7c3dff007c0a_3 e = .supported ↔
      check_7c3dff007c0a_3.actions ≠ [] ∧ e.scope check_7c3dff007c0a_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7c3dff007c0a_3.actions, e.action s = .yes) ∧
    (review check_7c3dff007c0a_3 e = .gap ↔
      check_7c3dff007c0a_3.actions ≠ [] ∧ e.scope check_7c3dff007c0a_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7c3dff007c0a_3.actions, e.action s = .no) :=
  outcomes check_7c3dff007c0a_3 e
example : tests check_7c3dff007c0a_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第四十五条（节选）　地方法人金融机构应当依法开展金融业务活动，加强经营风险防控，并接受地方金融监督管理部门有关风险防范的指导。
核对同一事项的多项行动记录
-/
def check_7c3dff007c0a_45 : Rule :=
  ⟨"地方法人金融机构应当", ["依法开展金融业务活动", "加强经营风险防控", "并接受地方金融监督管理部门有关风险防范的指导"]⟩
theorem rule_7c3dff007c0a_45 (e : Evidence) :
    (review check_7c3dff007c0a_45 e = .supported ↔
      check_7c3dff007c0a_45.actions ≠ [] ∧ e.scope check_7c3dff007c0a_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7c3dff007c0a_45.actions, e.action s = .yes) ∧
    (review check_7c3dff007c0a_45 e = .gap ↔
      check_7c3dff007c0a_45.actions ≠ [] ∧ e.scope check_7c3dff007c0a_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7c3dff007c0a_45.actions, e.action s = .no) :=
  outcomes check_7c3dff007c0a_45 e
example : tests check_7c3dff007c0a_45 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第五十五条（节选）　大数据开发应用应当坚持市场和服务导向，鼓励和引导互联网企业、行业龙头企业、基础电信企业加强资源共享和数据开放，支持企业、科研机构、高等院校等创建数字经济领域的众创空间、科技企业孵化器和加速器、大学科技园等，推动线上线下协同创新、产能共享、供应链互通，构建协同共生的数字经济产业创新生态。
核对同一事项的多项行动记录
-/
def check_81c10b79a073_55 : Rule :=
  ⟨"大数据开发应用应当", ["坚持市场和服务导向", "鼓励和引导互联网企业、行业龙头企业、基础电信企业加强资源共享和数据开放", "支持企业、科研机构、高等院校等创建数字经济领域的众创空间、科技企业孵化器和加速器、大学科技园等", "推动线上线下协同创新、产能共享、供应链互通", "构建协同共生的数字经济产业创新生态"]⟩
theorem rule_81c10b79a073_55 (e : Evidence) :
    (review check_81c10b79a073_55 e = .supported ↔
      check_81c10b79a073_55.actions ≠ [] ∧ e.scope check_81c10b79a073_55.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_81c10b79a073_55.actions, e.action s = .yes) ∧
    (review check_81c10b79a073_55 e = .gap ↔
      check_81c10b79a073_55.actions ≠ [] ∧ e.scope check_81c10b79a073_55.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_81c10b79a073_55.actions, e.action s = .no) :=
  outcomes check_81c10b79a073_55 e
example : tests check_81c10b79a073_55 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第五条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，优先执行代表职务。
核对同一事项的多项行动记录
-/
def check_b2b4f1052571_5 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", ["安排好本人的生产和工作", "优先执行代表职务"]⟩
theorem rule_b2b4f1052571_5 (e : Evidence) :
    (review check_b2b4f1052571_5 e = .supported ↔
      check_b2b4f1052571_5.actions ≠ [] ∧ e.scope check_b2b4f1052571_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b2b4f1052571_5.actions, e.action s = .yes) ∧
    (review check_b2b4f1052571_5 e = .gap ↔
      check_b2b4f1052571_5.actions ≠ [] ∧ e.scope check_b2b4f1052571_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b2b4f1052571_5.actions, e.action s = .no) :=
  outcomes check_b2b4f1052571_5 e
example : tests check_b2b4f1052571_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第十九条（节选）　建议、批评和意见应当明确具体，注重反映实际情况和问题。
核对同一事项的多项行动记录
-/
def check_b2b4f1052571_19 : Rule :=
  ⟨"建议、批评和意见应当", ["明确具体", "注重反映实际情况和问题"]⟩
theorem rule_b2b4f1052571_19 (e : Evidence) :
    (review check_b2b4f1052571_19 e = .supported ↔
      check_b2b4f1052571_19.actions ≠ [] ∧ e.scope check_b2b4f1052571_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b2b4f1052571_19.actions, e.action s = .yes) ∧
    (review check_b2b4f1052571_19 e = .gap ↔
      check_b2b4f1052571_19.actions ≠ [] ∧ e.scope check_b2b4f1052571_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b2b4f1052571_19.actions, e.action s = .no) :=
  outcomes check_b2b4f1052571_19 e
example : tests check_b2b4f1052571_19 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第六条（节选）　常务委员会行使监督职权，应当坚持和发展全过程人民民主，尊重和保障人权，维护和促进社会公平正义。
核对同一事项的多项行动记录
-/
def check_221747cf4789_6 : Rule :=
  ⟨"常务委员会行使监督职权，应当", ["坚持和发展全过程人民民主", "尊重和保障人权", "维护和促进社会公平正义"]⟩
theorem rule_221747cf4789_6 (e : Evidence) :
    (review check_221747cf4789_6 e = .supported ↔
      check_221747cf4789_6.actions ≠ [] ∧ e.scope check_221747cf4789_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_221747cf4789_6.actions, e.action s = .yes) ∧
    (review check_221747cf4789_6 e = .gap ↔
      check_221747cf4789_6.actions ≠ [] ∧ e.scope check_221747cf4789_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_221747cf4789_6.actions, e.action s = .no) :=
  outcomes check_221747cf4789_6 e
example : tests check_221747cf4789_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第二条（节选）　粮食安全工作应当坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，实施国家粮食安全战略，树立大食物观，坚持藏粮于地、藏粮于技，确保粮食生产稳定发展、口粮供给绝对安全。
核对同一事项的多项行动记录
-/
def check_835ba899f1a9_2 : Rule :=
  ⟨"粮食安全工作应当", ["坚持中国共产党的领导", "贯彻总体国家安全观", "统筹发展和安全", "实施国家粮食安全战略", "树立大食物观", "坚持藏粮于地、藏粮于技", "确保粮食生产稳定发展、口粮供给绝对安全"]⟩
theorem rule_835ba899f1a9_2 (e : Evidence) :
    (review check_835ba899f1a9_2 e = .supported ↔
      check_835ba899f1a9_2.actions ≠ [] ∧ e.scope check_835ba899f1a9_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_835ba899f1a9_2.actions, e.action s = .yes) ∧
    (review check_835ba899f1a9_2 e = .gap ↔
      check_835ba899f1a9_2.actions ≠ [] ∧ e.scope check_835ba899f1a9_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_835ba899f1a9_2.actions, e.action s = .no) :=
  outcomes check_835ba899f1a9_2 e
example : tests check_835ba899f1a9_2 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第四条（节选）　职业教育必须坚持中国共产党的领导，坚持社会主义办学方向，贯彻国家的教育方针，坚持立德树人、德技并修，坚持产教融合、校企合作，坚持面向市场、促进就业，坚持面向实践、强化能力，坚持面向人人、因材施教。
核对同一事项的多项行动记录
-/
def check_732fcf0854bd_4 : Rule :=
  ⟨"职业教育必须", ["坚持中国共产党的领导", "坚持社会主义办学方向", "贯彻国家的教育方针", "坚持立德树人、德技并修", "坚持产教融合、校企合作", "坚持面向市场、促进就业", "坚持面向实践、强化能力", "坚持面向人人、因材施教"]⟩
theorem rule_732fcf0854bd_4 (e : Evidence) :
    (review check_732fcf0854bd_4 e = .supported ↔
      check_732fcf0854bd_4.actions ≠ [] ∧ e.scope check_732fcf0854bd_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_732fcf0854bd_4.actions, e.action s = .yes) ∧
    (review check_732fcf0854bd_4 e = .gap ↔
      check_732fcf0854bd_4.actions ≠ [] ∧ e.scope check_732fcf0854bd_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_732fcf0854bd_4.actions, e.action s = .no) :=
  outcomes check_732fcf0854bd_4 e
example : tests check_732fcf0854bd_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第六条（节选）　劳动者应当树立正确的择业、就业观念，加强职业技能学习，增强职业道德，提高就业、创业能力。
核对同一事项的多项行动记录
-/
def check_561be661a124_6 : Rule :=
  ⟨"劳动者应当", ["树立正确的择业、就业观念", "加强职业技能学习", "增强职业道德", "提高就业、创业能力"]⟩
theorem rule_561be661a124_6 (e : Evidence) :
    (review check_561be661a124_6 e = .supported ↔
      check_561be661a124_6.actions ≠ [] ∧ e.scope check_561be661a124_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_561be661a124_6.actions, e.action s = .yes) ∧
    (review check_561be661a124_6 e = .gap ↔
      check_561be661a124_6.actions ≠ [] ∧ e.scope check_561be661a124_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_561be661a124_6.actions, e.action s = .no) :=
  outcomes check_561be661a124_6 e
example : tests check_561be661a124_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第六条（节选）　省无线电主管部门及其派出机构、教育、科技等部门以及科学技术协会等社团组织，应当加强无线电知识的宣传普及，增强公众保护电磁空间安全的意识，引导公众依法使用无线电频谱资源。
核对同一事项的多项行动记录
-/
def check_7b73e7fdc556_6 : Rule :=
  ⟨"省无线电主管部门及其派出机构、教育、科技等部门以及科学技术协会等社团组织，应当", ["加强无线电知识的宣传普及", "增强公众保护电磁空间安全的意识", "引导公众依法使用无线电频谱资源"]⟩
theorem rule_7b73e7fdc556_6 (e : Evidence) :
    (review check_7b73e7fdc556_6 e = .supported ↔
      check_7b73e7fdc556_6.actions ≠ [] ∧ e.scope check_7b73e7fdc556_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7b73e7fdc556_6.actions, e.action s = .yes) ∧
    (review check_7b73e7fdc556_6 e = .gap ↔
      check_7b73e7fdc556_6.actions ≠ [] ∧ e.scope check_7b73e7fdc556_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7b73e7fdc556_6.actions, e.action s = .no) :=
  outcomes check_7b73e7fdc556_6 e
example : tests check_7b73e7fdc556_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第十一条（节选）　影响过船、过木、过鱼的，建设单位应当建设与通航要求相适应的过船、过木、过鱼设施，并且保证设施的完好和正常运行。
核对同一事项的多项行动记录
-/
def check_6a6d80b280cc_11 : Rule :=
  ⟨"影响过船、过木、过鱼的，建设单位应当", ["建设与通航要求相适应的过船、过木、过鱼设施", "并且保证设施的完好和正常运行"]⟩
theorem rule_6a6d80b280cc_11 (e : Evidence) :
    (review check_6a6d80b280cc_11 e = .supported ↔
      check_6a6d80b280cc_11.actions ≠ [] ∧ e.scope check_6a6d80b280cc_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6a6d80b280cc_11.actions, e.action s = .yes) ∧
    (review check_6a6d80b280cc_11 e = .gap ↔
      check_6a6d80b280cc_11.actions ≠ [] ∧ e.scope check_6a6d80b280cc_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6a6d80b280cc_11.actions, e.action s = .no) :=
  outcomes check_6a6d80b280cc_11 e
example : tests check_6a6d80b280cc_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第二十四条（节选）　秦始皇陵的展示利用应当坚持不改变原状的原则，保存、延续其真实性、完整性和文化价值。
核对同一事项的多项行动记录
-/
def check_b8971c3d0208_24 : Rule :=
  ⟨"秦始皇陵的展示利用应当", ["坚持不改变原状的原则", "保存、延续其真实性、完整性和文化价值"]⟩
theorem rule_b8971c3d0208_24 (e : Evidence) :
    (review check_b8971c3d0208_24 e = .supported ↔
      check_b8971c3d0208_24.actions ≠ [] ∧ e.scope check_b8971c3d0208_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b8971c3d0208_24.actions, e.action s = .yes) ∧
    (review check_b8971c3d0208_24 e = .gap ↔
      check_b8971c3d0208_24.actions ≠ [] ∧ e.scope check_b8971c3d0208_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b8971c3d0208_24.actions, e.action s = .no) :=
  outcomes check_b8971c3d0208_24 e
example : tests check_b8971c3d0208_24 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第三条（节选）　秦腔艺术的保护传承发展，应当坚持党的全面领导，坚持百花齐放、百家争鸣的方针，坚持为人民服务、为社会主义服务的根本方向，弘扬中华优秀传统文化、革命文化和社会主义先进文化，培育社会主义核心价值观，坚持保护传承与创新发展并重。
核对同一事项的多项行动记录
-/
def check_e4bf013a2fbe_3 : Rule :=
  ⟨"秦腔艺术的保护传承发展，应当", ["坚持党的全面领导", "坚持百花齐放、百家争鸣的方针", "坚持为人民服务、为社会主义服务的根本方向", "弘扬中华优秀传统文化、革命文化和社会主义先进文化", "培育社会主义核心价值观", "坚持保护传承与创新发展并重"]⟩
theorem rule_e4bf013a2fbe_3 (e : Evidence) :
    (review check_e4bf013a2fbe_3 e = .supported ↔
      check_e4bf013a2fbe_3.actions ≠ [] ∧ e.scope check_e4bf013a2fbe_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e4bf013a2fbe_3.actions, e.action s = .yes) ∧
    (review check_e4bf013a2fbe_3 e = .gap ↔
      check_e4bf013a2fbe_3.actions ≠ [] ∧ e.scope check_e4bf013a2fbe_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e4bf013a2fbe_3.actions, e.action s = .no) :=
  outcomes check_e4bf013a2fbe_3 e
example : tests check_e4bf013a2fbe_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第二十二条（节选）　黄帝陵相关非物质文化遗产的保护，应当注重其真实性、整体性和传承性，增强中华民族的文化认同。
核对同一事项的多项行动记录
-/
def check_8a1329c7f4f4_22 : Rule :=
  ⟨"黄帝陵相关非物质文化遗产的保护，应当", ["注重其真实性、整体性和传承性", "增强中华民族的文化认同"]⟩
theorem rule_8a1329c7f4f4_22 (e : Evidence) :
    (review check_8a1329c7f4f4_22 e = .supported ↔
      check_8a1329c7f4f4_22.actions ≠ [] ∧ e.scope check_8a1329c7f4f4_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8a1329c7f4f4_22.actions, e.action s = .yes) ∧
    (review check_8a1329c7f4f4_22 e = .gap ↔
      check_8a1329c7f4f4_22.actions ≠ [] ∧ e.scope check_8a1329c7f4f4_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8a1329c7f4f4_22.actions, e.action s = .no) :=
  outcomes check_8a1329c7f4f4_22 e
example : tests check_8a1329c7f4f4_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
