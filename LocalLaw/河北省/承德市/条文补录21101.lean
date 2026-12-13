import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第二十一条（节选）　落实京津冀协同发展战略，依托独特的生态资源、自然景观和康养资源，重点发展在森林、草原、温泉地热、历史文化、山水风光、中医药富集的地区建设康养度假区，做强京津冀康养旅游度假基地。
地方治理明确措施的记录
-/
def check_3a90b009dca9_21 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["落实"], "京津冀协同发展战略"⟩
theorem rule_3a90b009dca9_21 (e : Evidence) (f : String → Fact) :
    ((review check_3a90b009dca9_21 e).1 = .recorded ↔
      check_3a90b009dca9_21.verbs ≠ [] ∧ e.scope check_3a90b009dca9_21.context = .yes ∧
      e.sameSubject check_3a90b009dca9_21.subject = .yes ∧
      ∀ v ∈ check_3a90b009dca9_21.verbs, e.measure v check_3a90b009dca9_21.subject = .yes) ∧
    review check_3a90b009dca9_21 {e with outcome := f} = ((review check_3a90b009dca9_21 e).1, f check_3a90b009dca9_21.subject) :=
  ⟨recorded_iff check_3a90b009dca9_21 e, outcome_independent check_3a90b009dca9_21 e f⟩
example : tests check_3a90b009dca9_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
