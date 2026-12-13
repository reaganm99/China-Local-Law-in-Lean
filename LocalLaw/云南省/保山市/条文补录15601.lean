import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第十六条（节选）　推广秸秆综合利用新技术和新方法，提高秸秆资源化利用水平。
地方行动与政策成效分开记录
-/
def check_84cd01a5f514_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推广"], "秸秆综合利用新技术和新方法，提高秸秆资源化利用水平"⟩
theorem rule_84cd01a5f514_16 (e : Evidence) (f : String → Fact) :
    ((review check_84cd01a5f514_16 e).1 = .recorded ↔
      check_84cd01a5f514_16.verbs ≠ [] ∧ e.scope check_84cd01a5f514_16.context = .yes ∧
      e.sameSubject check_84cd01a5f514_16.subject = .yes ∧
      ∀ v ∈ check_84cd01a5f514_16.verbs, e.measure v check_84cd01a5f514_16.subject = .yes) ∧
    review check_84cd01a5f514_16 {e with outcome := f} = ((review check_84cd01a5f514_16 e).1, f check_84cd01a5f514_16.subject) :=
  ⟨recorded_iff check_84cd01a5f514_16 e, outcome_independent check_84cd01a5f514_16 e f⟩
example : tests check_84cd01a5f514_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第三十二条（节选）　鼓励和支持社会力量依托生态、温泉、传统中医药、少数民族医药等资源，科学合理开发老年旅居休闲、温泉康养、中医保健、医疗康复和文化体育等地方特色品牌项目以及老年医疗药品、绿色保健食品等健康产品。
同一事项的两项地方行动记录
-/
def check_a71f237d9f2d_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会力量依托生态、温泉、传统中医药、少数民族医药等资源，科学合理开发老年旅居休闲、温泉康养、中医保健、医疗康复和文化体育等地方特色品牌项目以及老年医疗药品、绿色保健食品等健康产品"⟩
theorem rule_a71f237d9f2d_32 (e : Evidence) (f : String → Fact) :
    ((review check_a71f237d9f2d_32 e).1 = .recorded ↔
      check_a71f237d9f2d_32.verbs ≠ [] ∧ e.scope check_a71f237d9f2d_32.context = .yes ∧
      e.sameSubject check_a71f237d9f2d_32.subject = .yes ∧
      ∀ v ∈ check_a71f237d9f2d_32.verbs, e.measure v check_a71f237d9f2d_32.subject = .yes) ∧
    review check_a71f237d9f2d_32 {e with outcome := f} = ((review check_a71f237d9f2d_32 e).1, f check_a71f237d9f2d_32.subject) :=
  ⟨recorded_iff check_a71f237d9f2d_32 e, outcome_independent check_a71f237d9f2d_32 e f⟩
example : tests check_a71f237d9f2d_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
