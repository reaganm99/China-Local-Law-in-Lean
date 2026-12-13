import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第十四条（节选）　市人民代表大会常务委员会建立立法项目库，为编制年度立法计划做好立法项目储备。
工作措施与目标分列核对
-/
def check_463c8cd5aa99_14 : Rule :=
  ⟨"市人民代表大会常务委员会", ["建立"], "立法项目库，为编制年度立法计划做好立法项目储备"⟩
theorem rule_463c8cd5aa99_14 (e : Evidence) (f : String → Fact) :
    ((review check_463c8cd5aa99_14 e).1 = .recorded ↔
      check_463c8cd5aa99_14.verbs ≠ [] ∧ e.scope check_463c8cd5aa99_14.context = .yes ∧
      e.sameSubject check_463c8cd5aa99_14.subject = .yes ∧
      ∀ v ∈ check_463c8cd5aa99_14.verbs, e.measure v check_463c8cd5aa99_14.subject = .yes) ∧
    review check_463c8cd5aa99_14 {e with outcome := f} = ((review check_463c8cd5aa99_14 e).1, f check_463c8cd5aa99_14.subject) :=
  ⟨recorded_iff check_463c8cd5aa99_14 e, outcome_independent check_463c8cd5aa99_14 e f⟩
example : tests check_463c8cd5aa99_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第七十九条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_463c8cd5aa99_79 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_463c8cd5aa99_79 (e : Evidence) (f : String → Fact) :
    ((review check_463c8cd5aa99_79 e).1 = .recorded ↔
      check_463c8cd5aa99_79.verbs ≠ [] ∧ e.scope check_463c8cd5aa99_79.context = .yes ∧
      e.sameSubject check_463c8cd5aa99_79.subject = .yes ∧
      ∀ v ∈ check_463c8cd5aa99_79.verbs, e.measure v check_463c8cd5aa99_79.subject = .yes) ∧
    review check_463c8cd5aa99_79 {e with outcome := f} = ((review check_463c8cd5aa99_79 e).1, f check_463c8cd5aa99_79.subject) :=
  ⟨recorded_iff check_463c8cd5aa99_79 e, outcome_independent check_463c8cd5aa99_79 e f⟩
example : tests check_463c8cd5aa99_79 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第八条（节选）　鼓励发展新型建造方式，推广绿色建筑、装配式建筑以及商品房全装修，支持使用可再生、可循环利用的绿色建材和施工周转工具，减少建筑垃圾的产生。
工作措施与目标分列核对
-/
def check_5652cb56fbaf_8 : Rule :=
  ⟨"", ["鼓励"], "发展新型建造方式，推广绿色建筑、装配式建筑以及商品房全装修，支持使用可再生、可循环利用的绿色建材和施工周转工具，减少建筑垃圾的产生"⟩
theorem rule_5652cb56fbaf_8 (e : Evidence) (f : String → Fact) :
    ((review check_5652cb56fbaf_8 e).1 = .recorded ↔
      check_5652cb56fbaf_8.verbs ≠ [] ∧ e.scope check_5652cb56fbaf_8.context = .yes ∧
      e.sameSubject check_5652cb56fbaf_8.subject = .yes ∧
      ∀ v ∈ check_5652cb56fbaf_8.verbs, e.measure v check_5652cb56fbaf_8.subject = .yes) ∧
    review check_5652cb56fbaf_8 {e with outcome := f} = ((review check_5652cb56fbaf_8 e).1, f check_5652cb56fbaf_8.subject) :=
  ⟨recorded_iff check_5652cb56fbaf_8 e, outcome_independent check_5652cb56fbaf_8 e f⟩
example : tests check_5652cb56fbaf_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第二十一条（节选）　鼓励有条件的机关、企事业单位将自用机动车停车设施向社会开放，实行机动车错时共享停放。
工作措施与目标分列核对
-/
def check_be2d2b58c510_21 : Rule :=
  ⟨"", ["鼓励"], "有条件的机关、企事业单位将自用机动车停车设施向社会开放，实行机动车错时共享停放"⟩
theorem rule_be2d2b58c510_21 (e : Evidence) (f : String → Fact) :
    ((review check_be2d2b58c510_21 e).1 = .recorded ↔
      check_be2d2b58c510_21.verbs ≠ [] ∧ e.scope check_be2d2b58c510_21.context = .yes ∧
      e.sameSubject check_be2d2b58c510_21.subject = .yes ∧
      ∀ v ∈ check_be2d2b58c510_21.verbs, e.measure v check_be2d2b58c510_21.subject = .yes) ∧
    review check_be2d2b58c510_21 {e with outcome := f} = ((review check_be2d2b58c510_21 e).1, f check_be2d2b58c510_21.subject) :=
  ⟨recorded_iff check_be2d2b58c510_21 e, outcome_independent check_be2d2b58c510_21 e f⟩
example : tests check_be2d2b58c510_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
