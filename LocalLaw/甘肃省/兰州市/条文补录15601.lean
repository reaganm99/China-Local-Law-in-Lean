import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第五十五条（节选）　推广应用符合老年人需求特点的智能信息技术，帮助老年人解决运用智能技术困难。
地方行动与政策成效分开记录
-/
def check_e0f019f0edb5_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推广"], "应用符合老年人需求特点的智能信息技术，帮助老年人解决运用智能技术困难"⟩
theorem rule_e0f019f0edb5_55 (e : Evidence) (f : String → Fact) :
    ((review check_e0f019f0edb5_55 e).1 = .recorded ↔
      check_e0f019f0edb5_55.verbs ≠ [] ∧ e.scope check_e0f019f0edb5_55.context = .yes ∧
      e.sameSubject check_e0f019f0edb5_55.subject = .yes ∧
      ∀ v ∈ check_e0f019f0edb5_55.verbs, e.measure v check_e0f019f0edb5_55.subject = .yes) ∧
    review check_e0f019f0edb5_55 {e with outcome := f} = ((review check_e0f019f0edb5_55 e).1, f check_e0f019f0edb5_55.subject) :=
  ⟨recorded_iff check_e0f019f0edb5_55 e, outcome_independent check_e0f019f0edb5_55 e f⟩
example : tests check_e0f019f0edb5_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第八条（节选）　市、县（区）人民政府设立的爱国卫生运动委员会（以下简称爱卫会）是本级人民政府统筹爱国卫生工作的议事协调机构，负责组织协调本行政区域内的爱国卫生工作。
地方行动与政策成效分开记录
-/
def check_8633607682b5_8 : Rule :=
  ⟨"市、县（区）人民政府设立的爱国卫生运动委员会（以下简称爱卫会）是本级人民政府", ["统筹"], "爱国卫生工作的议事协调机构，负责组织协调本行政区域内的爱国卫生工作"⟩
theorem rule_8633607682b5_8 (e : Evidence) (f : String → Fact) :
    ((review check_8633607682b5_8 e).1 = .recorded ↔
      check_8633607682b5_8.verbs ≠ [] ∧ e.scope check_8633607682b5_8.context = .yes ∧
      e.sameSubject check_8633607682b5_8.subject = .yes ∧
      ∀ v ∈ check_8633607682b5_8.verbs, e.measure v check_8633607682b5_8.subject = .yes) ∧
    review check_8633607682b5_8 {e with outcome := f} = ((review check_8633607682b5_8 e).1, f check_8633607682b5_8.subject) :=
  ⟨recorded_iff check_8633607682b5_8 e, outcome_independent check_8633607682b5_8 e f⟩
example : tests check_8633607682b5_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第三十五条（节选）　建立健全人大代表、政协委员联系群众制度，依托乡镇人民政府（街道办事处）、村（居）民委员会，开展各级人大代表、政协委员接待日活动，听取群众意见建议。
地方行动与政策成效分开记录
-/
def check_a6cc13ee45bf_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "人大代表、政协委员联系群众制度，依托乡镇人民政府（街道办事处）、村（居）民委员会，开展各级人大代表、政协委员接待日活动，听取群众意见建议"⟩
theorem rule_a6cc13ee45bf_35 (e : Evidence) (f : String → Fact) :
    ((review check_a6cc13ee45bf_35 e).1 = .recorded ↔
      check_a6cc13ee45bf_35.verbs ≠ [] ∧ e.scope check_a6cc13ee45bf_35.context = .yes ∧
      e.sameSubject check_a6cc13ee45bf_35.subject = .yes ∧
      ∀ v ∈ check_a6cc13ee45bf_35.verbs, e.measure v check_a6cc13ee45bf_35.subject = .yes) ∧
    review check_a6cc13ee45bf_35 {e with outcome := f} = ((review check_a6cc13ee45bf_35 e).1, f check_a6cc13ee45bf_35.subject) :=
  ⟨recorded_iff check_a6cc13ee45bf_35 e, outcome_independent check_a6cc13ee45bf_35 e f⟩
example : tests check_a6cc13ee45bf_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第三十六条（节选）　建立基层治理专家库制度，支持经济、法律、社会工作、文化旅游、生态保护、农业农村等领域的专业人才参与基层治理研究，为基层治理工作提供咨询、分析、评估等智力支持。
地方行动与政策成效分开记录
-/
def check_a6cc13ee45bf_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "基层治理专家库制度，支持经济、法律、社会工作、文化旅游、生态保护、农业农村等领域的专业人才参与基层治理研究，为基层治理工作提供咨询、分析、评估等智力支持"⟩
theorem rule_a6cc13ee45bf_36 (e : Evidence) (f : String → Fact) :
    ((review check_a6cc13ee45bf_36 e).1 = .recorded ↔
      check_a6cc13ee45bf_36.verbs ≠ [] ∧ e.scope check_a6cc13ee45bf_36.context = .yes ∧
      e.sameSubject check_a6cc13ee45bf_36.subject = .yes ∧
      ∀ v ∈ check_a6cc13ee45bf_36.verbs, e.measure v check_a6cc13ee45bf_36.subject = .yes) ∧
    review check_a6cc13ee45bf_36 {e with outcome := f} = ((review check_a6cc13ee45bf_36 e).1, f check_a6cc13ee45bf_36.subject) :=
  ⟨recorded_iff check_a6cc13ee45bf_36 e, outcome_independent check_a6cc13ee45bf_36 e f⟩
example : tests check_a6cc13ee45bf_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第三十二条（节选）　市人民政府实施领军人才计划。
地方行动与政策成效分开记录
-/
def check_7e245bdd920b_32 : Rule :=
  ⟨"市人民政府", ["实施"], "领军人才计划"⟩
theorem rule_7e245bdd920b_32 (e : Evidence) (f : String → Fact) :
    ((review check_7e245bdd920b_32 e).1 = .recorded ↔
      check_7e245bdd920b_32.verbs ≠ [] ∧ e.scope check_7e245bdd920b_32.context = .yes ∧
      e.sameSubject check_7e245bdd920b_32.subject = .yes ∧
      ∀ v ∈ check_7e245bdd920b_32.verbs, e.measure v check_7e245bdd920b_32.subject = .yes) ∧
    review check_7e245bdd920b_32 {e with outcome := f} = ((review check_7e245bdd920b_32 e).1, f check_7e245bdd920b_32.subject) :=
  ⟨recorded_iff check_7e245bdd920b_32 e, outcome_independent check_7e245bdd920b_32 e f⟩
example : tests check_7e245bdd920b_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第三十九条（节选）　建立以政府投入为引导，以企业投入为主体，以市场融资、外资引进、社会投入为补充的多渠道科学技术经费投入体制。
地方行动与政策成效分开记录
-/
def check_7e245bdd920b_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "以政府投入为引导，以企业投入为主体，以市场融资、外资引进、社会投入为补充的多渠道科学技术经费投入体制"⟩
theorem rule_7e245bdd920b_39 (e : Evidence) (f : String → Fact) :
    ((review check_7e245bdd920b_39 e).1 = .recorded ↔
      check_7e245bdd920b_39.verbs ≠ [] ∧ e.scope check_7e245bdd920b_39.context = .yes ∧
      e.sameSubject check_7e245bdd920b_39.subject = .yes ∧
      ∀ v ∈ check_7e245bdd920b_39.verbs, e.measure v check_7e245bdd920b_39.subject = .yes) ∧
    review check_7e245bdd920b_39 {e with outcome := f} = ((review check_7e245bdd920b_39 e).1, f check_7e245bdd920b_39.subject) :=
  ⟨recorded_iff check_7e245bdd920b_39 e, outcome_independent check_7e245bdd920b_39 e f⟩
example : tests check_7e245bdd920b_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
