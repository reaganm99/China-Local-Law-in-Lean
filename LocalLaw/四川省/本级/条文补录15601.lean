import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第四十条（节选）　推动基于铁路运单多式联运单证的制度创新，建设多式联运物流监管中心、陆空物流分拨中心、海外物流节点和海外仓，探索多式联运一单制。
地方行动与政策成效分开记录
-/
def check_ad3144615eaa_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "基于铁路运单多式联运单证的制度创新，建设多式联运物流监管中心、陆空物流分拨中心、海外物流节点和海外仓，探索多式联运一单制"⟩
theorem rule_ad3144615eaa_40 (e : Evidence) (f : String → Fact) :
    ((review check_ad3144615eaa_40 e).1 = .recorded ↔
      check_ad3144615eaa_40.verbs ≠ [] ∧ e.scope check_ad3144615eaa_40.context = .yes ∧
      e.sameSubject check_ad3144615eaa_40.subject = .yes ∧
      ∀ v ∈ check_ad3144615eaa_40.verbs, e.measure v check_ad3144615eaa_40.subject = .yes) ∧
    review check_ad3144615eaa_40 {e with outcome := f} = ((review check_ad3144615eaa_40 e).1, f check_ad3144615eaa_40.subject) :=
  ⟨recorded_iff check_ad3144615eaa_40 e, outcome_independent check_ad3144615eaa_40 e f⟩
example : tests check_ad3144615eaa_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第二十条（节选）　支持企业、高等院校、科研院所等创新主体建设国家产业创新中心、技术创新中心、制造业创新中心等重大平台，开展面向行业共性问题的应用基础研究和产业化应用。
地方行动与政策成效分开记录
-/
def check_58ca21d3338a_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业、高等院校、科研院所等创新主体建设国家产业创新中心、技术创新中心、制造业创新中心等重大平台，开展面向行业共性问题的应用基础研究和产业化应用"⟩
theorem rule_58ca21d3338a_20 (e : Evidence) (f : String → Fact) :
    ((review check_58ca21d3338a_20 e).1 = .recorded ↔
      check_58ca21d3338a_20.verbs ≠ [] ∧ e.scope check_58ca21d3338a_20.context = .yes ∧
      e.sameSubject check_58ca21d3338a_20.subject = .yes ∧
      ∀ v ∈ check_58ca21d3338a_20.verbs, e.measure v check_58ca21d3338a_20.subject = .yes) ∧
    review check_58ca21d3338a_20 {e with outcome := f} = ((review check_58ca21d3338a_20 e).1, f check_58ca21d3338a_20.subject) :=
  ⟨recorded_iff check_58ca21d3338a_20 e, outcome_independent check_58ca21d3338a_20 e f⟩
example : tests check_58ca21d3338a_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第三条（节选）　本省将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，强化财税支持、融资促进、创业扶持、创新支持、服务保障、权益保护，对中小企业特别是小型微型企业加大政策扶持和精准服务力度，为中小企业创立和发展营造良好环境。
地方行动与政策成效分开记录
-/
def check_34ba5e16deec_3 : Rule :=
  ⟨"本省将促进中小企业", ["发展"], "作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，强化财税支持、融资促进、创业扶持、创新支持、服务保障、权益保护，对中小企业特别是小型微型企业加大政策扶持和精准服务力度，为中小企业创立和发展营造良好环境"⟩
theorem rule_34ba5e16deec_3 (e : Evidence) (f : String → Fact) :
    ((review check_34ba5e16deec_3 e).1 = .recorded ↔
      check_34ba5e16deec_3.verbs ≠ [] ∧ e.scope check_34ba5e16deec_3.context = .yes ∧
      e.sameSubject check_34ba5e16deec_3.subject = .yes ∧
      ∀ v ∈ check_34ba5e16deec_3.verbs, e.measure v check_34ba5e16deec_3.subject = .yes) ∧
    review check_34ba5e16deec_3 {e with outcome := f} = ((review check_34ba5e16deec_3 e).1, f check_34ba5e16deec_3.subject) :=
  ⟨recorded_iff check_34ba5e16deec_3 e, outcome_independent check_34ba5e16deec_3 e f⟩
example : tests check_34ba5e16deec_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第八条（节选）　实行家庭承包方式承包的农村土地，耕地的承包期为三十年，草地的承包期为三十年至五十年，林地的承包期为三十年至七十年。
地方行动与政策成效分开记录
-/
def check_80fe59cdfa5f_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "家庭承包方式承包的农村土地，耕地的承包期为三十年，草地的承包期为三十年至五十年，林地的承包期为三十年至七十年"⟩
theorem rule_80fe59cdfa5f_8 (e : Evidence) (f : String → Fact) :
    ((review check_80fe59cdfa5f_8 e).1 = .recorded ↔
      check_80fe59cdfa5f_8.verbs ≠ [] ∧ e.scope check_80fe59cdfa5f_8.context = .yes ∧
      e.sameSubject check_80fe59cdfa5f_8.subject = .yes ∧
      ∀ v ∈ check_80fe59cdfa5f_8.verbs, e.measure v check_80fe59cdfa5f_8.subject = .yes) ∧
    review check_80fe59cdfa5f_8 {e with outcome := f} = ((review check_80fe59cdfa5f_8 e).1, f check_80fe59cdfa5f_8.subject) :=
  ⟨recorded_iff check_80fe59cdfa5f_8 e, outcome_independent check_80fe59cdfa5f_8 e f⟩
example : tests check_80fe59cdfa5f_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第七条（节选）　工会推动产业工人队伍建设改革，提高产业工人队伍整体素质，发挥产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，造就一支有理想守信念、懂技术会创新、敢担当讲奉献的宏大产业工人队伍。
地方行动与政策成效分开记录
-/
def check_77dc3832dd4d_7 : Rule :=
  ⟨"工会", ["推动"], "产业工人队伍建设改革，提高产业工人队伍整体素质，发挥产业工人骨干作用，维护产业工人合法权益，保障产业工人主人翁地位，造就一支有理想守信念、懂技术会创新、敢担当讲奉献的宏大产业工人队伍"⟩
theorem rule_77dc3832dd4d_7 (e : Evidence) (f : String → Fact) :
    ((review check_77dc3832dd4d_7 e).1 = .recorded ↔
      check_77dc3832dd4d_7.verbs ≠ [] ∧ e.scope check_77dc3832dd4d_7.context = .yes ∧
      e.sameSubject check_77dc3832dd4d_7.subject = .yes ∧
      ∀ v ∈ check_77dc3832dd4d_7.verbs, e.measure v check_77dc3832dd4d_7.subject = .yes) ∧
    review check_77dc3832dd4d_7 {e with outcome := f} = ((review check_77dc3832dd4d_7 e).1, f check_77dc3832dd4d_7.subject) :=
  ⟨recorded_iff check_77dc3832dd4d_7 e, outcome_independent check_77dc3832dd4d_7 e f⟩
example : tests check_77dc3832dd4d_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第二十六条（节选）　县级以上地方总工会、产业工会设立工会劳动保护监督检查员；
地方行动与政策成效分开记录
-/
def check_77dc3832dd4d_26 : Rule :=
  ⟨"县级以上地方总工会、产业工会", ["设立"], "工会劳动保护监督检查员"⟩
theorem rule_77dc3832dd4d_26 (e : Evidence) (f : String → Fact) :
    ((review check_77dc3832dd4d_26 e).1 = .recorded ↔
      check_77dc3832dd4d_26.verbs ≠ [] ∧ e.scope check_77dc3832dd4d_26.context = .yes ∧
      e.sameSubject check_77dc3832dd4d_26.subject = .yes ∧
      ∀ v ∈ check_77dc3832dd4d_26.verbs, e.measure v check_77dc3832dd4d_26.subject = .yes) ∧
    review check_77dc3832dd4d_26 {e with outcome := f} = ((review check_77dc3832dd4d_26 e).1, f check_77dc3832dd4d_26.subject) :=
  ⟨recorded_iff check_77dc3832dd4d_26 e, outcome_independent check_77dc3832dd4d_26 e f⟩
example : tests check_77dc3832dd4d_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第二十一条（节选）　提倡对草原鼠虫害实行生物防治，采取有效措施保护猛禽、狐狸、蛇等草原鼠虫天敌类野生动物。
地方行动与政策成效分开记录
-/
def check_ab01a316147c_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["提倡"], "对草原鼠虫害实行生物防治，采取有效措施保护猛禽、狐狸、蛇等草原鼠虫天敌类野生动物"⟩
theorem rule_ab01a316147c_21 (e : Evidence) (f : String → Fact) :
    ((review check_ab01a316147c_21 e).1 = .recorded ↔
      check_ab01a316147c_21.verbs ≠ [] ∧ e.scope check_ab01a316147c_21.context = .yes ∧
      e.sameSubject check_ab01a316147c_21.subject = .yes ∧
      ∀ v ∈ check_ab01a316147c_21.verbs, e.measure v check_ab01a316147c_21.subject = .yes) ∧
    review check_ab01a316147c_21 {e with outcome := f} = ((review check_ab01a316147c_21 e).1, f check_ab01a316147c_21.subject) :=
  ⟨recorded_iff check_ab01a316147c_21 e, outcome_independent check_ab01a316147c_21 e f⟩
example : tests check_ab01a316147c_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第九条（节选）　加强野生动物保护的宣传教育和科学知识普及工作。
地方行动与政策成效分开记录
-/
def check_03e2e02345c9_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "野生动物保护的宣传教育和科学知识普及工作"⟩
theorem rule_03e2e02345c9_9 (e : Evidence) (f : String → Fact) :
    ((review check_03e2e02345c9_9 e).1 = .recorded ↔
      check_03e2e02345c9_9.verbs ≠ [] ∧ e.scope check_03e2e02345c9_9.context = .yes ∧
      e.sameSubject check_03e2e02345c9_9.subject = .yes ∧
      ∀ v ∈ check_03e2e02345c9_9.verbs, e.measure v check_03e2e02345c9_9.subject = .yes) ∧
    review check_03e2e02345c9_9 {e with outcome := f} = ((review check_03e2e02345c9_9 e).1, f check_03e2e02345c9_9.subject) :=
  ⟨recorded_iff check_03e2e02345c9_9 e, outcome_independent check_03e2e02345c9_9 e f⟩
example : tests check_03e2e02345c9_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第三十五条（节选）　加强三星堆遗址相关知识产权保护、管理工作，依法查处侵犯三星堆遗址相关知识产权的违法行为。
地方行动与政策成效分开记录
-/
def check_510d09dfe268_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "三星堆遗址相关知识产权保护、管理工作，依法查处侵犯三星堆遗址相关知识产权的违法行为"⟩
theorem rule_510d09dfe268_35 (e : Evidence) (f : String → Fact) :
    ((review check_510d09dfe268_35 e).1 = .recorded ↔
      check_510d09dfe268_35.verbs ≠ [] ∧ e.scope check_510d09dfe268_35.context = .yes ∧
      e.sameSubject check_510d09dfe268_35.subject = .yes ∧
      ∀ v ∈ check_510d09dfe268_35.verbs, e.measure v check_510d09dfe268_35.subject = .yes) ∧
    review check_510d09dfe268_35 {e with outcome := f} = ((review check_510d09dfe268_35 e).1, f check_510d09dfe268_35.subject) :=
  ⟨recorded_iff check_510d09dfe268_35 e, outcome_independent check_510d09dfe268_35 e f⟩
example : tests check_510d09dfe268_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第三十六条（节选）　建立健全人才培养、使用、评价和激励机制，加强考古、研究、保护修复、陈列展览、宣传教育、文化创意等专业人才的培养和引进。
地方行动与政策成效分开记录
-/
def check_510d09dfe268_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "人才培养、使用、评价和激励机制，加强考古、研究、保护修复、陈列展览、宣传教育、文化创意等专业人才的培养和引进"⟩
theorem rule_510d09dfe268_36 (e : Evidence) (f : String → Fact) :
    ((review check_510d09dfe268_36 e).1 = .recorded ↔
      check_510d09dfe268_36.verbs ≠ [] ∧ e.scope check_510d09dfe268_36.context = .yes ∧
      e.sameSubject check_510d09dfe268_36.subject = .yes ∧
      ∀ v ∈ check_510d09dfe268_36.verbs, e.measure v check_510d09dfe268_36.subject = .yes) ∧
    review check_510d09dfe268_36 {e with outcome := f} = ((review check_510d09dfe268_36 e).1, f check_510d09dfe268_36.subject) :=
  ⟨recorded_iff check_510d09dfe268_36 e, outcome_independent check_510d09dfe268_36 e f⟩
example : tests check_510d09dfe268_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第三十七条（节选）　加强三星堆遗址与金沙遗址在保护管理机制、考古发掘、科学研究、文物保护、陈列展览、价值阐释、公众参与、文化创意产品开发等方面的合作协作。
地方行动与政策成效分开记录
-/
def check_510d09dfe268_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "三星堆遗址与金沙遗址在保护管理机制、考古发掘、科学研究、文物保护、陈列展览、价值阐释、公众参与、文化创意产品开发等方面的合作协作"⟩
theorem rule_510d09dfe268_37 (e : Evidence) (f : String → Fact) :
    ((review check_510d09dfe268_37 e).1 = .recorded ↔
      check_510d09dfe268_37.verbs ≠ [] ∧ e.scope check_510d09dfe268_37.context = .yes ∧
      e.sameSubject check_510d09dfe268_37.subject = .yes ∧
      ∀ v ∈ check_510d09dfe268_37.verbs, e.measure v check_510d09dfe268_37.subject = .yes) ∧
    review check_510d09dfe268_37 {e with outcome := f} = ((review check_510d09dfe268_37 e).1, f check_510d09dfe268_37.subject) :=
  ⟨recorded_iff check_510d09dfe268_37 e, outcome_independent check_510d09dfe268_37 e f⟩
example : tests check_510d09dfe268_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第十一条（节选）　实行继续教育登记制度。
地方行动与政策成效分开记录
-/
def check_0330694142d5_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "继续教育登记制度"⟩
theorem rule_0330694142d5_11 (e : Evidence) (f : String → Fact) :
    ((review check_0330694142d5_11 e).1 = .recorded ↔
      check_0330694142d5_11.verbs ≠ [] ∧ e.scope check_0330694142d5_11.context = .yes ∧
      e.sameSubject check_0330694142d5_11.subject = .yes ∧
      ∀ v ∈ check_0330694142d5_11.verbs, e.measure v check_0330694142d5_11.subject = .yes) ∧
    review check_0330694142d5_11 {e with outcome := f} = ((review check_0330694142d5_11 e).1, f check_0330694142d5_11.subject) :=
  ⟨recorded_iff check_0330694142d5_11 e, outcome_independent check_0330694142d5_11 e f⟩
example : tests check_0330694142d5_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第十五条（节选）　支持中医医疗机构牵头组建或者参与各类医疗联合体建设，支持探索建立中医医疗联合体网络。
地方行动与政策成效分开记录
-/
def check_269e820c5cf3_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "中医医疗机构牵头组建或者参与各类医疗联合体建设，支持探索建立中医医疗联合体网络"⟩
theorem rule_269e820c5cf3_15 (e : Evidence) (f : String → Fact) :
    ((review check_269e820c5cf3_15 e).1 = .recorded ↔
      check_269e820c5cf3_15.verbs ≠ [] ∧ e.scope check_269e820c5cf3_15.context = .yes ∧
      e.sameSubject check_269e820c5cf3_15.subject = .yes ∧
      ∀ v ∈ check_269e820c5cf3_15.verbs, e.measure v check_269e820c5cf3_15.subject = .yes) ∧
    review check_269e820c5cf3_15 {e with outcome := f} = ((review check_269e820c5cf3_15 e).1, f check_269e820c5cf3_15.subject) :=
  ⟨recorded_iff check_269e820c5cf3_15 e, outcome_independent check_269e820c5cf3_15 e f⟩
example : tests check_269e820c5cf3_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第三十条（节选）　实行中医药教育的全行业管理。
地方行动与政策成效分开记录
-/
def check_269e820c5cf3_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "中医药教育的全行业管理"⟩
theorem rule_269e820c5cf3_30 (e : Evidence) (f : String → Fact) :
    ((review check_269e820c5cf3_30 e).1 = .recorded ↔
      check_269e820c5cf3_30.verbs ≠ [] ∧ e.scope check_269e820c5cf3_30.context = .yes ∧
      e.sameSubject check_269e820c5cf3_30.subject = .yes ∧
      ∀ v ∈ check_269e820c5cf3_30.verbs, e.measure v check_269e820c5cf3_30.subject = .yes) ∧
    review check_269e820c5cf3_30 {e with outcome := f} = ((review check_269e820c5cf3_30 e).1, f check_269e820c5cf3_30.subject) :=
  ⟨recorded_iff check_269e820c5cf3_30 e, outcome_independent check_269e820c5cf3_30 e f⟩
example : tests check_269e820c5cf3_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第三十一条（节选）　建立中医药院校教育、毕业后教育、继续教育相结合，师承教育贯穿始终的中医药人才培养体系。
地方行动与政策成效分开记录
-/
def check_269e820c5cf3_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "中医药院校教育、毕业后教育、继续教育相结合，师承教育贯穿始终的中医药人才培养体系"⟩
theorem rule_269e820c5cf3_31 (e : Evidence) (f : String → Fact) :
    ((review check_269e820c5cf3_31 e).1 = .recorded ↔
      check_269e820c5cf3_31.verbs ≠ [] ∧ e.scope check_269e820c5cf3_31.context = .yes ∧
      e.sameSubject check_269e820c5cf3_31.subject = .yes ∧
      ∀ v ∈ check_269e820c5cf3_31.verbs, e.measure v check_269e820c5cf3_31.subject = .yes) ∧
    review check_269e820c5cf3_31 {e with outcome := f} = ((review check_269e820c5cf3_31 e).1, f check_269e820c5cf3_31.subject) :=
  ⟨recorded_iff check_269e820c5cf3_31 e, outcome_independent check_269e820c5cf3_31 e f⟩
example : tests check_269e820c5cf3_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第三十六条（节选）　加强对经典名方、民间验方的药理研究和使用情况总结。
地方行动与政策成效分开记录
-/
def check_269e820c5cf3_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对经典名方、民间验方的药理研究和使用情况总结"⟩
theorem rule_269e820c5cf3_36 (e : Evidence) (f : String → Fact) :
    ((review check_269e820c5cf3_36 e).1 = .recorded ↔
      check_269e820c5cf3_36.verbs ≠ [] ∧ e.scope check_269e820c5cf3_36.context = .yes ∧
      e.sameSubject check_269e820c5cf3_36.subject = .yes ∧
      ∀ v ∈ check_269e820c5cf3_36.verbs, e.measure v check_269e820c5cf3_36.subject = .yes) ∧
    review check_269e820c5cf3_36 {e with outcome := f} = ((review check_269e820c5cf3_36 e).1, f check_269e820c5cf3_36.subject) :=
  ⟨recorded_iff check_269e820c5cf3_36 e, outcome_independent check_269e820c5cf3_36 e f⟩
example : tests check_269e820c5cf3_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第三十七条（节选）　支持中药配方颗粒等中药饮片的研究、生产和使用。
地方行动与政策成效分开记录
-/
def check_269e820c5cf3_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "中药配方颗粒等中药饮片的研究、生产和使用"⟩
theorem rule_269e820c5cf3_37 (e : Evidence) (f : String → Fact) :
    ((review check_269e820c5cf3_37 e).1 = .recorded ↔
      check_269e820c5cf3_37.verbs ≠ [] ∧ e.scope check_269e820c5cf3_37.context = .yes ∧
      e.sameSubject check_269e820c5cf3_37.subject = .yes ∧
      ∀ v ∈ check_269e820c5cf3_37.verbs, e.measure v check_269e820c5cf3_37.subject = .yes) ∧
    review check_269e820c5cf3_37 {e with outcome := f} = ((review check_269e820c5cf3_37 e).1, f check_269e820c5cf3_37.subject) :=
  ⟨recorded_iff check_269e820c5cf3_37 e, outcome_independent check_269e820c5cf3_37 e f⟩
example : tests check_269e820c5cf3_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第四十五条（节选）　建立政府对符合条件的中医医疗机构的补偿机制，制定有利于促进中医医疗机构发挥中医药特色医疗服务的补偿办法。
地方行动与政策成效分开记录
-/
def check_269e820c5cf3_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "政府对符合条件的中医医疗机构的补偿机制，制定有利于促进中医医疗机构发挥中医药特色医疗服务的补偿办法"⟩
theorem rule_269e820c5cf3_45 (e : Evidence) (f : String → Fact) :
    ((review check_269e820c5cf3_45 e).1 = .recorded ↔
      check_269e820c5cf3_45.verbs ≠ [] ∧ e.scope check_269e820c5cf3_45.context = .yes ∧
      e.sameSubject check_269e820c5cf3_45.subject = .yes ∧
      ∀ v ∈ check_269e820c5cf3_45.verbs, e.measure v check_269e820c5cf3_45.subject = .yes) ∧
    review check_269e820c5cf3_45 {e with outcome := f} = ((review check_269e820c5cf3_45 e).1, f check_269e820c5cf3_45.subject) :=
  ⟨recorded_iff check_269e820c5cf3_45 e, outcome_independent check_269e820c5cf3_45 e f⟩
example : tests check_269e820c5cf3_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第五十条（节选）　支持社会力量举办中医医疗机构，优先支持社会力量举办非营利性中医医疗机构，鼓励有条件的医疗机构设置中医药科室。
地方行动与政策成效分开记录
-/
def check_269e820c5cf3_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "社会力量举办中医医疗机构，优先支持社会力量举办非营利性中医医疗机构，鼓励有条件的医疗机构设置中医药科室"⟩
theorem rule_269e820c5cf3_50 (e : Evidence) (f : String → Fact) :
    ((review check_269e820c5cf3_50 e).1 = .recorded ↔
      check_269e820c5cf3_50.verbs ≠ [] ∧ e.scope check_269e820c5cf3_50.context = .yes ∧
      e.sameSubject check_269e820c5cf3_50.subject = .yes ∧
      ∀ v ∈ check_269e820c5cf3_50.verbs, e.measure v check_269e820c5cf3_50.subject = .yes) ∧
    review check_269e820c5cf3_50 {e with outcome := f} = ((review check_269e820c5cf3_50 e).1, f check_269e820c5cf3_50.subject) :=
  ⟨recorded_iff check_269e820c5cf3_50 e, outcome_independent check_269e820c5cf3_50 e f⟩
example : tests check_269e820c5cf3_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第五十一条（节选）　建立中医药统计监测制度、绩效评估制度和监督考核制度。
地方行动与政策成效分开记录
-/
def check_269e820c5cf3_51 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "中医药统计监测制度、绩效评估制度和监督考核制度"⟩
theorem rule_269e820c5cf3_51 (e : Evidence) (f : String → Fact) :
    ((review check_269e820c5cf3_51 e).1 = .recorded ↔
      check_269e820c5cf3_51.verbs ≠ [] ∧ e.scope check_269e820c5cf3_51.context = .yes ∧
      e.sameSubject check_269e820c5cf3_51.subject = .yes ∧
      ∀ v ∈ check_269e820c5cf3_51.verbs, e.measure v check_269e820c5cf3_51.subject = .yes) ∧
    review check_269e820c5cf3_51 {e with outcome := f} = ((review check_269e820c5cf3_51 e).1, f check_269e820c5cf3_51.subject) :=
  ⟨recorded_iff check_269e820c5cf3_51 e, outcome_independent check_269e820c5cf3_51 e f⟩
example : tests check_269e820c5cf3_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第五十二条（节选）　加强中医药信息化建设，建立中医药数据中心平台，促进互联网技术在中医药各领域的运用。
地方行动与政策成效分开记录
-/
def check_269e820c5cf3_52 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "中医药信息化建设，建立中医药数据中心平台，促进互联网技术在中医药各领域的运用"⟩
theorem rule_269e820c5cf3_52 (e : Evidence) (f : String → Fact) :
    ((review check_269e820c5cf3_52 e).1 = .recorded ↔
      check_269e820c5cf3_52.verbs ≠ [] ∧ e.scope check_269e820c5cf3_52.context = .yes ∧
      e.sameSubject check_269e820c5cf3_52.subject = .yes ∧
      ∀ v ∈ check_269e820c5cf3_52.verbs, e.measure v check_269e820c5cf3_52.subject = .yes) ∧
    review check_269e820c5cf3_52 {e with outcome := f} = ((review check_269e820c5cf3_52 e).1, f check_269e820c5cf3_52.subject) :=
  ⟨recorded_iff check_269e820c5cf3_52 e, outcome_independent check_269e820c5cf3_52 e f⟩
example : tests check_269e820c5cf3_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第二条（节选）　省人民代表大会坚持党的领导、人民当家作主、依法治国有机统一，坚持和发展全过程人民民主，实行民主集中制的原则。
地方行动与政策成效分开记录
-/
def check_9e9f764b8b56_2 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "党的领导、人民当家作主、依法治国有机统一，坚持和发展全过程人民民主，实行民主集中制的原则"⟩
theorem rule_9e9f764b8b56_2 (e : Evidence) (f : String → Fact) :
    ((review check_9e9f764b8b56_2 e).1 = .recorded ↔
      check_9e9f764b8b56_2.verbs ≠ [] ∧ e.scope check_9e9f764b8b56_2.context = .yes ∧
      e.sameSubject check_9e9f764b8b56_2.subject = .yes ∧
      ∀ v ∈ check_9e9f764b8b56_2.verbs, e.measure v check_9e9f764b8b56_2.subject = .yes) ∧
    review check_9e9f764b8b56_2 {e with outcome := f} = ((review check_9e9f764b8b56_2 e).1, f check_9e9f764b8b56_2.subject) :=
  ⟨recorded_iff check_9e9f764b8b56_2 e, outcome_independent check_9e9f764b8b56_2 e f⟩
example : tests check_9e9f764b8b56_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第三十四条（节选）　完善信用监管体系，建立健全信用信息披露制度和失信联合惩戒、信用修复机制。
地方行动与政策成效分开记录
-/
def check_09cb5b8524e2_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "信用监管体系，建立健全信用信息披露制度和失信联合惩戒、信用修复机制"⟩
theorem rule_09cb5b8524e2_34 (e : Evidence) (f : String → Fact) :
    ((review check_09cb5b8524e2_34 e).1 = .recorded ↔
      check_09cb5b8524e2_34.verbs ≠ [] ∧ e.scope check_09cb5b8524e2_34.context = .yes ∧
      e.sameSubject check_09cb5b8524e2_34.subject = .yes ∧
      ∀ v ∈ check_09cb5b8524e2_34.verbs, e.measure v check_09cb5b8524e2_34.subject = .yes) ∧
    review check_09cb5b8524e2_34 {e with outcome := f} = ((review check_09cb5b8524e2_34 e).1, f check_09cb5b8524e2_34.subject) :=
  ⟨recorded_iff check_09cb5b8524e2_34 e, outcome_independent check_09cb5b8524e2_34 e f⟩
example : tests check_09cb5b8524e2_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第四十五条（节选）　实行统一的动产担保登记制度，推动市场主体通过中国人民银行征信中心的动产融资统一登记公示系统办理动产担保登记，为市场主体提供统一、便捷、高效的登记、变更、查询、注销等服务。
地方行动与政策成效分开记录
-/
def check_09cb5b8524e2_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "统一的动产担保登记制度，推动市场主体通过中国人民银行征信中心的动产融资统一登记公示系统办理动产担保登记，为市场主体提供统一、便捷、高效的登记、变更、查询、注销等服务"⟩
theorem rule_09cb5b8524e2_45 (e : Evidence) (f : String → Fact) :
    ((review check_09cb5b8524e2_45 e).1 = .recorded ↔
      check_09cb5b8524e2_45.verbs ≠ [] ∧ e.scope check_09cb5b8524e2_45.context = .yes ∧
      e.sameSubject check_09cb5b8524e2_45.subject = .yes ∧
      ∀ v ∈ check_09cb5b8524e2_45.verbs, e.measure v check_09cb5b8524e2_45.subject = .yes) ∧
    review check_09cb5b8524e2_45 {e with outcome := f} = ((review check_09cb5b8524e2_45 e).1, f check_09cb5b8524e2_45.subject) :=
  ⟨recorded_iff check_09cb5b8524e2_45 e, outcome_independent check_09cb5b8524e2_45 e f⟩
example : tests check_09cb5b8524e2_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第六十六条（节选）　完善知识产权保护体系，加强新业态、新产业创新成果的知识产权保护，建立知识产权保护的举报、投诉、维权、援助平台以及有关案件行政处理的快速通道，完善行政执法与刑事司法衔接机制，依法实施知识产权侵权惩罚性赔偿制度，加强市场主体知识产权的维权援助。
地方行动与政策成效分开记录
-/
def check_09cb5b8524e2_66 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "知识产权保护体系，加强新业态、新产业创新成果的知识产权保护，建立知识产权保护的举报、投诉、维权、援助平台以及有关案件行政处理的快速通道，完善行政执法与刑事司法衔接机制，依法实施知识产权侵权惩罚性赔偿制度，加强市场主体知识产权的维权援助"⟩
theorem rule_09cb5b8524e2_66 (e : Evidence) (f : String → Fact) :
    ((review check_09cb5b8524e2_66 e).1 = .recorded ↔
      check_09cb5b8524e2_66.verbs ≠ [] ∧ e.scope check_09cb5b8524e2_66.context = .yes ∧
      e.sameSubject check_09cb5b8524e2_66.subject = .yes ∧
      ∀ v ∈ check_09cb5b8524e2_66.verbs, e.measure v check_09cb5b8524e2_66.subject = .yes) ∧
    review check_09cb5b8524e2_66 {e with outcome := f} = ((review check_09cb5b8524e2_66 e).1, f check_09cb5b8524e2_66.subject) :=
  ⟨recorded_iff check_09cb5b8524e2_66 e, outcome_independent check_09cb5b8524e2_66 e f⟩
example : tests check_09cb5b8524e2_66 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第六十八条（节选）　推进矛盾纠纷源头治理，完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，多元联动源头化解矛盾纠纷；
地方行动与政策成效分开记录
-/
def check_09cb5b8524e2_68 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "矛盾纠纷源头治理，完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，多元联动源头化解矛盾纠纷"⟩
theorem rule_09cb5b8524e2_68 (e : Evidence) (f : String → Fact) :
    ((review check_09cb5b8524e2_68 e).1 = .recorded ↔
      check_09cb5b8524e2_68.verbs ≠ [] ∧ e.scope check_09cb5b8524e2_68.context = .yes ∧
      e.sameSubject check_09cb5b8524e2_68.subject = .yes ∧
      ∀ v ∈ check_09cb5b8524e2_68.verbs, e.measure v check_09cb5b8524e2_68.subject = .yes) ∧
    review check_09cb5b8524e2_68 {e with outcome := f} = ((review check_09cb5b8524e2_68 e).1, f check_09cb5b8524e2_68.subject) :=
  ⟨recorded_iff check_09cb5b8524e2_68 e, outcome_independent check_09cb5b8524e2_68 e f⟩
example : tests check_09cb5b8524e2_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第六十九条（节选）　建立人民政府与人民法院企业破产工作协调机制，统筹推进企业破产过程中信息共享、信用修复、财产处置、企业注销、风险防范等事项。
地方行动与政策成效分开记录
-/
def check_09cb5b8524e2_69 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "人民政府与人民法院企业破产工作协调机制，统筹推进企业破产过程中信息共享、信用修复、财产处置、企业注销、风险防范等事项"⟩
theorem rule_09cb5b8524e2_69 (e : Evidence) (f : String → Fact) :
    ((review check_09cb5b8524e2_69 e).1 = .recorded ↔
      check_09cb5b8524e2_69.verbs ≠ [] ∧ e.scope check_09cb5b8524e2_69.context = .yes ∧
      e.sameSubject check_09cb5b8524e2_69.subject = .yes ∧
      ∀ v ∈ check_09cb5b8524e2_69.verbs, e.measure v check_09cb5b8524e2_69.subject = .yes) ∧
    review check_09cb5b8524e2_69 {e with outcome := f} = ((review check_09cb5b8524e2_69 e).1, f check_09cb5b8524e2_69.subject) :=
  ⟨recorded_iff check_09cb5b8524e2_69 e, outcome_independent check_09cb5b8524e2_69 e f⟩
example : tests check_09cb5b8524e2_69 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第八条（节选）　本省推动弘扬中华体育精神，培育发展体育文化，广泛开展体育宣传、普及体育知识，支持体育文化品牌建设，充分发挥体育在提高人民身心健康水平、促进人的全面发展中的重要作用，营造全民支持体育事业、热爱体育运动的社会氛围。
地方行动与政策成效分开记录
-/
def check_f25451725166_8 : Rule :=
  ⟨"本省", ["推动"], "弘扬中华体育精神，培育发展体育文化，广泛开展体育宣传、普及体育知识，支持体育文化品牌建设，充分发挥体育在提高人民身心健康水平、促进人的全面发展中的重要作用，营造全民支持体育事业、热爱体育运动的社会氛围"⟩
theorem rule_f25451725166_8 (e : Evidence) (f : String → Fact) :
    ((review check_f25451725166_8 e).1 = .recorded ↔
      check_f25451725166_8.verbs ≠ [] ∧ e.scope check_f25451725166_8.context = .yes ∧
      e.sameSubject check_f25451725166_8.subject = .yes ∧
      ∀ v ∈ check_f25451725166_8.verbs, e.measure v check_f25451725166_8.subject = .yes) ∧
    review check_f25451725166_8 {e with outcome := f} = ((review check_f25451725166_8 e).1, f check_f25451725166_8.subject) :=
  ⟨recorded_iff check_f25451725166_8 e, outcome_independent check_f25451725166_8 e f⟩
example : tests check_f25451725166_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第九条（节选）　建立以企业为主体，高等院校、研究开发机构，服务机构和科技人员共同参与的科技成果转化体制，培育科技成果交易市场，完善科技成果转化服务体系，促进科技成果转化与产业化。
地方行动与政策成效分开记录
-/
def check_f0cd6d75015f_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "以企业为主体，高等院校、研究开发机构，服务机构和科技人员共同参与的科技成果转化体制，培育科技成果交易市场，完善科技成果转化服务体系，促进科技成果转化与产业化"⟩
theorem rule_f0cd6d75015f_9 (e : Evidence) (f : String → Fact) :
    ((review check_f0cd6d75015f_9 e).1 = .recorded ↔
      check_f0cd6d75015f_9.verbs ≠ [] ∧ e.scope check_f0cd6d75015f_9.context = .yes ∧
      e.sameSubject check_f0cd6d75015f_9.subject = .yes ∧
      ∀ v ∈ check_f0cd6d75015f_9.verbs, e.measure v check_f0cd6d75015f_9.subject = .yes) ∧
    review check_f0cd6d75015f_9 {e with outcome := f} = ((review check_f0cd6d75015f_9 e).1, f check_f0cd6d75015f_9.subject) :=
  ⟨recorded_iff check_f0cd6d75015f_9 e, outcome_independent check_f0cd6d75015f_9 e f⟩
example : tests check_f0cd6d75015f_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第四十六条（节选）　推动公共图书馆跨区域协同发展、互联互通；
地方行动与政策成效分开记录
-/
def check_34b61cae5968_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "公共图书馆跨区域协同发展、互联互通"⟩
theorem rule_34b61cae5968_46 (e : Evidence) (f : String → Fact) :
    ((review check_34b61cae5968_46 e).1 = .recorded ↔
      check_34b61cae5968_46.verbs ≠ [] ∧ e.scope check_34b61cae5968_46.context = .yes ∧
      e.sameSubject check_34b61cae5968_46.subject = .yes ∧
      ∀ v ∈ check_34b61cae5968_46.verbs, e.measure v check_34b61cae5968_46.subject = .yes) ∧
    review check_34b61cae5968_46 {e with outcome := f} = ((review check_34b61cae5968_46 e).1, f check_34b61cae5968_46.subject) :=
  ⟨recorded_iff check_34b61cae5968_46 e, outcome_independent check_34b61cae5968_46 e f⟩
example : tests check_34b61cae5968_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第二十四条（节选）　健全政府法律顾问、公职律师制度，完善政府法律顾问、公职律师参与重大决策、规范性文件、重大行政执法决定等合法性审查工作机制，提高行政机关依法履职能力。
地方行动与政策成效分开记录
-/
def check_711c07427cd1_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "政府法律顾问、公职律师制度，完善政府法律顾问、公职律师参与重大决策、规范性文件、重大行政执法决定等合法性审查工作机制，提高行政机关依法履职能力"⟩
theorem rule_711c07427cd1_24 (e : Evidence) (f : String → Fact) :
    ((review check_711c07427cd1_24 e).1 = .recorded ↔
      check_711c07427cd1_24.verbs ≠ [] ∧ e.scope check_711c07427cd1_24.context = .yes ∧
      e.sameSubject check_711c07427cd1_24.subject = .yes ∧
      ∀ v ∈ check_711c07427cd1_24.verbs, e.measure v check_711c07427cd1_24.subject = .yes) ∧
    review check_711c07427cd1_24 {e with outcome := f} = ((review check_711c07427cd1_24 e).1, f check_711c07427cd1_24.subject) :=
  ⟨recorded_iff check_711c07427cd1_24 e, outcome_independent check_711c07427cd1_24 e f⟩
example : tests check_711c07427cd1_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第十六条（节选）　鼓励大型住宅区、公共建筑群、大型商业综合体、大型公共文化场所和建筑高度超过一百米的公共建筑，以及城市与森林、草原接壤地带，建设高于国家标准的消防供水、消防车通道等设施。
地方行动与政策成效分开记录
-/
def check_bb0f49ef4a59_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "大型住宅区、公共建筑群、大型商业综合体、大型公共文化场所和建筑高度超过一百米的公共建筑，以及城市与森林、草原接壤地带，建设高于国家标准的消防供水、消防车通道等设施"⟩
theorem rule_bb0f49ef4a59_16 (e : Evidence) (f : String → Fact) :
    ((review check_bb0f49ef4a59_16 e).1 = .recorded ↔
      check_bb0f49ef4a59_16.verbs ≠ [] ∧ e.scope check_bb0f49ef4a59_16.context = .yes ∧
      e.sameSubject check_bb0f49ef4a59_16.subject = .yes ∧
      ∀ v ∈ check_bb0f49ef4a59_16.verbs, e.measure v check_bb0f49ef4a59_16.subject = .yes) ∧
    review check_bb0f49ef4a59_16 {e with outcome := f} = ((review check_bb0f49ef4a59_16 e).1, f check_bb0f49ef4a59_16.subject) :=
  ⟨recorded_iff check_bb0f49ef4a59_16 e, outcome_independent check_bb0f49ef4a59_16 e f⟩
example : tests check_bb0f49ef4a59_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第八条（节选）　加强养老服务跨区域合作，推进成渝地区双城经济圈养老服务资源互补、信息互通、市场共享、人才共育，加强养老服务有关技术标准、服务模式、发展经验等方面的国内外交流。
地方行动与政策成效分开记录
-/
def check_45cf83735c66_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "养老服务跨区域合作，推进成渝地区双城经济圈养老服务资源互补、信息互通、市场共享、人才共育，加强养老服务有关技术标准、服务模式、发展经验等方面的国内外交流"⟩
theorem rule_45cf83735c66_8 (e : Evidence) (f : String → Fact) :
    ((review check_45cf83735c66_8 e).1 = .recorded ↔
      check_45cf83735c66_8.verbs ≠ [] ∧ e.scope check_45cf83735c66_8.context = .yes ∧
      e.sameSubject check_45cf83735c66_8.subject = .yes ∧
      ∀ v ∈ check_45cf83735c66_8.verbs, e.measure v check_45cf83735c66_8.subject = .yes) ∧
    review check_45cf83735c66_8 {e with outcome := f} = ((review check_45cf83735c66_8 e).1, f check_45cf83735c66_8.subject) :=
  ⟨recorded_iff check_45cf83735c66_8 e, outcome_independent check_45cf83735c66_8 e f⟩
example : tests check_45cf83735c66_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第十七条（节选）　鼓励农药生产企业根据自愿原则按照相关认证标准，向有资质的认证机构申请企业质量体系和产品质量认证。
地方行动与政策成效分开记录
-/
def check_feb8921bf9fd_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "农药生产企业根据自愿原则按照相关认证标准，向有资质的认证机构申请企业质量体系和产品质量认证"⟩
theorem rule_feb8921bf9fd_17 (e : Evidence) (f : String → Fact) :
    ((review check_feb8921bf9fd_17 e).1 = .recorded ↔
      check_feb8921bf9fd_17.verbs ≠ [] ∧ e.scope check_feb8921bf9fd_17.context = .yes ∧
      e.sameSubject check_feb8921bf9fd_17.subject = .yes ∧
      ∀ v ∈ check_feb8921bf9fd_17.verbs, e.measure v check_feb8921bf9fd_17.subject = .yes) ∧
    review check_feb8921bf9fd_17 {e with outcome := f} = ((review check_feb8921bf9fd_17 e).1, f check_feb8921bf9fd_17.subject) :=
  ⟨recorded_iff check_feb8921bf9fd_17 e, outcome_independent check_feb8921bf9fd_17 e f⟩
example : tests check_feb8921bf9fd_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第二十七条（节选）　鼓励为田间作业人员投保人身意外伤害保险；
地方行动与政策成效分开记录
-/
def check_feb8921bf9fd_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "为田间作业人员投保人身意外伤害保险"⟩
theorem rule_feb8921bf9fd_27 (e : Evidence) (f : String → Fact) :
    ((review check_feb8921bf9fd_27 e).1 = .recorded ↔
      check_feb8921bf9fd_27.verbs ≠ [] ∧ e.scope check_feb8921bf9fd_27.context = .yes ∧
      e.sameSubject check_feb8921bf9fd_27.subject = .yes ∧
      ∀ v ∈ check_feb8921bf9fd_27.verbs, e.measure v check_feb8921bf9fd_27.subject = .yes) ∧
    review check_feb8921bf9fd_27 {e with outcome := f} = ((review check_feb8921bf9fd_27 e).1, f check_feb8921bf9fd_27.subject) :=
  ⟨recorded_iff check_feb8921bf9fd_27 e, outcome_independent check_feb8921bf9fd_27 e f⟩
example : tests check_feb8921bf9fd_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第三十条（节选）　鼓励其他农药使用者建立农药使用记录。
地方行动与政策成效分开记录
-/
def check_feb8921bf9fd_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "其他农药使用者建立农药使用记录"⟩
theorem rule_feb8921bf9fd_30 (e : Evidence) (f : String → Fact) :
    ((review check_feb8921bf9fd_30 e).1 = .recorded ↔
      check_feb8921bf9fd_30.verbs ≠ [] ∧ e.scope check_feb8921bf9fd_30.context = .yes ∧
      e.sameSubject check_feb8921bf9fd_30.subject = .yes ∧
      ∀ v ∈ check_feb8921bf9fd_30.verbs, e.measure v check_feb8921bf9fd_30.subject = .yes) ∧
    review check_feb8921bf9fd_30 {e with outcome := f} = ((review check_feb8921bf9fd_30 e).1, f check_feb8921bf9fd_30.subject) :=
  ⟨recorded_iff check_feb8921bf9fd_30 e, outcome_independent check_feb8921bf9fd_30 e f⟩
example : tests check_feb8921bf9fd_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第十六条（节选）　支持医疗联合体建立目标明确、权责清晰、公平有效的分工协作机制，通过人才培养、技术支持、资源共享等形式，逐步实现医疗质量同质化管理。
地方行动与政策成效分开记录
-/
def check_c250768a7f1e_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "医疗联合体建立目标明确、权责清晰、公平有效的分工协作机制，通过人才培养、技术支持、资源共享等形式，逐步实现医疗质量同质化管理"⟩
theorem rule_c250768a7f1e_16 (e : Evidence) (f : String → Fact) :
    ((review check_c250768a7f1e_16 e).1 = .recorded ↔
      check_c250768a7f1e_16.verbs ≠ [] ∧ e.scope check_c250768a7f1e_16.context = .yes ∧
      e.sameSubject check_c250768a7f1e_16.subject = .yes ∧
      ∀ v ∈ check_c250768a7f1e_16.verbs, e.measure v check_c250768a7f1e_16.subject = .yes) ∧
    review check_c250768a7f1e_16 {e with outcome := f} = ((review check_c250768a7f1e_16 e).1, f check_c250768a7f1e_16.subject) :=
  ⟨recorded_iff check_c250768a7f1e_16 e, outcome_independent check_c250768a7f1e_16 e f⟩
example : tests check_c250768a7f1e_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第五十九条（节选）　完善医疗风险分担机制，鼓励医疗机构参加医疗责任保险或者建立医疗风险基金，鼓励患者参加医疗意外保险。
地方行动与政策成效分开记录
-/
def check_c250768a7f1e_59 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "医疗风险分担机制，鼓励医疗机构参加医疗责任保险或者建立医疗风险基金，鼓励患者参加医疗意外保险"⟩
theorem rule_c250768a7f1e_59 (e : Evidence) (f : String → Fact) :
    ((review check_c250768a7f1e_59 e).1 = .recorded ↔
      check_c250768a7f1e_59.verbs ≠ [] ∧ e.scope check_c250768a7f1e_59.context = .yes ∧
      e.sameSubject check_c250768a7f1e_59.subject = .yes ∧
      ∀ v ∈ check_c250768a7f1e_59.verbs, e.measure v check_c250768a7f1e_59.subject = .yes) ∧
    review check_c250768a7f1e_59 {e with outcome := f} = ((review check_c250768a7f1e_59 e).1, f check_c250768a7f1e_59.subject) :=
  ⟨recorded_iff check_c250768a7f1e_59 e, outcome_independent check_c250768a7f1e_59 e f⟩
example : tests check_c250768a7f1e_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第六十三条（节选）　实行医疗机构评审制度。
地方行动与政策成效分开记录
-/
def check_c250768a7f1e_63 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "医疗机构评审制度"⟩
theorem rule_c250768a7f1e_63 (e : Evidence) (f : String → Fact) :
    ((review check_c250768a7f1e_63 e).1 = .recorded ↔
      check_c250768a7f1e_63.verbs ≠ [] ∧ e.scope check_c250768a7f1e_63.context = .yes ∧
      e.sameSubject check_c250768a7f1e_63.subject = .yes ∧
      ∀ v ∈ check_c250768a7f1e_63.verbs, e.measure v check_c250768a7f1e_63.subject = .yes) ∧
    review check_c250768a7f1e_63 {e with outcome := f} = ((review check_c250768a7f1e_63 e).1, f check_c250768a7f1e_63.subject) :=
  ⟨recorded_iff check_c250768a7f1e_63 e, outcome_independent check_c250768a7f1e_63 e f⟩
example : tests check_c250768a7f1e_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第六条（节选）　推动建立川渝反不正当竞争工作协作机制，与重庆市开展联动执法，从执法标准统一、执法信息共享、执法结果互认等方面加强协作，促进川渝反不正当竞争重大政策协调和市场环境优化。
地方行动与政策成效分开记录
-/
def check_4b3d5bda42de_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建立川渝反不正当竞争工作协作机制，与重庆市开展联动执法，从执法标准统一、执法信息共享、执法结果互认等方面加强协作，促进川渝反不正当竞争重大政策协调和市场环境优化"⟩
theorem rule_4b3d5bda42de_6 (e : Evidence) (f : String → Fact) :
    ((review check_4b3d5bda42de_6 e).1 = .recorded ↔
      check_4b3d5bda42de_6.verbs ≠ [] ∧ e.scope check_4b3d5bda42de_6.context = .yes ∧
      e.sameSubject check_4b3d5bda42de_6.subject = .yes ∧
      ∀ v ∈ check_4b3d5bda42de_6.verbs, e.measure v check_4b3d5bda42de_6.subject = .yes) ∧
    review check_4b3d5bda42de_6 {e with outcome := f} = ((review check_4b3d5bda42de_6 e).1, f check_4b3d5bda42de_6.subject) :=
  ⟨recorded_iff check_4b3d5bda42de_6 e, outcome_independent check_4b3d5bda42de_6 e f⟩
example : tests check_4b3d5bda42de_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第五十九条（节选）　建立健全规范性文件备案审查考评机制，将制定机关报送备案、问题文件纠错和有关国家机关开展规范性文件备案审查的工作情况纳入法治建设考评的内容。
地方行动与政策成效分开记录
-/
def check_7247cfc6f78e_59 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "规范性文件备案审查考评机制，将制定机关报送备案、问题文件纠错和有关国家机关开展规范性文件备案审查的工作情况纳入法治建设考评的内容"⟩
theorem rule_7247cfc6f78e_59 (e : Evidence) (f : String → Fact) :
    ((review check_7247cfc6f78e_59 e).1 = .recorded ↔
      check_7247cfc6f78e_59.verbs ≠ [] ∧ e.scope check_7247cfc6f78e_59.context = .yes ∧
      e.sameSubject check_7247cfc6f78e_59.subject = .yes ∧
      ∀ v ∈ check_7247cfc6f78e_59.verbs, e.measure v check_7247cfc6f78e_59.subject = .yes) ∧
    review check_7247cfc6f78e_59 {e with outcome := f} = ((review check_7247cfc6f78e_59 e).1, f check_7247cfc6f78e_59.subject) :=
  ⟨recorded_iff check_7247cfc6f78e_59 e, outcome_independent check_7247cfc6f78e_59 e f⟩
example : tests check_7247cfc6f78e_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第十一条（节选）　实行重点大气污染物排放总量控制制度，逐步削减重点大气污染物排放总量。
地方行动与政策成效分开记录
-/
def check_f8489137bad8_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "重点大气污染物排放总量控制制度，逐步削减重点大气污染物排放总量"⟩
theorem rule_f8489137bad8_11 (e : Evidence) (f : String → Fact) :
    ((review check_f8489137bad8_11 e).1 = .recorded ↔
      check_f8489137bad8_11.verbs ≠ [] ∧ e.scope check_f8489137bad8_11.context = .yes ∧
      e.sameSubject check_f8489137bad8_11.subject = .yes ∧
      ∀ v ∈ check_f8489137bad8_11.verbs, e.measure v check_f8489137bad8_11.subject = .yes) ∧
    review check_f8489137bad8_11 {e with outcome := f} = ((review check_f8489137bad8_11 e).1, f check_f8489137bad8_11.subject) :=
  ⟨recorded_iff check_f8489137bad8_11 e, outcome_independent check_f8489137bad8_11 e f⟩
example : tests check_f8489137bad8_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第二十四条（节选）　鼓励建设施工单位、矿山企业参加雇主安全生产责任保险。
地方行动与政策成效分开记录
-/
def check_57de30009e03_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "建设施工单位、矿山企业参加雇主安全生产责任保险"⟩
theorem rule_57de30009e03_24 (e : Evidence) (f : String → Fact) :
    ((review check_57de30009e03_24 e).1 = .recorded ↔
      check_57de30009e03_24.verbs ≠ [] ∧ e.scope check_57de30009e03_24.context = .yes ∧
      e.sameSubject check_57de30009e03_24.subject = .yes ∧
      ∀ v ∈ check_57de30009e03_24.verbs, e.measure v check_57de30009e03_24.subject = .yes) ∧
    review check_57de30009e03_24 {e with outcome := f} = ((review check_57de30009e03_24 e).1, f check_57de30009e03_24.subject) :=
  ⟨recorded_iff check_57de30009e03_24 e, outcome_independent check_57de30009e03_24 e f⟩
example : tests check_57de30009e03_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第二十三条（节选）　鼓励外资企业在本省设立研发中心。
地方行动与政策成效分开记录
-/
def check_9d06f69eb09e_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "外资企业在本省设立研发中心"⟩
theorem rule_9d06f69eb09e_23 (e : Evidence) (f : String → Fact) :
    ((review check_9d06f69eb09e_23 e).1 = .recorded ↔
      check_9d06f69eb09e_23.verbs ≠ [] ∧ e.scope check_9d06f69eb09e_23.context = .yes ∧
      e.sameSubject check_9d06f69eb09e_23.subject = .yes ∧
      ∀ v ∈ check_9d06f69eb09e_23.verbs, e.measure v check_9d06f69eb09e_23.subject = .yes) ∧
    review check_9d06f69eb09e_23 {e with outcome := f} = ((review check_9d06f69eb09e_23 e).1, f check_9d06f69eb09e_23.subject) :=
  ⟨recorded_iff check_9d06f69eb09e_23 e, outcome_independent check_9d06f69eb09e_23 e f⟩
example : tests check_9d06f69eb09e_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第十四条（节选）　教育督导机构制定督学管理办法，对任命或者聘任的督学实施管理，建立督学动态更替和调整机制。
地方行动与政策成效分开记录
-/
def check_caffaa55116a_14 : Rule :=
  ⟨"教育督导机构", ["制定"], "督学管理办法，对任命或者聘任的督学实施管理，建立督学动态更替和调整机制"⟩
theorem rule_caffaa55116a_14 (e : Evidence) (f : String → Fact) :
    ((review check_caffaa55116a_14 e).1 = .recorded ↔
      check_caffaa55116a_14.verbs ≠ [] ∧ e.scope check_caffaa55116a_14.context = .yes ∧
      e.sameSubject check_caffaa55116a_14.subject = .yes ∧
      ∀ v ∈ check_caffaa55116a_14.verbs, e.measure v check_caffaa55116a_14.subject = .yes) ∧
    review check_caffaa55116a_14 {e with outcome := f} = ((review check_caffaa55116a_14 e).1, f check_caffaa55116a_14.subject) :=
  ⟨recorded_iff check_caffaa55116a_14 e, outcome_independent check_caffaa55116a_14 e f⟩
example : tests check_caffaa55116a_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第二十条（节选）　支持旅游资源富集、发展基础较好的区域，以旅游业为优势产业，完善协调发展机制，统一规划布局、优化公共服务、推进产业融合、加强综合管理、实施系统营销，营造良好自然生态环境、人文社会环境和放心旅游消费环境，实现全域宜居宜业宜游，构建全域旅游共建共享新格局。
地方行动与政策成效分开记录
-/
def check_c49cfdfca5ba_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "旅游资源富集、发展基础较好的区域，以旅游业为优势产业，完善协调发展机制，统一规划布局、优化公共服务、推进产业融合、加强综合管理、实施系统营销，营造良好自然生态环境、人文社会环境和放心旅游消费环境，实现全域宜居宜业宜游，构建全域旅游共建共享新格局"⟩
theorem rule_c49cfdfca5ba_20 (e : Evidence) (f : String → Fact) :
    ((review check_c49cfdfca5ba_20 e).1 = .recorded ↔
      check_c49cfdfca5ba_20.verbs ≠ [] ∧ e.scope check_c49cfdfca5ba_20.context = .yes ∧
      e.sameSubject check_c49cfdfca5ba_20.subject = .yes ∧
      ∀ v ∈ check_c49cfdfca5ba_20.verbs, e.measure v check_c49cfdfca5ba_20.subject = .yes) ∧
    review check_c49cfdfca5ba_20 {e with outcome := f} = ((review check_c49cfdfca5ba_20 e).1, f check_c49cfdfca5ba_20.subject) :=
  ⟨recorded_iff check_c49cfdfca5ba_20 e, outcome_independent check_c49cfdfca5ba_20 e f⟩
example : tests check_c49cfdfca5ba_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第三十一条（节选）　鼓励利用新能源、新装备、新材料、新技术，开发生态旅游产品，支持绿色低碳技术创新成果在旅游领域转化运用，倡导绿色环保旅游。
地方行动与政策成效分开记录
-/
def check_c49cfdfca5ba_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "利用新能源、新装备、新材料、新技术，开发生态旅游产品，支持绿色低碳技术创新成果在旅游领域转化运用，倡导绿色环保旅游"⟩
theorem rule_c49cfdfca5ba_31 (e : Evidence) (f : String → Fact) :
    ((review check_c49cfdfca5ba_31 e).1 = .recorded ↔
      check_c49cfdfca5ba_31.verbs ≠ [] ∧ e.scope check_c49cfdfca5ba_31.context = .yes ∧
      e.sameSubject check_c49cfdfca5ba_31.subject = .yes ∧
      ∀ v ∈ check_c49cfdfca5ba_31.verbs, e.measure v check_c49cfdfca5ba_31.subject = .yes) ∧
    review check_c49cfdfca5ba_31 {e with outcome := f} = ((review check_c49cfdfca5ba_31 e).1, f check_c49cfdfca5ba_31.subject) :=
  ⟨recorded_iff check_c49cfdfca5ba_31 e, outcome_independent check_c49cfdfca5ba_31 e f⟩
example : tests check_c49cfdfca5ba_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第三条（节选）　本省坚持最有利于未成年人的原则，依法保障未成年人的生存权、发展权、受保护权、参与权等权利。
地方行动与政策成效分开记录
-/
def check_fc14fff78fca_3 : Rule :=
  ⟨"本省", ["坚持"], "最有利于未成年人的原则，依法保障未成年人的生存权、发展权、受保护权、参与权等权利"⟩
theorem rule_fc14fff78fca_3 (e : Evidence) (f : String → Fact) :
    ((review check_fc14fff78fca_3 e).1 = .recorded ↔
      check_fc14fff78fca_3.verbs ≠ [] ∧ e.scope check_fc14fff78fca_3.context = .yes ∧
      e.sameSubject check_fc14fff78fca_3.subject = .yes ∧
      ∀ v ∈ check_fc14fff78fca_3.verbs, e.measure v check_fc14fff78fca_3.subject = .yes) ∧
    review check_fc14fff78fca_3 {e with outcome := f} = ((review check_fc14fff78fca_3 e).1, f check_fc14fff78fca_3.subject) :=
  ⟨recorded_iff check_fc14fff78fca_3 e, outcome_independent check_fc14fff78fca_3 e f⟩
example : tests check_fc14fff78fca_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第四十一条（节选）　推进机关运行保障标准化工作，建立健全标准体系，制定完善机关运行保障地方标准，强化标准实施，提升机关运行保障的科学化、规范化、精细化水平。
地方行动与政策成效分开记录
-/
def check_95d83ec817d1_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "机关运行保障标准化工作，建立健全标准体系，制定完善机关运行保障地方标准，强化标准实施，提升机关运行保障的科学化、规范化、精细化水平"⟩
theorem rule_95d83ec817d1_41 (e : Evidence) (f : String → Fact) :
    ((review check_95d83ec817d1_41 e).1 = .recorded ↔
      check_95d83ec817d1_41.verbs ≠ [] ∧ e.scope check_95d83ec817d1_41.context = .yes ∧
      e.sameSubject check_95d83ec817d1_41.subject = .yes ∧
      ∀ v ∈ check_95d83ec817d1_41.verbs, e.measure v check_95d83ec817d1_41.subject = .yes) ∧
    review check_95d83ec817d1_41 {e with outcome := f} = ((review check_95d83ec817d1_41 e).1, f check_95d83ec817d1_41.subject) :=
  ⟨recorded_iff check_95d83ec817d1_41 e, outcome_independent check_95d83ec817d1_41 e f⟩
example : tests check_95d83ec817d1_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第四十二条（节选）　支持高等院校、职业学校设立档案学等相关专业。
地方行动与政策成效分开记录
-/
def check_0228fd29d47e_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "高等院校、职业学校设立档案学等相关专业"⟩
theorem rule_0228fd29d47e_42 (e : Evidence) (f : String → Fact) :
    ((review check_0228fd29d47e_42 e).1 = .recorded ↔
      check_0228fd29d47e_42.verbs ≠ [] ∧ e.scope check_0228fd29d47e_42.context = .yes ∧
      e.sameSubject check_0228fd29d47e_42.subject = .yes ∧
      ∀ v ∈ check_0228fd29d47e_42.verbs, e.measure v check_0228fd29d47e_42.subject = .yes) ∧
    review check_0228fd29d47e_42 {e with outcome := f} = ((review check_0228fd29d47e_42 e).1, f check_0228fd29d47e_42.subject) :=
  ⟨recorded_iff check_0228fd29d47e_42 e, outcome_independent check_0228fd29d47e_42 e f⟩
example : tests check_0228fd29d47e_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第四十二条（节选）　健全对口支援民族自治地方工作机制，完善东西部协作、省内对口支援工作保障、激励机制，支持跨行政区域的产业园区建设，加大民族自治地方卫生健康、教育科技、农技畜牧、林业草原等人才培训、培养力度。
地方行动与政策成效分开记录
-/
def check_3442ad3a94db_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "对口支援民族自治地方工作机制，完善东西部协作、省内对口支援工作保障、激励机制，支持跨行政区域的产业园区建设，加大民族自治地方卫生健康、教育科技、农技畜牧、林业草原等人才培训、培养力度"⟩
theorem rule_3442ad3a94db_42 (e : Evidence) (f : String → Fact) :
    ((review check_3442ad3a94db_42 e).1 = .recorded ↔
      check_3442ad3a94db_42.verbs ≠ [] ∧ e.scope check_3442ad3a94db_42.context = .yes ∧
      e.sameSubject check_3442ad3a94db_42.subject = .yes ∧
      ∀ v ∈ check_3442ad3a94db_42.verbs, e.measure v check_3442ad3a94db_42.subject = .yes) ∧
    review check_3442ad3a94db_42 {e with outcome := f} = ((review check_3442ad3a94db_42 e).1, f check_3442ad3a94db_42.subject) :=
  ⟨recorded_iff check_3442ad3a94db_42 e, outcome_independent check_3442ad3a94db_42 e f⟩
example : tests check_3442ad3a94db_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第二十九条（节选）　鼓励公民、法人和其他组织通过购买保险等方式减少气象灾害造成的损失，鼓励保险机构提供巨灾保险等产品和服务。
地方行动与政策成效分开记录
-/
def check_4be96bf117c6_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公民、法人和其他组织通过购买保险等方式减少气象灾害造成的损失，鼓励保险机构提供巨灾保险等产品和服务"⟩
theorem rule_4be96bf117c6_29 (e : Evidence) (f : String → Fact) :
    ((review check_4be96bf117c6_29 e).1 = .recorded ↔
      check_4be96bf117c6_29.verbs ≠ [] ∧ e.scope check_4be96bf117c6_29.context = .yes ∧
      e.sameSubject check_4be96bf117c6_29.subject = .yes ∧
      ∀ v ∈ check_4be96bf117c6_29.verbs, e.measure v check_4be96bf117c6_29.subject = .yes) ∧
    review check_4be96bf117c6_29 {e with outcome := f} = ((review check_4be96bf117c6_29 e).1, f check_4be96bf117c6_29.subject) :=
  ⟨recorded_iff check_4be96bf117c6_29 e, outcome_independent check_4be96bf117c6_29 e f⟩
example : tests check_4be96bf117c6_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第十一条（节选）　建立完善生态环境损害赔偿制度。
地方行动与政策成效分开记录
-/
def check_faf4e3e98b56_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "完善生态环境损害赔偿制度"⟩
theorem rule_faf4e3e98b56_11 (e : Evidence) (f : String → Fact) :
    ((review check_faf4e3e98b56_11 e).1 = .recorded ↔
      check_faf4e3e98b56_11.verbs ≠ [] ∧ e.scope check_faf4e3e98b56_11.context = .yes ∧
      e.sameSubject check_faf4e3e98b56_11.subject = .yes ∧
      ∀ v ∈ check_faf4e3e98b56_11.verbs, e.measure v check_faf4e3e98b56_11.subject = .yes) ∧
    review check_faf4e3e98b56_11 {e with outcome := f} = ((review check_faf4e3e98b56_11 e).1, f check_faf4e3e98b56_11.subject) :=
  ⟨recorded_iff check_faf4e3e98b56_11 e, outcome_independent check_faf4e3e98b56_11 e f⟩
example : tests check_faf4e3e98b56_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第五条（节选）　鼓励依法设立消防公益基金，鼓励公民、法人和其他组织通过捐赠、资助或者提供志愿服务、技术支持等方式支持消防救援公益事业。
地方行动与政策成效分开记录
-/
def check_f0d06874fe7c_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "依法设立消防公益基金，鼓励公民、法人和其他组织通过捐赠、资助或者提供志愿服务、技术支持等方式支持消防救援公益事业"⟩
theorem rule_f0d06874fe7c_5 (e : Evidence) (f : String → Fact) :
    ((review check_f0d06874fe7c_5 e).1 = .recorded ↔
      check_f0d06874fe7c_5.verbs ≠ [] ∧ e.scope check_f0d06874fe7c_5.context = .yes ∧
      e.sameSubject check_f0d06874fe7c_5.subject = .yes ∧
      ∀ v ∈ check_f0d06874fe7c_5.verbs, e.measure v check_f0d06874fe7c_5.subject = .yes) ∧
    review check_f0d06874fe7c_5 {e with outcome := f} = ((review check_f0d06874fe7c_5 e).1, f check_f0d06874fe7c_5.subject) :=
  ⟨recorded_iff check_f0d06874fe7c_5 e, outcome_independent check_f0d06874fe7c_5 e f⟩
example : tests check_f0d06874fe7c_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第四十六条（节选）　鼓励火灾高危单位消防安全管理人取得注册消防工程师资格。
地方行动与政策成效分开记录
-/
def check_f0d06874fe7c_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "火灾高危单位消防安全管理人取得注册消防工程师资格"⟩
theorem rule_f0d06874fe7c_46 (e : Evidence) (f : String → Fact) :
    ((review check_f0d06874fe7c_46 e).1 = .recorded ↔
      check_f0d06874fe7c_46.verbs ≠ [] ∧ e.scope check_f0d06874fe7c_46.context = .yes ∧
      e.sameSubject check_f0d06874fe7c_46.subject = .yes ∧
      ∀ v ∈ check_f0d06874fe7c_46.verbs, e.measure v check_f0d06874fe7c_46.subject = .yes) ∧
    review check_f0d06874fe7c_46 {e with outcome := f} = ((review check_f0d06874fe7c_46 e).1, f check_f0d06874fe7c_46.subject) :=
  ⟨recorded_iff check_f0d06874fe7c_46 e, outcome_independent check_f0d06874fe7c_46 e f⟩
example : tests check_f0d06874fe7c_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第五十一条（节选）　推动健康与旅游融合，开发和推介中医保健、康复疗养、休闲养生等健康旅游路线和产品，打造多元化健康旅游度假区。
地方行动与政策成效分开记录
-/
def check_8e0aa98900ac_51 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "健康与旅游融合，开发和推介中医保健、康复疗养、休闲养生等健康旅游路线和产品，打造多元化健康旅游度假区"⟩
theorem rule_8e0aa98900ac_51 (e : Evidence) (f : String → Fact) :
    ((review check_8e0aa98900ac_51 e).1 = .recorded ↔
      check_8e0aa98900ac_51.verbs ≠ [] ∧ e.scope check_8e0aa98900ac_51.context = .yes ∧
      e.sameSubject check_8e0aa98900ac_51.subject = .yes ∧
      ∀ v ∈ check_8e0aa98900ac_51.verbs, e.measure v check_8e0aa98900ac_51.subject = .yes) ∧
    review check_8e0aa98900ac_51 {e with outcome := f} = ((review check_8e0aa98900ac_51 e).1, f check_8e0aa98900ac_51.subject) :=
  ⟨recorded_iff check_8e0aa98900ac_51 e, outcome_independent check_8e0aa98900ac_51 e f⟩
example : tests check_8e0aa98900ac_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第五十四条（节选）　加强健康促进科技创新能力建设，支持医疗卫生机构、高等学校、科研机构、健康相关企业协同开展健康科学技术研究，联合开展核心技术攻关，推动健康促进领域科研成果转化，培育和发展健康新质生产力。
地方行动与政策成效分开记录
-/
def check_8e0aa98900ac_54 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "健康促进科技创新能力建设，支持医疗卫生机构、高等学校、科研机构、健康相关企业协同开展健康科学技术研究，联合开展核心技术攻关，推动健康促进领域科研成果转化，培育和发展健康新质生产力"⟩
theorem rule_8e0aa98900ac_54 (e : Evidence) (f : String → Fact) :
    ((review check_8e0aa98900ac_54 e).1 = .recorded ↔
      check_8e0aa98900ac_54.verbs ≠ [] ∧ e.scope check_8e0aa98900ac_54.context = .yes ∧
      e.sameSubject check_8e0aa98900ac_54.subject = .yes ∧
      ∀ v ∈ check_8e0aa98900ac_54.verbs, e.measure v check_8e0aa98900ac_54.subject = .yes) ∧
    review check_8e0aa98900ac_54 {e with outcome := f} = ((review check_8e0aa98900ac_54 e).1, f check_8e0aa98900ac_54.subject) :=
  ⟨recorded_iff check_8e0aa98900ac_54 e, outcome_independent check_8e0aa98900ac_54 e f⟩
example : tests check_8e0aa98900ac_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第五十六条（节选）　积极发展前沿医疗服务，持续发展医药健康产业，构建健康医疗大数据产业链，推动健康医疗与养老、金融、体育、旅游、环境、健康饮食等产业融合发展。
地方行动与政策成效分开记录
-/
def check_8e0aa98900ac_56 : Rule :=
  ⟨"积极", ["发展"], "前沿医疗服务，持续发展医药健康产业，构建健康医疗大数据产业链，推动健康医疗与养老、金融、体育、旅游、环境、健康饮食等产业融合发展"⟩
theorem rule_8e0aa98900ac_56 (e : Evidence) (f : String → Fact) :
    ((review check_8e0aa98900ac_56 e).1 = .recorded ↔
      check_8e0aa98900ac_56.verbs ≠ [] ∧ e.scope check_8e0aa98900ac_56.context = .yes ∧
      e.sameSubject check_8e0aa98900ac_56.subject = .yes ∧
      ∀ v ∈ check_8e0aa98900ac_56.verbs, e.measure v check_8e0aa98900ac_56.subject = .yes) ∧
    review check_8e0aa98900ac_56 {e with outcome := f} = ((review check_8e0aa98900ac_56 e).1, f check_8e0aa98900ac_56.subject) :=
  ⟨recorded_iff check_8e0aa98900ac_56 e, outcome_independent check_8e0aa98900ac_56 e f⟩
example : tests check_8e0aa98900ac_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第四条（节选）　建立中国共产党基层组织领导下的居（村）民委员会、业主委员会、物业服务人等协调运行机制，形成社区治理合力。
地方行动与政策成效分开记录
-/
def check_c3961b007c34_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "中国共产党基层组织领导下的居（村）民委员会、业主委员会、物业服务人等协调运行机制，形成社区治理合力"⟩
theorem rule_c3961b007c34_4 (e : Evidence) (f : String → Fact) :
    ((review check_c3961b007c34_4 e).1 = .recorded ↔
      check_c3961b007c34_4.verbs ≠ [] ∧ e.scope check_c3961b007c34_4.context = .yes ∧
      e.sameSubject check_c3961b007c34_4.subject = .yes ∧
      ∀ v ∈ check_c3961b007c34_4.verbs, e.measure v check_c3961b007c34_4.subject = .yes) ∧
    review check_c3961b007c34_4 {e with outcome := f} = ((review check_c3961b007c34_4 e).1, f check_c3961b007c34_4.subject) :=
  ⟨recorded_iff check_c3961b007c34_4 e, outcome_independent check_c3961b007c34_4 e f⟩
example : tests check_c3961b007c34_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第三十条（节选）　建立高价值专利、高知名度商标、优秀作品、优良植物新品种、优质地理标志等保护名录，加强对高价值知识产权和容易被侵权假冒知识产权的保护，支持重点产业高质量发展。
地方行动与政策成效分开记录
-/
def check_679f42f8e08b_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "高价值专利、高知名度商标、优秀作品、优良植物新品种、优质地理标志等保护名录，加强对高价值知识产权和容易被侵权假冒知识产权的保护，支持重点产业高质量发展"⟩
theorem rule_679f42f8e08b_30 (e : Evidence) (f : String → Fact) :
    ((review check_679f42f8e08b_30 e).1 = .recorded ↔
      check_679f42f8e08b_30.verbs ≠ [] ∧ e.scope check_679f42f8e08b_30.context = .yes ∧
      e.sameSubject check_679f42f8e08b_30.subject = .yes ∧
      ∀ v ∈ check_679f42f8e08b_30.verbs, e.measure v check_679f42f8e08b_30.subject = .yes) ∧
    review check_679f42f8e08b_30 {e with outcome := f} = ((review check_679f42f8e08b_30 e).1, f check_679f42f8e08b_30.subject) :=
  ⟨recorded_iff check_679f42f8e08b_30 e, outcome_independent check_679f42f8e08b_30 e f⟩
example : tests check_679f42f8e08b_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第三十三条（节选）　建立健全守信激励制度。
地方行动与政策成效分开记录
-/
def check_cce8bf4aba01_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "守信激励制度"⟩
theorem rule_cce8bf4aba01_33 (e : Evidence) (f : String → Fact) :
    ((review check_cce8bf4aba01_33 e).1 = .recorded ↔
      check_cce8bf4aba01_33.verbs ≠ [] ∧ e.scope check_cce8bf4aba01_33.context = .yes ∧
      e.sameSubject check_cce8bf4aba01_33.subject = .yes ∧
      ∀ v ∈ check_cce8bf4aba01_33.verbs, e.measure v check_cce8bf4aba01_33.subject = .yes) ∧
    review check_cce8bf4aba01_33 {e with outcome := f} = ((review check_cce8bf4aba01_33 e).1, f check_cce8bf4aba01_33.subject) :=
  ⟨recorded_iff check_cce8bf4aba01_33 e, outcome_independent check_cce8bf4aba01_33 e f⟩
example : tests check_cce8bf4aba01_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第三十五条（节选）　建立健全失信惩戒制度，依法对失信行为进行惩戒和约束。
地方行动与政策成效分开记录
-/
def check_cce8bf4aba01_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "失信惩戒制度，依法对失信行为进行惩戒和约束"⟩
theorem rule_cce8bf4aba01_35 (e : Evidence) (f : String → Fact) :
    ((review check_cce8bf4aba01_35 e).1 = .recorded ↔
      check_cce8bf4aba01_35.verbs ≠ [] ∧ e.scope check_cce8bf4aba01_35.context = .yes ∧
      e.sameSubject check_cce8bf4aba01_35.subject = .yes ∧
      ∀ v ∈ check_cce8bf4aba01_35.verbs, e.measure v check_cce8bf4aba01_35.subject = .yes) ∧
    review check_cce8bf4aba01_35 {e with outcome := f} = ((review check_cce8bf4aba01_35 e).1, f check_cce8bf4aba01_35.subject) :=
  ⟨recorded_iff check_cce8bf4aba01_35 e, outcome_independent check_cce8bf4aba01_35 e f⟩
example : tests check_cce8bf4aba01_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第二十条（节选）　县级以上地方人民政府加大对重点领域和新兴领域科技创新支持力度，推动科学技术与政务服务、卫生健康、公共安全、自然保护等融合发展，加强科技成果在相关领域的转化应用。
地方行动与政策成效分开记录
-/
def check_f741a7a60715_20 : Rule :=
  ⟨"县级以上地方人民政府", ["加大"], "对重点领域和新兴领域科技创新支持力度，推动科学技术与政务服务、卫生健康、公共安全、自然保护等融合发展，加强科技成果在相关领域的转化应用"⟩
theorem rule_f741a7a60715_20 (e : Evidence) (f : String → Fact) :
    ((review check_f741a7a60715_20 e).1 = .recorded ↔
      check_f741a7a60715_20.verbs ≠ [] ∧ e.scope check_f741a7a60715_20.context = .yes ∧
      e.sameSubject check_f741a7a60715_20.subject = .yes ∧
      ∀ v ∈ check_f741a7a60715_20.verbs, e.measure v check_f741a7a60715_20.subject = .yes) ∧
    review check_f741a7a60715_20 {e with outcome := f} = ((review check_f741a7a60715_20 e).1, f check_f741a7a60715_20.subject) :=
  ⟨recorded_iff check_f741a7a60715_20 e, outcome_independent check_f741a7a60715_20 e f⟩
example : tests check_f741a7a60715_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第七条（节选）　加强法治宣传教育，弘扬社会主义核心价值观，普及纠纷多元化解有关法律知识，宣传典型案例，引导公民自觉遵守法律法规和尊重公序良俗，依法理性表达利益诉求、解决利益纠纷、维护合法权益。
地方行动与政策成效分开记录
-/
def check_626c251a338b_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "法治宣传教育，弘扬社会主义核心价值观，普及纠纷多元化解有关法律知识，宣传典型案例，引导公民自觉遵守法律法规和尊重公序良俗，依法理性表达利益诉求、解决利益纠纷、维护合法权益"⟩
theorem rule_626c251a338b_7 (e : Evidence) (f : String → Fact) :
    ((review check_626c251a338b_7 e).1 = .recorded ↔
      check_626c251a338b_7.verbs ≠ [] ∧ e.scope check_626c251a338b_7.context = .yes ∧
      e.sameSubject check_626c251a338b_7.subject = .yes ∧
      ∀ v ∈ check_626c251a338b_7.verbs, e.measure v check_626c251a338b_7.subject = .yes) ∧
    review check_626c251a338b_7 {e with outcome := f} = ((review check_626c251a338b_7 e).1, f check_626c251a338b_7.subject) :=
  ⟨recorded_iff check_626c251a338b_7 e, outcome_independent check_626c251a338b_7 e f⟩
example : tests check_626c251a338b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第三条（节选）　建立健全保障老年人权益的各项制度。
地方行动与政策成效分开记录
-/
def check_8a406e4094cf_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "保障老年人权益的各项制度"⟩
theorem rule_8a406e4094cf_3 (e : Evidence) (f : String → Fact) :
    ((review check_8a406e4094cf_3 e).1 = .recorded ↔
      check_8a406e4094cf_3.verbs ≠ [] ∧ e.scope check_8a406e4094cf_3.context = .yes ∧
      e.sameSubject check_8a406e4094cf_3.subject = .yes ∧
      ∀ v ∈ check_8a406e4094cf_3.verbs, e.measure v check_8a406e4094cf_3.subject = .yes) ∧
    review check_8a406e4094cf_3 {e with outcome := f} = ((review check_8a406e4094cf_3 e).1, f check_8a406e4094cf_3.subject) :=
  ⟨recorded_iff check_8a406e4094cf_3 e, outcome_independent check_8a406e4094cf_3 e f⟩
example : tests check_8a406e4094cf_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第二十四条（节选）　完善基本养老保险制度，支持构建包括职业年金、企业年金，以及个人储蓄型养老保险和商业保险的多层次养老保险体系。
地方行动与政策成效分开记录
-/
def check_8a406e4094cf_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "基本养老保险制度，支持构建包括职业年金、企业年金，以及个人储蓄型养老保险和商业保险的多层次养老保险体系"⟩
theorem rule_8a406e4094cf_24 (e : Evidence) (f : String → Fact) :
    ((review check_8a406e4094cf_24 e).1 = .recorded ↔
      check_8a406e4094cf_24.verbs ≠ [] ∧ e.scope check_8a406e4094cf_24.context = .yes ∧
      e.sameSubject check_8a406e4094cf_24.subject = .yes ∧
      ∀ v ∈ check_8a406e4094cf_24.verbs, e.measure v check_8a406e4094cf_24.subject = .yes) ∧
    review check_8a406e4094cf_24 {e with outcome := f} = ((review check_8a406e4094cf_24 e).1, f check_8a406e4094cf_24.subject) :=
  ⟨recorded_iff check_8a406e4094cf_24 e, outcome_independent check_8a406e4094cf_24 e f⟩
example : tests check_8a406e4094cf_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第二十五条（节选）　完善基本医疗保险制度，扩大基本医疗保险支付范围，提高医疗保障待遇，保障老年人的基本医疗需要。
地方行动与政策成效分开记录
-/
def check_8a406e4094cf_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "基本医疗保险制度，扩大基本医疗保险支付范围，提高医疗保障待遇，保障老年人的基本医疗需要"⟩
theorem rule_8a406e4094cf_25 (e : Evidence) (f : String → Fact) :
    ((review check_8a406e4094cf_25 e).1 = .recorded ↔
      check_8a406e4094cf_25.verbs ≠ [] ∧ e.scope check_8a406e4094cf_25.context = .yes ∧
      e.sameSubject check_8a406e4094cf_25.subject = .yes ∧
      ∀ v ∈ check_8a406e4094cf_25.verbs, e.measure v check_8a406e4094cf_25.subject = .yes) ∧
    review check_8a406e4094cf_25 {e with outcome := f} = ((review check_8a406e4094cf_25 e).1, f check_8a406e4094cf_25.subject) :=
  ⟨recorded_iff check_8a406e4094cf_25 e, outcome_independent check_8a406e4094cf_25 e f⟩
example : tests check_8a406e4094cf_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第二十六条（节选）　开展长期护理保障工作。
地方行动与政策成效分开记录
-/
def check_8a406e4094cf_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "长期护理保障工作"⟩
theorem rule_8a406e4094cf_26 (e : Evidence) (f : String → Fact) :
    ((review check_8a406e4094cf_26 e).1 = .recorded ↔
      check_8a406e4094cf_26.verbs ≠ [] ∧ e.scope check_8a406e4094cf_26.context = .yes ∧
      e.sameSubject check_8a406e4094cf_26.subject = .yes ∧
      ∀ v ∈ check_8a406e4094cf_26.verbs, e.measure v check_8a406e4094cf_26.subject = .yes) ∧
    review check_8a406e4094cf_26 {e with outcome := f} = ((review check_8a406e4094cf_26 e).1, f check_8a406e4094cf_26.subject) :=
  ⟨recorded_iff check_8a406e4094cf_26 e, outcome_independent check_8a406e4094cf_26 e f⟩
example : tests check_8a406e4094cf_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第三十七条（节选）　鼓励和支持城乡社区发挥供需对接、服务引导等作用，汇集居家养老服务信息，引导社区服务中心（站）、社区日间照料中心、卫生服务中心为老年人提供心理辅导、代购、家政、送餐、维权、医疗卫生、殡葬等精准化、个性化、专业化服务。
同一事项的两项地方行动记录
-/
def check_8a406e4094cf_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "城乡社区发挥供需对接、服务引导等作用，汇集居家养老服务信息，引导社区服务中心（站）、社区日间照料中心、卫生服务中心为老年人提供心理辅导、代购、家政、送餐、维权、医疗卫生、殡葬等精准化、个性化、专业化服务"⟩
theorem rule_8a406e4094cf_37 (e : Evidence) (f : String → Fact) :
    ((review check_8a406e4094cf_37 e).1 = .recorded ↔
      check_8a406e4094cf_37.verbs ≠ [] ∧ e.scope check_8a406e4094cf_37.context = .yes ∧
      e.sameSubject check_8a406e4094cf_37.subject = .yes ∧
      ∀ v ∈ check_8a406e4094cf_37.verbs, e.measure v check_8a406e4094cf_37.subject = .yes) ∧
    review check_8a406e4094cf_37 {e with outcome := f} = ((review check_8a406e4094cf_37 e).1, f check_8a406e4094cf_37.subject) :=
  ⟨recorded_iff check_8a406e4094cf_37 e, outcome_independent check_8a406e4094cf_37 e f⟩
example : tests check_8a406e4094cf_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第四十四条（节选）　完善基层医疗卫生服务网络。
地方行动与政策成效分开记录
-/
def check_8a406e4094cf_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "基层医疗卫生服务网络"⟩
theorem rule_8a406e4094cf_44 (e : Evidence) (f : String → Fact) :
    ((review check_8a406e4094cf_44 e).1 = .recorded ↔
      check_8a406e4094cf_44.verbs ≠ [] ∧ e.scope check_8a406e4094cf_44.context = .yes ∧
      e.sameSubject check_8a406e4094cf_44.subject = .yes ∧
      ∀ v ∈ check_8a406e4094cf_44.verbs, e.measure v check_8a406e4094cf_44.subject = .yes) ∧
    review check_8a406e4094cf_44 {e with outcome := f} = ((review check_8a406e4094cf_44 e).1, f check_8a406e4094cf_44.subject) :=
  ⟨recorded_iff check_8a406e4094cf_44 e, outcome_independent check_8a406e4094cf_44 e f⟩
example : tests check_8a406e4094cf_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第三条（节选）　职工代表大会实行民主集中制。
地方行动与政策成效分开记录
-/
def check_74559b725473_3 : Rule :=
  ⟨"职工代表大会", ["实行"], "民主集中制"⟩
theorem rule_74559b725473_3 (e : Evidence) (f : String → Fact) :
    ((review check_74559b725473_3 e).1 = .recorded ↔
      check_74559b725473_3.verbs ≠ [] ∧ e.scope check_74559b725473_3.context = .yes ∧
      e.sameSubject check_74559b725473_3.subject = .yes ∧
      ∀ v ∈ check_74559b725473_3.verbs, e.measure v check_74559b725473_3.subject = .yes) ∧
    review check_74559b725473_3 {e with outcome := f} = ((review check_74559b725473_3 e).1, f check_74559b725473_3.subject) :=
  ⟨recorded_iff check_74559b725473_3 e, outcome_independent check_74559b725473_3 e f⟩
example : tests check_74559b725473_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第十条（节选）　大力推进法制计量，全面加强工业计量，紧跟国际前沿计量科技发展，积极拓展工程计量，加强计量检测技术的研究应用。
地方行动与政策成效分开记录
-/
def check_c52b15759124_10 : Rule :=
  ⟨"大力", ["推进"], "法制计量，全面加强工业计量，紧跟国际前沿计量科技发展，积极拓展工程计量，加强计量检测技术的研究应用"⟩
theorem rule_c52b15759124_10 (e : Evidence) (f : String → Fact) :
    ((review check_c52b15759124_10 e).1 = .recorded ↔
      check_c52b15759124_10.verbs ≠ [] ∧ e.scope check_c52b15759124_10.context = .yes ∧
      e.sameSubject check_c52b15759124_10.subject = .yes ∧
      ∀ v ∈ check_c52b15759124_10.verbs, e.measure v check_c52b15759124_10.subject = .yes) ∧
    review check_c52b15759124_10 {e with outcome := f} = ((review check_c52b15759124_10 e).1, f check_c52b15759124_10.subject) :=
  ⟨recorded_iff check_c52b15759124_10 e, outcome_independent check_c52b15759124_10 e f⟩
example : tests check_c52b15759124_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第十七条（节选）　建立知识产权激励机制，鼓励创建国家级和省级企业技术中心、知识产权联盟等载体。
地方行动与政策成效分开记录
-/
def check_c52b15759124_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "知识产权激励机制，鼓励创建国家级和省级企业技术中心、知识产权联盟等载体"⟩
theorem rule_c52b15759124_17 (e : Evidence) (f : String → Fact) :
    ((review check_c52b15759124_17 e).1 = .recorded ↔
      check_c52b15759124_17.verbs ≠ [] ∧ e.scope check_c52b15759124_17.context = .yes ∧
      e.sameSubject check_c52b15759124_17.subject = .yes ∧
      ∀ v ∈ check_c52b15759124_17.verbs, e.measure v check_c52b15759124_17.subject = .yes) ∧
    review check_c52b15759124_17 {e with outcome := f} = ((review check_c52b15759124_17 e).1, f check_c52b15759124_17.subject) :=
  ⟨recorded_iff check_c52b15759124_17 e, outcome_independent check_c52b15759124_17 e f⟩
example : tests check_c52b15759124_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第十八条（节选）　加强知识产权保护，完善知识产权保护体系，建立知识产权保护的举报、投诉、维权、援助平台以及有关案件行政处理的快速通道，完善行政执法与刑事司法衔接机制。
地方行动与政策成效分开记录
-/
def check_c52b15759124_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "知识产权保护，完善知识产权保护体系，建立知识产权保护的举报、投诉、维权、援助平台以及有关案件行政处理的快速通道，完善行政执法与刑事司法衔接机制"⟩
theorem rule_c52b15759124_18 (e : Evidence) (f : String → Fact) :
    ((review check_c52b15759124_18 e).1 = .recorded ↔
      check_c52b15759124_18.verbs ≠ [] ∧ e.scope check_c52b15759124_18.context = .yes ∧
      e.sameSubject check_c52b15759124_18.subject = .yes ∧
      ∀ v ∈ check_c52b15759124_18.verbs, e.measure v check_c52b15759124_18.subject = .yes) ∧
    review check_c52b15759124_18 {e with outcome := f} = ((review check_c52b15759124_18 e).1, f check_c52b15759124_18.subject) :=
  ⟨recorded_iff check_c52b15759124_18 e, outcome_independent check_c52b15759124_18 e f⟩
example : tests check_c52b15759124_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第二十条（节选）　加强技术性贸易措施信息服务，建立技术性贸易措施研究评议基地和公共信息、技术服务平台。
地方行动与政策成效分开记录
-/
def check_c52b15759124_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "技术性贸易措施信息服务，建立技术性贸易措施研究评议基地和公共信息、技术服务平台"⟩
theorem rule_c52b15759124_20 (e : Evidence) (f : String → Fact) :
    ((review check_c52b15759124_20 e).1 = .recorded ↔
      check_c52b15759124_20.verbs ≠ [] ∧ e.scope check_c52b15759124_20.context = .yes ∧
      e.sameSubject check_c52b15759124_20.subject = .yes ∧
      ∀ v ∈ check_c52b15759124_20.verbs, e.measure v check_c52b15759124_20.subject = .yes) ∧
    review check_c52b15759124_20 {e with outcome := f} = ((review check_c52b15759124_20 e).1, f check_c52b15759124_20.subject) :=
  ⟨recorded_iff check_c52b15759124_20 e, outcome_independent check_c52b15759124_20 e f⟩
example : tests check_c52b15759124_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第二十三条（节选）　推进品牌认定市场化和社会化，建立市场主导、专业规范、国际通行的第三方品牌评价机制，开展品牌价值评价指数发布，持续提升品牌价值。
地方行动与政策成效分开记录
-/
def check_c52b15759124_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "品牌认定市场化和社会化，建立市场主导、专业规范、国际通行的第三方品牌评价机制，开展品牌价值评价指数发布，持续提升品牌价值"⟩
theorem rule_c52b15759124_23 (e : Evidence) (f : String → Fact) :
    ((review check_c52b15759124_23 e).1 = .recorded ↔
      check_c52b15759124_23.verbs ≠ [] ∧ e.scope check_c52b15759124_23.context = .yes ∧
      e.sameSubject check_c52b15759124_23.subject = .yes ∧
      ∀ v ∈ check_c52b15759124_23.verbs, e.measure v check_c52b15759124_23.subject = .yes) ∧
    review check_c52b15759124_23 {e with outcome := f} = ((review check_c52b15759124_23 e).1, f check_c52b15759124_23.subject) :=
  ⟨recorded_iff check_c52b15759124_23 e, outcome_independent check_c52b15759124_23 e f⟩
example : tests check_c52b15759124_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第二十五条（节选）　推进品牌信用体系建设，建立品牌失信惩戒和淘汰退出机制，维护品牌的公信力、美誉度。
地方行动与政策成效分开记录
-/
def check_c52b15759124_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "品牌信用体系建设，建立品牌失信惩戒和淘汰退出机制，维护品牌的公信力、美誉度"⟩
theorem rule_c52b15759124_25 (e : Evidence) (f : String → Fact) :
    ((review check_c52b15759124_25 e).1 = .recorded ↔
      check_c52b15759124_25.verbs ≠ [] ∧ e.scope check_c52b15759124_25.context = .yes ∧
      e.sameSubject check_c52b15759124_25.subject = .yes ∧
      ∀ v ∈ check_c52b15759124_25.verbs, e.measure v check_c52b15759124_25.subject = .yes) ∧
    review check_c52b15759124_25 {e with outcome := f} = ((review check_c52b15759124_25 e).1, f check_c52b15759124_25.subject) :=
  ⟨recorded_iff check_c52b15759124_25 e, outcome_independent check_c52b15759124_25 e f⟩
example : tests check_c52b15759124_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第三十一条（节选）　加强计量、标准、检验检测、认证认可等质量专业技术人才培养力度；
地方行动与政策成效分开记录
-/
def check_c52b15759124_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "计量、标准、检验检测、认证认可等质量专业技术人才培养力度"⟩
theorem rule_c52b15759124_31 (e : Evidence) (f : String → Fact) :
    ((review check_c52b15759124_31 e).1 = .recorded ↔
      check_c52b15759124_31.verbs ≠ [] ∧ e.scope check_c52b15759124_31.context = .yes ∧
      e.sameSubject check_c52b15759124_31.subject = .yes ∧
      ∀ v ∈ check_c52b15759124_31.verbs, e.measure v check_c52b15759124_31.subject = .yes) ∧
    review check_c52b15759124_31 {e with outcome := f} = ((review check_c52b15759124_31 e).1, f check_c52b15759124_31.subject) :=
  ⟨recorded_iff check_c52b15759124_31 e, outcome_independent check_c52b15759124_31 e f⟩
example : tests check_c52b15759124_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第六条（节选）　积极引导和鼓励社会资本参与赤水河流域保护。
同一事项的两项地方行动记录
-/
def check_f328f43bb027_6 : Rule :=
  ⟨"积极", ["引导", "鼓励"], "社会资本参与赤水河流域保护"⟩
theorem rule_f328f43bb027_6 (e : Evidence) (f : String → Fact) :
    ((review check_f328f43bb027_6 e).1 = .recorded ↔
      check_f328f43bb027_6.verbs ≠ [] ∧ e.scope check_f328f43bb027_6.context = .yes ∧
      e.sameSubject check_f328f43bb027_6.subject = .yes ∧
      ∀ v ∈ check_f328f43bb027_6.verbs, e.measure v check_f328f43bb027_6.subject = .yes) ∧
    review check_f328f43bb027_6 {e with outcome := f} = ((review check_f328f43bb027_6 e).1, f check_f328f43bb027_6.subject) :=
  ⟨recorded_iff check_f328f43bb027_6 e, outcome_independent check_f328f43bb027_6 e f⟩
example : tests check_f328f43bb027_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第四十七条（节选）　鼓励在保护生态环境的前提下，充分利用赤水河流域内特有的气候、水、土壤、生物等资源，发展地方特色产业。
地方行动与政策成效分开记录
-/
def check_f328f43bb027_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "在保护生态环境的前提下，充分利用赤水河流域内特有的气候、水、土壤、生物等资源，发展地方特色产业"⟩
theorem rule_f328f43bb027_47 (e : Evidence) (f : String → Fact) :
    ((review check_f328f43bb027_47 e).1 = .recorded ↔
      check_f328f43bb027_47.verbs ≠ [] ∧ e.scope check_f328f43bb027_47.context = .yes ∧
      e.sameSubject check_f328f43bb027_47.subject = .yes ∧
      ∀ v ∈ check_f328f43bb027_47.verbs, e.measure v check_f328f43bb027_47.subject = .yes) ∧
    review check_f328f43bb027_47 {e with outcome := f} = ((review check_f328f43bb027_47 e).1, f check_f328f43bb027_47.subject) :=
  ⟨recorded_iff check_f328f43bb027_47 e, outcome_independent check_f328f43bb027_47 e f⟩
example : tests check_f328f43bb027_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第二十二条（节选）　加强林业、水文、气象、环境等部门监督、检测设施的管理，利用其成果为水源涵养保护工作服务。
地方行动与政策成效分开记录
-/
def check_7a3dcbde77b3_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "林业、水文、气象、环境等部门监督、检测设施的管理，利用其成果为水源涵养保护工作服务"⟩
theorem rule_7a3dcbde77b3_22 (e : Evidence) (f : String → Fact) :
    ((review check_7a3dcbde77b3_22 e).1 = .recorded ↔
      check_7a3dcbde77b3_22.verbs ≠ [] ∧ e.scope check_7a3dcbde77b3_22.context = .yes ∧
      e.sameSubject check_7a3dcbde77b3_22.subject = .yes ∧
      ∀ v ∈ check_7a3dcbde77b3_22.verbs, e.measure v check_7a3dcbde77b3_22.subject = .yes) ∧
    review check_7a3dcbde77b3_22 {e with outcome := f} = ((review check_7a3dcbde77b3_22 e).1, f check_7a3dcbde77b3_22.subject) :=
  ⟨recorded_iff check_7a3dcbde77b3_22 e, outcome_independent check_7a3dcbde77b3_22 e f⟩
example : tests check_7a3dcbde77b3_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第二十四条（节选）　省人民政府及其有关部门支持东部新区在一流科技领军人才、创新团队引进使用等方面先行先试，引进具有卓越科技组织才能的战略科学家。
地方行动与政策成效分开记录
-/
def check_422eb1c415b2_24 : Rule :=
  ⟨"省人民政府及其有关部门", ["支持"], "东部新区在一流科技领军人才、创新团队引进使用等方面先行先试，引进具有卓越科技组织才能的战略科学家"⟩
theorem rule_422eb1c415b2_24 (e : Evidence) (f : String → Fact) :
    ((review check_422eb1c415b2_24 e).1 = .recorded ↔
      check_422eb1c415b2_24.verbs ≠ [] ∧ e.scope check_422eb1c415b2_24.context = .yes ∧
      e.sameSubject check_422eb1c415b2_24.subject = .yes ∧
      ∀ v ∈ check_422eb1c415b2_24.verbs, e.measure v check_422eb1c415b2_24.subject = .yes) ∧
    review check_422eb1c415b2_24 {e with outcome := f} = ((review check_422eb1c415b2_24 e).1, f check_422eb1c415b2_24.subject) :=
  ⟨recorded_iff check_422eb1c415b2_24 e, outcome_independent check_422eb1c415b2_24 e f⟩
example : tests check_422eb1c415b2_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第三条（节选）　示范区全面实施创新驱动发展战略，在推进创新创业、科技成果转化、人才引进、科技金融结合、知识产权运用和保护、新型创新组织培育、产城融合等方面先行先试，建设创新驱动发展引领区、高端产业集聚区、开放创新示范区和西部地区发展新的增长极。
地方行动与政策成效分开记录
-/
def check_98d30541d00d_3 : Rule :=
  ⟨"示范区全面", ["实施"], "创新驱动发展战略，在推进创新创业、科技成果转化、人才引进、科技金融结合、知识产权运用和保护、新型创新组织培育、产城融合等方面先行先试，建设创新驱动发展引领区、高端产业集聚区、开放创新示范区和西部地区发展新的增长极"⟩
theorem rule_98d30541d00d_3 (e : Evidence) (f : String → Fact) :
    ((review check_98d30541d00d_3 e).1 = .recorded ↔
      check_98d30541d00d_3.verbs ≠ [] ∧ e.scope check_98d30541d00d_3.context = .yes ∧
      e.sameSubject check_98d30541d00d_3.subject = .yes ∧
      ∀ v ∈ check_98d30541d00d_3.verbs, e.measure v check_98d30541d00d_3.subject = .yes) ∧
    review check_98d30541d00d_3 {e with outcome := f} = ((review check_98d30541d00d_3 e).1, f check_98d30541d00d_3.subject) :=
  ⟨recorded_iff check_98d30541d00d_3 e, outcome_independent check_98d30541d00d_3 e f⟩
example : tests check_98d30541d00d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第七条（节选）　示范区培育激励创新的社会环境，开展科学技术普及和宣传工作，鼓励发明创造、科学探索和技术创新，提高公众科学素质，激发社会创新活力，优化社会营商环境。
地方行动与政策成效分开记录
-/
def check_98d30541d00d_7 : Rule :=
  ⟨"示范区", ["培育"], "激励创新的社会环境，开展科学技术普及和宣传工作，鼓励发明创造、科学探索和技术创新，提高公众科学素质，激发社会创新活力，优化社会营商环境"⟩
theorem rule_98d30541d00d_7 (e : Evidence) (f : String → Fact) :
    ((review check_98d30541d00d_7 e).1 = .recorded ↔
      check_98d30541d00d_7.verbs ≠ [] ∧ e.scope check_98d30541d00d_7.context = .yes ∧
      e.sameSubject check_98d30541d00d_7.subject = .yes ∧
      ∀ v ∈ check_98d30541d00d_7.verbs, e.measure v check_98d30541d00d_7.subject = .yes) ∧
    review check_98d30541d00d_7 {e with outcome := f} = ((review check_98d30541d00d_7 e).1, f check_98d30541d00d_7.subject) :=
  ⟨recorded_iff check_98d30541d00d_7 e, outcome_independent check_98d30541d00d_7 e f⟩
example : tests check_98d30541d00d_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第八条（节选）　省人民政府、成都市人民政府统筹协调示范区重大投资项目的建设，重点发展新一代信息技术、生物医药、高端装备及智能制造等战略性新兴产业，加快发展科技服务、金融服务、知识产权服务等现代化服务业和临空产业。
地方行动与政策成效分开记录
-/
def check_98d30541d00d_8 : Rule :=
  ⟨"省人民政府、成都市人民政府", ["统筹"], "协调示范区重大投资项目的建设，重点发展新一代信息技术、生物医药、高端装备及智能制造等战略性新兴产业，加快发展科技服务、金融服务、知识产权服务等现代化服务业和临空产业"⟩
theorem rule_98d30541d00d_8 (e : Evidence) (f : String → Fact) :
    ((review check_98d30541d00d_8 e).1 = .recorded ↔
      check_98d30541d00d_8.verbs ≠ [] ∧ e.scope check_98d30541d00d_8.context = .yes ∧
      e.sameSubject check_98d30541d00d_8.subject = .yes ∧
      ∀ v ∈ check_98d30541d00d_8.verbs, e.measure v check_98d30541d00d_8.subject = .yes) ∧
    review check_98d30541d00d_8 {e with outcome := f} = ((review check_98d30541d00d_8 e).1, f check_98d30541d00d_8.subject) :=
  ⟨recorded_iff check_98d30541d00d_8 e, outcome_independent check_98d30541d00d_8 e f⟩
example : tests check_98d30541d00d_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第十四条（节选）　示范区实施自主品牌、知识产权和标准化战略，强化市场主导作用和企业创新主体地位，构建产业创新体系。
地方行动与政策成效分开记录
-/
def check_98d30541d00d_14 : Rule :=
  ⟨"示范区", ["实施"], "自主品牌、知识产权和标准化战略，强化市场主导作用和企业创新主体地位，构建产业创新体系"⟩
theorem rule_98d30541d00d_14 (e : Evidence) (f : String → Fact) :
    ((review check_98d30541d00d_14 e).1 = .recorded ↔
      check_98d30541d00d_14.verbs ≠ [] ∧ e.scope check_98d30541d00d_14.context = .yes ∧
      e.sameSubject check_98d30541d00d_14.subject = .yes ∧
      ∀ v ∈ check_98d30541d00d_14.verbs, e.measure v check_98d30541d00d_14.subject = .yes) ∧
    review check_98d30541d00d_14 {e with outcome := f} = ((review check_98d30541d00d_14 e).1, f check_98d30541d00d_14.subject) :=
  ⟨recorded_iff check_98d30541d00d_14 e, outcome_independent check_98d30541d00d_14 e f⟩
example : tests check_98d30541d00d_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第二十五条（节选）　示范区健全创新创业的知识产权扶持政策，对优秀创业项目的知识产权申请、转化运用给予资金和项目支持。
地方行动与政策成效分开记录
-/
def check_98d30541d00d_25 : Rule :=
  ⟨"示范区", ["健全"], "创新创业的知识产权扶持政策，对优秀创业项目的知识产权申请、转化运用给予资金和项目支持"⟩
theorem rule_98d30541d00d_25 (e : Evidence) (f : String → Fact) :
    ((review check_98d30541d00d_25 e).1 = .recorded ↔
      check_98d30541d00d_25.verbs ≠ [] ∧ e.scope check_98d30541d00d_25.context = .yes ∧
      e.sameSubject check_98d30541d00d_25.subject = .yes ∧
      ∀ v ∈ check_98d30541d00d_25.verbs, e.measure v check_98d30541d00d_25.subject = .yes) ∧
    review check_98d30541d00d_25 {e with outcome := f} = ((review check_98d30541d00d_25 e).1, f check_98d30541d00d_25.subject) :=
  ⟨recorded_iff check_98d30541d00d_25 e, outcome_independent check_98d30541d00d_25 e f⟩
example : tests check_98d30541d00d_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第三十条（节选）　示范区建立科技金融服务平台，通过政府引导、民间资金参与、市场化运作，建立债券融资服务、股权融资服务、增值服务等信息服务体系，引导科技信贷产品创新，加强科技与金融融合，为企业提供投融资信息服务。
地方行动与政策成效分开记录
-/
def check_98d30541d00d_30 : Rule :=
  ⟨"示范区", ["建立"], "科技金融服务平台，通过政府引导、民间资金参与、市场化运作，建立债券融资服务、股权融资服务、增值服务等信息服务体系，引导科技信贷产品创新，加强科技与金融融合，为企业提供投融资信息服务"⟩
theorem rule_98d30541d00d_30 (e : Evidence) (f : String → Fact) :
    ((review check_98d30541d00d_30 e).1 = .recorded ↔
      check_98d30541d00d_30.verbs ≠ [] ∧ e.scope check_98d30541d00d_30.context = .yes ∧
      e.sameSubject check_98d30541d00d_30.subject = .yes ∧
      ∀ v ∈ check_98d30541d00d_30.verbs, e.measure v check_98d30541d00d_30.subject = .yes) ∧
    review check_98d30541d00d_30 {e with outcome := f} = ((review check_98d30541d00d_30 e).1, f check_98d30541d00d_30.subject) :=
  ⟨recorded_iff check_98d30541d00d_30 e, outcome_independent check_98d30541d00d_30 e f⟩
example : tests check_98d30541d00d_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第五十四条（节选）　加强知识产权侵权预警和风险防范工作，健全知识产权侵权举报投诉、维权援助、纠纷调解处理、仲裁、侵权查处机制，加强知识产权综合行政执法，将侵权行为信息纳入社会信用记录。
地方行动与政策成效分开记录
-/
def check_98d30541d00d_54 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "知识产权侵权预警和风险防范工作，健全知识产权侵权举报投诉、维权援助、纠纷调解处理、仲裁、侵权查处机制，加强知识产权综合行政执法，将侵权行为信息纳入社会信用记录"⟩
theorem rule_98d30541d00d_54 (e : Evidence) (f : String → Fact) :
    ((review check_98d30541d00d_54 e).1 = .recorded ↔
      check_98d30541d00d_54.verbs ≠ [] ∧ e.scope check_98d30541d00d_54.context = .yes ∧
      e.sameSubject check_98d30541d00d_54.subject = .yes ∧
      ∀ v ∈ check_98d30541d00d_54.verbs, e.measure v check_98d30541d00d_54.subject = .yes) ∧
    review check_98d30541d00d_54 {e with outcome := f} = ((review check_98d30541d00d_54 e).1, f check_98d30541d00d_54.subject) :=
  ⟨recorded_iff check_98d30541d00d_54 e, outcome_independent check_98d30541d00d_54 e f⟩
example : tests check_98d30541d00d_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
