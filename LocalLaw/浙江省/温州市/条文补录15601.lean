import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第十四条（节选）　推进数字产业化和产业数字化，重点培育特色物联网、智能计算等数字经济新产业，推动传统产业在企业内部的研发设计、生产制造、经营管理、营销服务等环节数字化应用，以及企业间的产业链供应链的数字化协同，构建数字经济发展生态。
地方行动与政策成效分开记录
-/
def check_9fe79acee7f5_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "数字产业化和产业数字化，重点培育特色物联网、智能计算等数字经济新产业，推动传统产业在企业内部的研发设计、生产制造、经营管理、营销服务等环节数字化应用，以及企业间的产业链供应链的数字化协同，构建数字经济发展生态"⟩
theorem rule_9fe79acee7f5_14 (e : Evidence) (f : String → Fact) :
    ((review check_9fe79acee7f5_14 e).1 = .recorded ↔
      check_9fe79acee7f5_14.verbs ≠ [] ∧ e.scope check_9fe79acee7f5_14.context = .yes ∧
      e.sameSubject check_9fe79acee7f5_14.subject = .yes ∧
      ∀ v ∈ check_9fe79acee7f5_14.verbs, e.measure v check_9fe79acee7f5_14.subject = .yes) ∧
    review check_9fe79acee7f5_14 {e with outcome := f} = ((review check_9fe79acee7f5_14 e).1, f check_9fe79acee7f5_14.subject) :=
  ⟨recorded_iff check_9fe79acee7f5_14 e, outcome_independent check_9fe79acee7f5_14 e f⟩
example : tests check_9fe79acee7f5_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第二十二条（节选）　市、县（市、区）人民政府完善规划引导、多元合作、分类管理、财政激励、购买服务、人才流转、投融资扶持、准入退出等机制，对非公有制经济组织参与发展社会事业，实施平等待遇。
地方行动与政策成效分开记录
-/
def check_9fe79acee7f5_22 : Rule :=
  ⟨"市、县（市、区）人民政府", ["完善"], "规划引导、多元合作、分类管理、财政激励、购买服务、人才流转、投融资扶持、准入退出等机制，对非公有制经济组织参与发展社会事业，实施平等待遇"⟩
theorem rule_9fe79acee7f5_22 (e : Evidence) (f : String → Fact) :
    ((review check_9fe79acee7f5_22 e).1 = .recorded ↔
      check_9fe79acee7f5_22.verbs ≠ [] ∧ e.scope check_9fe79acee7f5_22.context = .yes ∧
      e.sameSubject check_9fe79acee7f5_22.subject = .yes ∧
      ∀ v ∈ check_9fe79acee7f5_22.verbs, e.measure v check_9fe79acee7f5_22.subject = .yes) ∧
    review check_9fe79acee7f5_22 {e with outcome := f} = ((review check_9fe79acee7f5_22 e).1, f check_9fe79acee7f5_22.subject) :=
  ⟨recorded_iff check_9fe79acee7f5_22 e, outcome_independent check_9fe79acee7f5_22 e f⟩
example : tests check_9fe79acee7f5_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第三十五条（节选）　完善个人债务集中清理机制，鼓励和支持因生产经营导致丧失清偿债务能力或者资产不足以清偿全部债务的非公有制经济人士，依法重新创业就业。
地方行动与政策成效分开记录
-/
def check_9fe79acee7f5_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "个人债务集中清理机制，鼓励和支持因生产经营导致丧失清偿债务能力或者资产不足以清偿全部债务的非公有制经济人士，依法重新创业就业"⟩
theorem rule_9fe79acee7f5_35 (e : Evidence) (f : String → Fact) :
    ((review check_9fe79acee7f5_35 e).1 = .recorded ↔
      check_9fe79acee7f5_35.verbs ≠ [] ∧ e.scope check_9fe79acee7f5_35.context = .yes ∧
      e.sameSubject check_9fe79acee7f5_35.subject = .yes ∧
      ∀ v ∈ check_9fe79acee7f5_35.verbs, e.measure v check_9fe79acee7f5_35.subject = .yes) ∧
    review check_9fe79acee7f5_35 {e with outcome := f} = ((review check_9fe79acee7f5_35 e).1, f check_9fe79acee7f5_35.subject) :=
  ⟨recorded_iff check_9fe79acee7f5_35 e, outcome_independent check_9fe79acee7f5_35 e f⟩
example : tests check_9fe79acee7f5_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第十七条（节选）　加强楠溪江保护范围内森林植被建设保护，增强森林生态效能。
地方行动与政策成效分开记录
-/
def check_081b90d7483a_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "楠溪江保护范围内森林植被建设保护，增强森林生态效能"⟩
theorem rule_081b90d7483a_17 (e : Evidence) (f : String → Fact) :
    ((review check_081b90d7483a_17 e).1 = .recorded ↔
      check_081b90d7483a_17.verbs ≠ [] ∧ e.scope check_081b90d7483a_17.context = .yes ∧
      e.sameSubject check_081b90d7483a_17.subject = .yes ∧
      ∀ v ∈ check_081b90d7483a_17.verbs, e.measure v check_081b90d7483a_17.subject = .yes) ∧
    review check_081b90d7483a_17 {e with outcome := f} = ((review check_081b90d7483a_17 e).1, f check_081b90d7483a_17.subject) :=
  ⟨recorded_iff check_081b90d7483a_17 e, outcome_independent check_081b90d7483a_17 e f⟩
example : tests check_081b90d7483a_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
