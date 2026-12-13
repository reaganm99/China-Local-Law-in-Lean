import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第二十七条（节选）　积极营造真心爱才、悉心育才、倾心引才、精心用才的社会环境，大力弘扬科学家精神，采取各种措施改善科学技术人员的福利待遇、工作环境和条件。
地方治理明确措施的记录
-/
def check_9a320f1e1525_27 : Rule :=
  ⟨"积极营造真心爱才、悉心育才、倾心引才、精心用才的社会环境，大力", ["弘扬"], "科学家精神"⟩
theorem rule_9a320f1e1525_27 (e : Evidence) (f : String → Fact) :
    ((review check_9a320f1e1525_27 e).1 = .recorded ↔
      check_9a320f1e1525_27.verbs ≠ [] ∧ e.scope check_9a320f1e1525_27.context = .yes ∧
      e.sameSubject check_9a320f1e1525_27.subject = .yes ∧
      ∀ v ∈ check_9a320f1e1525_27.verbs, e.measure v check_9a320f1e1525_27.subject = .yes) ∧
    review check_9a320f1e1525_27 {e with outcome := f} = ((review check_9a320f1e1525_27 e).1, f check_9a320f1e1525_27.subject) :=
  ⟨recorded_iff check_9a320f1e1525_27 e, outcome_independent check_9a320f1e1525_27 e f⟩
example : tests check_9a320f1e1525_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第二条（节选）　高新区是经国务院批准设立的国家级开发区，是以实施创新驱动发展战略，促进产业转型升级和发展方式转变，培育和发展高新技术产业为目的的示范引领区域。
地方治理明确措施的记录
-/
def check_6603e1f86389_2 : Rule :=
  ⟨"高新区是经国务院批准设立的国家级开发区，是以实施创新驱动发展战略，", ["促进"], "产业转型升级和发展方式转变"⟩
theorem rule_6603e1f86389_2 (e : Evidence) (f : String → Fact) :
    ((review check_6603e1f86389_2 e).1 = .recorded ↔
      check_6603e1f86389_2.verbs ≠ [] ∧ e.scope check_6603e1f86389_2.context = .yes ∧
      e.sameSubject check_6603e1f86389_2.subject = .yes ∧
      ∀ v ∈ check_6603e1f86389_2.verbs, e.measure v check_6603e1f86389_2.subject = .yes) ∧
    review check_6603e1f86389_2 {e with outcome := f} = ((review check_6603e1f86389_2 e).1, f check_6603e1f86389_2.subject) :=
  ⟨recorded_iff check_6603e1f86389_2 e, outcome_independent check_6603e1f86389_2 e f⟩
example : tests check_6603e1f86389_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
