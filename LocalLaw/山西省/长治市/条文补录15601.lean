import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第四十六条（节选）　本市设立文明实践周，开展文明实践活动，提升全社会文明行为意识。
地方行动与政策成效分开记录
-/
def check_44829883b391_46 : Rule :=
  ⟨"本市", ["设立"], "文明实践周，开展文明实践活动，提升全社会文明行为意识"⟩
theorem rule_44829883b391_46 (e : Evidence) (f : String → Fact) :
    ((review check_44829883b391_46 e).1 = .recorded ↔
      check_44829883b391_46.verbs ≠ [] ∧ e.scope check_44829883b391_46.context = .yes ∧
      e.sameSubject check_44829883b391_46.subject = .yes ∧
      ∀ v ∈ check_44829883b391_46.verbs, e.measure v check_44829883b391_46.subject = .yes) ∧
    review check_44829883b391_46 {e with outcome := f} = ((review check_44829883b391_46 e).1, f check_44829883b391_46.subject) :=
  ⟨recorded_iff check_44829883b391_46 e, outcome_independent check_44829883b391_46 e f⟩
example : tests check_44829883b391_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第六条（节选）　建立健全电梯智慧监管信息化平台，推动电梯安全管理数字化发展。
地方行动与政策成效分开记录
-/
def check_c8d1b7493e21_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "电梯智慧监管信息化平台，推动电梯安全管理数字化发展"⟩
theorem rule_c8d1b7493e21_6 (e : Evidence) (f : String → Fact) :
    ((review check_c8d1b7493e21_6 e).1 = .recorded ↔
      check_c8d1b7493e21_6.verbs ≠ [] ∧ e.scope check_c8d1b7493e21_6.context = .yes ∧
      e.sameSubject check_c8d1b7493e21_6.subject = .yes ∧
      ∀ v ∈ check_c8d1b7493e21_6.verbs, e.measure v check_c8d1b7493e21_6.subject = .yes) ∧
    review check_c8d1b7493e21_6 {e with outcome := f} = ((review check_c8d1b7493e21_6 e).1, f check_c8d1b7493e21_6.subject) :=
  ⟨recorded_iff check_c8d1b7493e21_6 e, outcome_independent check_c8d1b7493e21_6 e f⟩
example : tests check_c8d1b7493e21_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
