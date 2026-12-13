import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第七条（节选）　加强城市节约用水管理，广泛开展节约用水宣传教育，提高全民节约用水意识。
地方行动与政策成效分开记录
-/
def check_b2664fadfd5f_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "城市节约用水管理，广泛开展节约用水宣传教育，提高全民节约用水意识"⟩
theorem rule_b2664fadfd5f_7 (e : Evidence) (f : String → Fact) :
    ((review check_b2664fadfd5f_7 e).1 = .recorded ↔
      check_b2664fadfd5f_7.verbs ≠ [] ∧ e.scope check_b2664fadfd5f_7.context = .yes ∧
      e.sameSubject check_b2664fadfd5f_7.subject = .yes ∧
      ∀ v ∈ check_b2664fadfd5f_7.verbs, e.measure v check_b2664fadfd5f_7.subject = .yes) ∧
    review check_b2664fadfd5f_7 {e with outcome := f} = ((review check_b2664fadfd5f_7 e).1, f check_b2664fadfd5f_7.subject) :=
  ⟨recorded_iff check_b2664fadfd5f_7 e, outcome_independent check_b2664fadfd5f_7 e f⟩
example : tests check_b2664fadfd5f_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第十条（节选）　支持城镇容貌和环境卫生领域的科学技术研究，鼓励应用绿色环保、节能低碳、高效集约的新技术、新工艺、新装备、新材料、新能源，提高城镇容貌和环境卫生管理效能和水平。
地方行动与政策成效分开记录
-/
def check_3d281de1720f_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "城镇容貌和环境卫生领域的科学技术研究，鼓励应用绿色环保、节能低碳、高效集约的新技术、新工艺、新装备、新材料、新能源，提高城镇容貌和环境卫生管理效能和水平"⟩
theorem rule_3d281de1720f_10 (e : Evidence) (f : String → Fact) :
    ((review check_3d281de1720f_10 e).1 = .recorded ↔
      check_3d281de1720f_10.verbs ≠ [] ∧ e.scope check_3d281de1720f_10.context = .yes ∧
      e.sameSubject check_3d281de1720f_10.subject = .yes ∧
      ∀ v ∈ check_3d281de1720f_10.verbs, e.measure v check_3d281de1720f_10.subject = .yes) ∧
    review check_3d281de1720f_10 {e with outcome := f} = ((review check_3d281de1720f_10 e).1, f check_3d281de1720f_10.subject) :=
  ⟨recorded_iff check_3d281de1720f_10 e, outcome_independent check_3d281de1720f_10 e f⟩
example : tests check_3d281de1720f_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第十八条（节选）　实行生活垃圾分类投放管理责任人（以下简称管理责任人）制度。
地方行动与政策成效分开记录
-/
def check_6c99f1471f73_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "生活垃圾分类投放管理责任人（以下简称管理责任人）制度"⟩
theorem rule_6c99f1471f73_18 (e : Evidence) (f : String → Fact) :
    ((review check_6c99f1471f73_18 e).1 = .recorded ↔
      check_6c99f1471f73_18.verbs ≠ [] ∧ e.scope check_6c99f1471f73_18.context = .yes ∧
      e.sameSubject check_6c99f1471f73_18.subject = .yes ∧
      ∀ v ∈ check_6c99f1471f73_18.verbs, e.measure v check_6c99f1471f73_18.subject = .yes) ∧
    review check_6c99f1471f73_18 {e with outcome := f} = ((review check_6c99f1471f73_18 e).1, f check_6c99f1471f73_18.subject) :=
  ⟨recorded_iff check_6c99f1471f73_18 e, outcome_independent check_6c99f1471f73_18 e f⟩
example : tests check_6c99f1471f73_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
