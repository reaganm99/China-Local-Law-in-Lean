import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第十八条（节选）　代表大会会议公开举行，会议议程、日程和会议情况予以公开。
专门事项的工作原则与地方行动
-/
def check_c1021ec9d121_18 : Rule :=
  ⟨"代表大会会议", ["公开"], "举行，会议议程、日程和会议情况予以公开"⟩
theorem rule_c1021ec9d121_18 (e : Evidence) (f : String → Fact) :
    ((review check_c1021ec9d121_18 e).1 = .recorded ↔
      check_c1021ec9d121_18.verbs ≠ [] ∧ e.scope check_c1021ec9d121_18.context = .yes ∧
      e.sameSubject check_c1021ec9d121_18.subject = .yes ∧
      ∀ v ∈ check_c1021ec9d121_18.verbs, e.measure v check_c1021ec9d121_18.subject = .yes) ∧
    review check_c1021ec9d121_18 {e with outcome := f} = ((review check_c1021ec9d121_18 e).1, f check_c1021ec9d121_18.subject) :=
  ⟨recorded_iff check_c1021ec9d121_18 e, outcome_independent check_c1021ec9d121_18 e f⟩
example : tests check_c1021ec9d121_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第二十五条（节选）　乡（镇）人民政府确定的农村公路养护管理机构具体负责乡、村道的养护管理工作。
专门事项的工作原则与地方行动
-/
def check_fdc9dd0261d6_25 : Rule :=
  ⟨"乡（镇）人民政府确定的农村公路养护管理机构具体", ["负责"], "乡、村道的养护管理工作"⟩
theorem rule_fdc9dd0261d6_25 (e : Evidence) (f : String → Fact) :
    ((review check_fdc9dd0261d6_25 e).1 = .recorded ↔
      check_fdc9dd0261d6_25.verbs ≠ [] ∧ e.scope check_fdc9dd0261d6_25.context = .yes ∧
      e.sameSubject check_fdc9dd0261d6_25.subject = .yes ∧
      ∀ v ∈ check_fdc9dd0261d6_25.verbs, e.measure v check_fdc9dd0261d6_25.subject = .yes) ∧
    review check_fdc9dd0261d6_25 {e with outcome := f} = ((review check_fdc9dd0261d6_25 e).1, f check_fdc9dd0261d6_25.subject) :=
  ⟨recorded_iff check_fdc9dd0261d6_25 e, outcome_independent check_fdc9dd0261d6_25 e f⟩
example : tests check_fdc9dd0261d6_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第二十八条（节选）　鼓励在禁止携带犬只进入的公共场所周边设置宠物寄养处，方便养犬人临时寄养犬只。
专门事项的工作原则与地方行动
-/
def check_5432534a8641_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "在禁止携带犬只进入的公共场所周边设置宠物寄养处，方便养犬人临时寄养犬只"⟩
theorem rule_5432534a8641_28 (e : Evidence) (f : String → Fact) :
    ((review check_5432534a8641_28 e).1 = .recorded ↔
      check_5432534a8641_28.verbs ≠ [] ∧ e.scope check_5432534a8641_28.context = .yes ∧
      e.sameSubject check_5432534a8641_28.subject = .yes ∧
      ∀ v ∈ check_5432534a8641_28.verbs, e.measure v check_5432534a8641_28.subject = .yes) ∧
    review check_5432534a8641_28 {e with outcome := f} = ((review check_5432534a8641_28 e).1, f check_5432534a8641_28.subject) :=
  ⟨recorded_iff check_5432534a8641_28 e, outcome_independent check_5432534a8641_28 e f⟩
example : tests check_5432534a8641_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
