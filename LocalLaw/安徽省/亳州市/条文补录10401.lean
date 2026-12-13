import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第三十三条（节选）　市、区人民政府鼓励整理、挖掘、研究和利用历史文化资源，打造区域品牌，开发具有地方特色的文化艺术产品。
工作措施与目标分列核对
-/
def check_58af7047817d_33 : Rule :=
  ⟨"市、区人民政府", ["鼓励"], "整理、挖掘、研究和利用历史文化资源，打造区域品牌，开发具有地方特色的文化艺术产品"⟩
theorem rule_58af7047817d_33 (e : Evidence) (f : String → Fact) :
    ((review check_58af7047817d_33 e).1 = .recorded ↔
      check_58af7047817d_33.verbs ≠ [] ∧ e.scope check_58af7047817d_33.context = .yes ∧
      e.sameSubject check_58af7047817d_33.subject = .yes ∧
      ∀ v ∈ check_58af7047817d_33.verbs, e.measure v check_58af7047817d_33.subject = .yes) ∧
    review check_58af7047817d_33 {e with outcome := f} = ((review check_58af7047817d_33 e).1, f check_58af7047817d_33.subject) :=
  ⟨recorded_iff check_58af7047817d_33 e, outcome_independent check_58af7047817d_33 e f⟩
example : tests check_58af7047817d_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第二十一条（节选）　市、县（区）人民政府鼓励依托人文历史、自然景观、传统文化、体育赛事、特色美食、田园风光等资源，举办具有影响力、公众参与性强的特色节庆活动，开发和培育特色节庆旅游品牌。
工作措施与目标分列核对
-/
def check_a488190405c7_21 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励"], "依托人文历史、自然景观、传统文化、体育赛事、特色美食、田园风光等资源，举办具有影响力、公众参与性强的特色节庆活动，开发和培育特色节庆旅游品牌"⟩
theorem rule_a488190405c7_21 (e : Evidence) (f : String → Fact) :
    ((review check_a488190405c7_21 e).1 = .recorded ↔
      check_a488190405c7_21.verbs ≠ [] ∧ e.scope check_a488190405c7_21.context = .yes ∧
      e.sameSubject check_a488190405c7_21.subject = .yes ∧
      ∀ v ∈ check_a488190405c7_21.verbs, e.measure v check_a488190405c7_21.subject = .yes) ∧
    review check_a488190405c7_21 {e with outcome := f} = ((review check_a488190405c7_21 e).1, f check_a488190405c7_21.subject) :=
  ⟨recorded_iff check_a488190405c7_21 e, outcome_independent check_a488190405c7_21 e f⟩
example : tests check_a488190405c7_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第二十五条（节选）　鼓励和支持具备条件的旅游景区（点）逐步扩大享受门票费用减免的旅游者范围。
两项措施逐项核对
-/
def check_a488190405c7_25 : Rule :=
  ⟨"", ["鼓励", "支持"], "具备条件的旅游景区（点）逐步扩大享受门票费用减免的旅游者范围"⟩
theorem rule_a488190405c7_25 (e : Evidence) (f : String → Fact) :
    ((review check_a488190405c7_25 e).1 = .recorded ↔
      check_a488190405c7_25.verbs ≠ [] ∧ e.scope check_a488190405c7_25.context = .yes ∧
      e.sameSubject check_a488190405c7_25.subject = .yes ∧
      ∀ v ∈ check_a488190405c7_25.verbs, e.measure v check_a488190405c7_25.subject = .yes) ∧
    review check_a488190405c7_25 {e with outcome := f} = ((review check_a488190405c7_25 e).1, f check_a488190405c7_25.subject) :=
  ⟨recorded_iff check_a488190405c7_25 e, outcome_independent check_a488190405c7_25 e f⟩
example : tests check_a488190405c7_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
