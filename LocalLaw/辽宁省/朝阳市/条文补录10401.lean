import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第二十一条（节选）　本市实行生活垃圾分类管理责任人制度。
工作措施与目标分列核对
-/
def check_56f412c2b1ac_21 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类管理责任人制度"⟩
theorem rule_56f412c2b1ac_21 (e : Evidence) (f : String → Fact) :
    ((review check_56f412c2b1ac_21 e).1 = .recorded ↔
      check_56f412c2b1ac_21.verbs ≠ [] ∧ e.scope check_56f412c2b1ac_21.context = .yes ∧
      e.sameSubject check_56f412c2b1ac_21.subject = .yes ∧
      ∀ v ∈ check_56f412c2b1ac_21.verbs, e.measure v check_56f412c2b1ac_21.subject = .yes) ∧
    review check_56f412c2b1ac_21 {e with outcome := f} = ((review check_56f412c2b1ac_21 e).1, f check_56f412c2b1ac_21.subject) :=
  ⟨recorded_iff check_56f412c2b1ac_21 e, outcome_independent check_56f412c2b1ac_21 e f⟩
example : tests check_56f412c2b1ac_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第十二条（节选）　鼓励社会组织建立会员信用记录，开展信用承诺、信用培训、诚信宣传、诚信倡议等，将诚信作为行规行约重要内容，引导本行业增强诚信意识。
工作措施与目标分列核对
-/
def check_a432044acb04_12 : Rule :=
  ⟨"", ["鼓励"], "社会组织建立会员信用记录，开展信用承诺、信用培训、诚信宣传、诚信倡议等，将诚信作为行规行约重要内容，引导本行业增强诚信意识"⟩
theorem rule_a432044acb04_12 (e : Evidence) (f : String → Fact) :
    ((review check_a432044acb04_12 e).1 = .recorded ↔
      check_a432044acb04_12.verbs ≠ [] ∧ e.scope check_a432044acb04_12.context = .yes ∧
      e.sameSubject check_a432044acb04_12.subject = .yes ∧
      ∀ v ∈ check_a432044acb04_12.verbs, e.measure v check_a432044acb04_12.subject = .yes) ∧
    review check_a432044acb04_12 {e with outcome := f} = ((review check_a432044acb04_12 e).1, f check_a432044acb04_12.subject) :=
  ⟨recorded_iff check_a432044acb04_12 e, outcome_independent check_a432044acb04_12 e f⟩
example : tests check_a432044acb04_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
