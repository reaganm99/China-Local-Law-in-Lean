import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第三条（节选）　城市市容和环境卫生管理工作坚持统一领导、属地管理、公众参与、社会监督的原则。
制度和政策行动的记录与成效分核
-/
def check_7241e41a0088_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作", ["坚持"], "统一领导、属地管理、公众参与、社会监督的原则"⟩
theorem rule_7241e41a0088_3 (e : Evidence) (f : String → Fact) :
    ((review check_7241e41a0088_3 e).1 = .recorded ↔
      check_7241e41a0088_3.verbs ≠ [] ∧ e.scope check_7241e41a0088_3.context = .yes ∧
      e.sameSubject check_7241e41a0088_3.subject = .yes ∧
      ∀ v ∈ check_7241e41a0088_3.verbs, e.measure v check_7241e41a0088_3.subject = .yes) ∧
    review check_7241e41a0088_3 {e with outcome := f} = ((review check_7241e41a0088_3 e).1, f check_7241e41a0088_3.subject) :=
  ⟨recorded_iff check_7241e41a0088_3 e, outcome_independent check_7241e41a0088_3 e f⟩
example : tests check_7241e41a0088_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第三十一条（节选）　道路临时停车泊位实行总量控制，并随公共、专用停车场的增设逐步减少。
制度和政策行动的记录与成效分核
-/
def check_7ffe1730425c_31 : Rule :=
  ⟨"道路临时停车泊位", ["实行"], "总量控制，并随公共、专用停车场的增设逐步减少"⟩
theorem rule_7ffe1730425c_31 (e : Evidence) (f : String → Fact) :
    ((review check_7ffe1730425c_31 e).1 = .recorded ↔
      check_7ffe1730425c_31.verbs ≠ [] ∧ e.scope check_7ffe1730425c_31.context = .yes ∧
      e.sameSubject check_7ffe1730425c_31.subject = .yes ∧
      ∀ v ∈ check_7ffe1730425c_31.verbs, e.measure v check_7ffe1730425c_31.subject = .yes) ∧
    review check_7ffe1730425c_31 {e with outcome := f} = ((review check_7ffe1730425c_31 e).1, f check_7ffe1730425c_31.subject) :=
  ⟨recorded_iff check_7ffe1730425c_31 e, outcome_independent check_7ffe1730425c_31 e f⟩
example : tests check_7ffe1730425c_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第三条（节选）　物业管理坚持党建引领、政府主导、业主自治、多方参与、协商共建的原则。
制度和政策行动的记录与成效分核
-/
def check_499e39475d2a_3 : Rule :=
  ⟨"物业管理", ["坚持"], "党建引领、政府主导、业主自治、多方参与、协商共建的原则"⟩
theorem rule_499e39475d2a_3 (e : Evidence) (f : String → Fact) :
    ((review check_499e39475d2a_3 e).1 = .recorded ↔
      check_499e39475d2a_3.verbs ≠ [] ∧ e.scope check_499e39475d2a_3.context = .yes ∧
      e.sameSubject check_499e39475d2a_3.subject = .yes ∧
      ∀ v ∈ check_499e39475d2a_3.verbs, e.measure v check_499e39475d2a_3.subject = .yes) ∧
    review check_499e39475d2a_3 {e with outcome := f} = ((review check_499e39475d2a_3 e).1, f check_499e39475d2a_3.subject) :=
  ⟨recorded_iff check_499e39475d2a_3 e, outcome_independent check_499e39475d2a_3 e f⟩
example : tests check_499e39475d2a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第三条（节选）　生活垃圾分类管理坚持统筹规划、分类施策、宣传引领、依法管理、社会参与的原则。
制度和政策行动的记录与成效分核
-/
def check_1f51a4a674b7_3 : Rule :=
  ⟨"生活垃圾分类管理", ["坚持"], "统筹规划、分类施策、宣传引领、依法管理、社会参与的原则"⟩
theorem rule_1f51a4a674b7_3 (e : Evidence) (f : String → Fact) :
    ((review check_1f51a4a674b7_3 e).1 = .recorded ↔
      check_1f51a4a674b7_3.verbs ≠ [] ∧ e.scope check_1f51a4a674b7_3.context = .yes ∧
      e.sameSubject check_1f51a4a674b7_3.subject = .yes ∧
      ∀ v ∈ check_1f51a4a674b7_3.verbs, e.measure v check_1f51a4a674b7_3.subject = .yes) ∧
    review check_1f51a4a674b7_3 {e with outcome := f} = ((review check_1f51a4a674b7_3 e).1, f check_1f51a4a674b7_3.subject) :=
  ⟨recorded_iff check_1f51a4a674b7_3 e, outcome_independent check_1f51a4a674b7_3 e f⟩
example : tests check_1f51a4a674b7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
