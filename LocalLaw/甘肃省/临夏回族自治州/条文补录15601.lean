import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第二十条（节选）　实行基本热价和计量热价相结合的热价，推行供热计量收费。
地方行动与政策成效分开记录
-/
def check_81004d15fdac_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "基本热价和计量热价相结合的热价，推行供热计量收费"⟩
theorem rule_81004d15fdac_20 (e : Evidence) (f : String → Fact) :
    ((review check_81004d15fdac_20 e).1 = .recorded ↔
      check_81004d15fdac_20.verbs ≠ [] ∧ e.scope check_81004d15fdac_20.context = .yes ∧
      e.sameSubject check_81004d15fdac_20.subject = .yes ∧
      ∀ v ∈ check_81004d15fdac_20.verbs, e.measure v check_81004d15fdac_20.subject = .yes) ∧
    review check_81004d15fdac_20 {e with outcome := f} = ((review check_81004d15fdac_20 e).1, f check_81004d15fdac_20.subject) :=
  ⟨recorded_iff check_81004d15fdac_20 e, outcome_independent check_81004d15fdac_20 e f⟩
example : tests check_81004d15fdac_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第十二条（节选）　鼓励相关行业协会、动物保护组织等社会团体参与养犬管理及监督活动。
地方行动与政策成效分开记录
-/
def check_3ff74e0b5e16_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "相关行业协会、动物保护组织等社会团体参与养犬管理及监督活动"⟩
theorem rule_3ff74e0b5e16_12 (e : Evidence) (f : String → Fact) :
    ((review check_3ff74e0b5e16_12 e).1 = .recorded ↔
      check_3ff74e0b5e16_12.verbs ≠ [] ∧ e.scope check_3ff74e0b5e16_12.context = .yes ∧
      e.sameSubject check_3ff74e0b5e16_12.subject = .yes ∧
      ∀ v ∈ check_3ff74e0b5e16_12.verbs, e.measure v check_3ff74e0b5e16_12.subject = .yes) ∧
    review check_3ff74e0b5e16_12 {e with outcome := f} = ((review check_3ff74e0b5e16_12 e).1, f check_3ff74e0b5e16_12.subject) :=
  ⟨recorded_iff check_3ff74e0b5e16_12 e, outcome_independent check_3ff74e0b5e16_12 e f⟩
example : tests check_3ff74e0b5e16_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
