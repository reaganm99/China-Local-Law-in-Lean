import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第二十五条（节选）　建立新时代文明实践活动体系，宣传科学理论和政策，践行社会主义核心价值观，丰富文化生活，推动移风易俗，倡导文明健康生活方式，引导群众提高思想觉悟、道德水准和文明素养。
地方行动与政策成效分开记录
-/
def check_32969c8180e7_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "新时代文明实践活动体系，宣传科学理论和政策，践行社会主义核心价值观，丰富文化生活，推动移风易俗，倡导文明健康生活方式，引导群众提高思想觉悟、道德水准和文明素养"⟩
theorem rule_32969c8180e7_25 (e : Evidence) (f : String → Fact) :
    ((review check_32969c8180e7_25 e).1 = .recorded ↔
      check_32969c8180e7_25.verbs ≠ [] ∧ e.scope check_32969c8180e7_25.context = .yes ∧
      e.sameSubject check_32969c8180e7_25.subject = .yes ∧
      ∀ v ∈ check_32969c8180e7_25.verbs, e.measure v check_32969c8180e7_25.subject = .yes) ∧
    review check_32969c8180e7_25 {e with outcome := f} = ((review check_32969c8180e7_25 e).1, f check_32969c8180e7_25.subject) :=
  ⟨recorded_iff check_32969c8180e7_25 e, outcome_independent check_32969c8180e7_25 e f⟩
example : tests check_32969c8180e7_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第二十一条（节选）　鼓励和支持畜禽养殖者通过沼气生产、沼气发电和提纯生物天然气等方式对畜禽养殖废弃物进行资源化利用。
同一事项的两项地方行动记录
-/
def check_6d3924ce6023_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "畜禽养殖者通过沼气生产、沼气发电和提纯生物天然气等方式对畜禽养殖废弃物进行资源化利用"⟩
theorem rule_6d3924ce6023_21 (e : Evidence) (f : String → Fact) :
    ((review check_6d3924ce6023_21 e).1 = .recorded ↔
      check_6d3924ce6023_21.verbs ≠ [] ∧ e.scope check_6d3924ce6023_21.context = .yes ∧
      e.sameSubject check_6d3924ce6023_21.subject = .yes ∧
      ∀ v ∈ check_6d3924ce6023_21.verbs, e.measure v check_6d3924ce6023_21.subject = .yes) ∧
    review check_6d3924ce6023_21 {e with outcome := f} = ((review check_6d3924ce6023_21 e).1, f check_6d3924ce6023_21.subject) :=
  ⟨recorded_iff check_6d3924ce6023_21 e, outcome_independent check_6d3924ce6023_21 e f⟩
example : tests check_6d3924ce6023_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
