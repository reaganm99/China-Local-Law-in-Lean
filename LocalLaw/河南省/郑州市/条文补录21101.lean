import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第三条（节选）　网格化服务管理坚持中国共产党的领导，坚持以人民为中心，完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，推行“党建+网格+大数据”治理模式，构建共建共治共享的社会治理格局。
方针原则的适用记录
-/
def check_a143e5bd4fff_3 : Rule :=
  ⟨"网格化服务管理坚持中国共产党的领导，", ["坚持"], "以人民为中心"⟩
theorem rule_a143e5bd4fff_3 (e : Evidence) (f : String → Fact) :
    ((review check_a143e5bd4fff_3 e).1 = .recorded ↔
      check_a143e5bd4fff_3.verbs ≠ [] ∧ e.scope check_a143e5bd4fff_3.context = .yes ∧
      e.sameSubject check_a143e5bd4fff_3.subject = .yes ∧
      ∀ v ∈ check_a143e5bd4fff_3.verbs, e.measure v check_a143e5bd4fff_3.subject = .yes) ∧
    review check_a143e5bd4fff_3 {e with outcome := f} = ((review check_a143e5bd4fff_3 e).1, f check_a143e5bd4fff_3.subject) :=
  ⟨recorded_iff check_a143e5bd4fff_3 e, outcome_independent check_a143e5bd4fff_3 e f⟩
example : tests check_a143e5bd4fff_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第十九条（节选）　本市在社区（村）网格全面建立“小院议事厅”等议事协商机制，发挥基层党组织领导作用，定期组织协商解决涉及群众切身利益的实际困难，开展矛盾纠纷预防化解工作，有效防范基层各类风险隐患。
地方治理明确措施的记录
-/
def check_a143e5bd4fff_19 : Rule :=
  ⟨"本市在社区（村）网格全面", ["建立"], "“小院议事厅”等议事协商机制"⟩
theorem rule_a143e5bd4fff_19 (e : Evidence) (f : String → Fact) :
    ((review check_a143e5bd4fff_19 e).1 = .recorded ↔
      check_a143e5bd4fff_19.verbs ≠ [] ∧ e.scope check_a143e5bd4fff_19.context = .yes ∧
      e.sameSubject check_a143e5bd4fff_19.subject = .yes ∧
      ∀ v ∈ check_a143e5bd4fff_19.verbs, e.measure v check_a143e5bd4fff_19.subject = .yes) ∧
    review check_a143e5bd4fff_19 {e with outcome := f} = ((review check_a143e5bd4fff_19 e).1, f check_a143e5bd4fff_19.subject) :=
  ⟨recorded_iff check_a143e5bd4fff_19 e, outcome_independent check_a143e5bd4fff_19 e f⟩
example : tests check_a143e5bd4fff_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
