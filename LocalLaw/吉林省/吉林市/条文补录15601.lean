import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第十四条（节选）　培育和引导开展影响力大、公众参与性强的有地方特色的旅游节庆活动。
同一事项的两项地方行动记录
-/
def check_ef06595ad1cd_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育", "引导"], "开展影响力大、公众参与性强的有地方特色的旅游节庆活动"⟩
theorem rule_ef06595ad1cd_14 (e : Evidence) (f : String → Fact) :
    ((review check_ef06595ad1cd_14 e).1 = .recorded ↔
      check_ef06595ad1cd_14.verbs ≠ [] ∧ e.scope check_ef06595ad1cd_14.context = .yes ∧
      e.sameSubject check_ef06595ad1cd_14.subject = .yes ∧
      ∀ v ∈ check_ef06595ad1cd_14.verbs, e.measure v check_ef06595ad1cd_14.subject = .yes) ∧
    review check_ef06595ad1cd_14 {e with outcome := f} = ((review check_ef06595ad1cd_14 e).1, f check_ef06595ad1cd_14.subject) :=
  ⟨recorded_iff check_ef06595ad1cd_14 e, outcome_independent check_ef06595ad1cd_14 e f⟩
example : tests check_ef06595ad1cd_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第十九条（节选）　建立节假日旅游预报制度，完善旅游警示信息发布系统。
地方行动与政策成效分开记录
-/
def check_ef06595ad1cd_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "节假日旅游预报制度，完善旅游警示信息发布系统"⟩
theorem rule_ef06595ad1cd_19 (e : Evidence) (f : String → Fact) :
    ((review check_ef06595ad1cd_19 e).1 = .recorded ↔
      check_ef06595ad1cd_19.verbs ≠ [] ∧ e.scope check_ef06595ad1cd_19.context = .yes ∧
      e.sameSubject check_ef06595ad1cd_19.subject = .yes ∧
      ∀ v ∈ check_ef06595ad1cd_19.verbs, e.measure v check_ef06595ad1cd_19.subject = .yes) ∧
    review check_ef06595ad1cd_19 {e with outcome := f} = ((review check_ef06595ad1cd_19 e).1, f check_ef06595ad1cd_19.subject) :=
  ⟨recorded_iff check_ef06595ad1cd_19 e, outcome_independent check_ef06595ad1cd_19 e f⟩
example : tests check_ef06595ad1cd_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第三十六条（节选）　实行旅行社诚信经营、导游人员诚信执业公告及奖惩制度和旅游投诉披露制度。
地方行动与政策成效分开记录
-/
def check_ef06595ad1cd_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "旅行社诚信经营、导游人员诚信执业公告及奖惩制度和旅游投诉披露制度"⟩
theorem rule_ef06595ad1cd_36 (e : Evidence) (f : String → Fact) :
    ((review check_ef06595ad1cd_36 e).1 = .recorded ↔
      check_ef06595ad1cd_36.verbs ≠ [] ∧ e.scope check_ef06595ad1cd_36.context = .yes ∧
      e.sameSubject check_ef06595ad1cd_36.subject = .yes ∧
      ∀ v ∈ check_ef06595ad1cd_36.verbs, e.measure v check_ef06595ad1cd_36.subject = .yes) ∧
    review check_ef06595ad1cd_36 {e with outcome := f} = ((review check_ef06595ad1cd_36 e).1, f check_ef06595ad1cd_36.subject) :=
  ⟨recorded_iff check_ef06595ad1cd_36 e, outcome_independent check_ef06595ad1cd_36 e f⟩
example : tests check_ef06595ad1cd_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第二十条（节选）　推进学校厕所改造建设、旅游厕所提档升级。
地方行动与政策成效分开记录
-/
def check_331f7a43daa4_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "学校厕所改造建设、旅游厕所提档升级"⟩
theorem rule_331f7a43daa4_20 (e : Evidence) (f : String → Fact) :
    ((review check_331f7a43daa4_20 e).1 = .recorded ↔
      check_331f7a43daa4_20.verbs ≠ [] ∧ e.scope check_331f7a43daa4_20.context = .yes ∧
      e.sameSubject check_331f7a43daa4_20.subject = .yes ∧
      ∀ v ∈ check_331f7a43daa4_20.verbs, e.measure v check_331f7a43daa4_20.subject = .yes) ∧
    review check_331f7a43daa4_20 {e with outcome := f} = ((review check_331f7a43daa4_20 e).1, f check_331f7a43daa4_20.subject) :=
  ⟨recorded_iff check_331f7a43daa4_20 e, outcome_independent check_331f7a43daa4_20 e f⟩
example : tests check_331f7a43daa4_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
