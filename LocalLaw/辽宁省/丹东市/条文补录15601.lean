import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第三条（节选）　市人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_62d3c5eccecc_3 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_62d3c5eccecc_3 (e : Evidence) (f : String → Fact) :
    ((review check_62d3c5eccecc_3 e).1 = .recorded ↔
      check_62d3c5eccecc_3.verbs ≠ [] ∧ e.scope check_62d3c5eccecc_3.context = .yes ∧
      e.sameSubject check_62d3c5eccecc_3.subject = .yes ∧
      ∀ v ∈ check_62d3c5eccecc_3.verbs, e.measure v check_62d3c5eccecc_3.subject = .yes) ∧
    review check_62d3c5eccecc_3 {e with outcome := f} = ((review check_62d3c5eccecc_3 e).1, f check_62d3c5eccecc_3.subject) :=
  ⟨recorded_iff check_62d3c5eccecc_3 e, outcome_independent check_62d3c5eccecc_3 e f⟩
example : tests check_62d3c5eccecc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第四十八条（节选）　加大支持和引导力度，发挥社会资本在养老服务发展中的作用。
地方行动与政策成效分开记录
-/
def check_76b65bc62918_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "支持和引导力度，发挥社会资本在养老服务发展中的作用"⟩
theorem rule_76b65bc62918_48 (e : Evidence) (f : String → Fact) :
    ((review check_76b65bc62918_48 e).1 = .recorded ↔
      check_76b65bc62918_48.verbs ≠ [] ∧ e.scope check_76b65bc62918_48.context = .yes ∧
      e.sameSubject check_76b65bc62918_48.subject = .yes ∧
      ∀ v ∈ check_76b65bc62918_48.verbs, e.measure v check_76b65bc62918_48.subject = .yes) ∧
    review check_76b65bc62918_48 {e with outcome := f} = ((review check_76b65bc62918_48 e).1, f check_76b65bc62918_48.subject) :=
  ⟨recorded_iff check_76b65bc62918_48 e, outcome_independent check_76b65bc62918_48 e f⟩
example : tests check_76b65bc62918_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第十五条（节选）　鼓励农药、化肥、农用地膜等农业投入品生产、经营主体，通过以旧换新等方式负责回收农药包装物、农用地膜等废弃物。
地方行动与政策成效分开记录
-/
def check_78f27b9850b9_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "农药、化肥、农用地膜等农业投入品生产、经营主体，通过以旧换新等方式负责回收农药包装物、农用地膜等废弃物"⟩
theorem rule_78f27b9850b9_15 (e : Evidence) (f : String → Fact) :
    ((review check_78f27b9850b9_15 e).1 = .recorded ↔
      check_78f27b9850b9_15.verbs ≠ [] ∧ e.scope check_78f27b9850b9_15.context = .yes ∧
      e.sameSubject check_78f27b9850b9_15.subject = .yes ∧
      ∀ v ∈ check_78f27b9850b9_15.verbs, e.measure v check_78f27b9850b9_15.subject = .yes) ∧
    review check_78f27b9850b9_15 {e with outcome := f} = ((review check_78f27b9850b9_15 e).1, f check_78f27b9850b9_15.subject) :=
  ⟨recorded_iff check_78f27b9850b9_15 e, outcome_independent check_78f27b9850b9_15 e f⟩
example : tests check_78f27b9850b9_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第二十六条（节选）　建立不文明行为重点治理清单制度。
地方行动与政策成效分开记录
-/
def check_2de90f02b8fc_26 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "不文明行为重点治理清单制度"⟩
theorem rule_2de90f02b8fc_26 (e : Evidence) (f : String → Fact) :
    ((review check_2de90f02b8fc_26 e).1 = .recorded ↔
      check_2de90f02b8fc_26.verbs ≠ [] ∧ e.scope check_2de90f02b8fc_26.context = .yes ∧
      e.sameSubject check_2de90f02b8fc_26.subject = .yes ∧
      ∀ v ∈ check_2de90f02b8fc_26.verbs, e.measure v check_2de90f02b8fc_26.subject = .yes) ∧
    review check_2de90f02b8fc_26 {e with outcome := f} = ((review check_2de90f02b8fc_26 e).1, f check_2de90f02b8fc_26.subject) :=
  ⟨recorded_iff check_2de90f02b8fc_26 e, outcome_independent check_2de90f02b8fc_26 e f⟩
example : tests check_2de90f02b8fc_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第四条（节选）　实行党委领导、政府负责、部门协同、社会参与的工作机制，维护红色资源特有的历史环境风貌，最大限度保持其历史真实性、风貌完整性和文化延续性。
地方行动与政策成效分开记录
-/
def check_c4f8dae6f95c_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "党委领导、政府负责、部门协同、社会参与的工作机制，维护红色资源特有的历史环境风貌，最大限度保持其历史真实性、风貌完整性和文化延续性"⟩
theorem rule_c4f8dae6f95c_4 (e : Evidence) (f : String → Fact) :
    ((review check_c4f8dae6f95c_4 e).1 = .recorded ↔
      check_c4f8dae6f95c_4.verbs ≠ [] ∧ e.scope check_c4f8dae6f95c_4.context = .yes ∧
      e.sameSubject check_c4f8dae6f95c_4.subject = .yes ∧
      ∀ v ∈ check_c4f8dae6f95c_4.verbs, e.measure v check_c4f8dae6f95c_4.subject = .yes) ∧
    review check_c4f8dae6f95c_4 {e with outcome := f} = ((review check_c4f8dae6f95c_4 e).1, f check_c4f8dae6f95c_4.subject) :=
  ⟨recorded_iff check_c4f8dae6f95c_4 e, outcome_independent check_c4f8dae6f95c_4 e f⟩
example : tests check_c4f8dae6f95c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
