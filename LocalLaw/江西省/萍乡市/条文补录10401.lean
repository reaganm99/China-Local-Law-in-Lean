import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第十三条（节选）　市、县（区）人民政府支持科学技术研究开发机构、高等学校、企业投资建设开放共享的中间试验基地，为科技成果转化提供投产前试验、试生产等服务。
工作措施与目标分列核对
-/
def check_4d6c492a59f3_13 : Rule :=
  ⟨"市、县（区）人民政府", ["支持"], "科学技术研究开发机构、高等学校、企业投资建设开放共享的中间试验基地，为科技成果转化提供投产前试验、试生产等服务"⟩
theorem rule_4d6c492a59f3_13 (e : Evidence) (f : String → Fact) :
    ((review check_4d6c492a59f3_13 e).1 = .recorded ↔
      check_4d6c492a59f3_13.verbs ≠ [] ∧ e.scope check_4d6c492a59f3_13.context = .yes ∧
      e.sameSubject check_4d6c492a59f3_13.subject = .yes ∧
      ∀ v ∈ check_4d6c492a59f3_13.verbs, e.measure v check_4d6c492a59f3_13.subject = .yes) ∧
    review check_4d6c492a59f3_13 {e with outcome := f} = ((review check_4d6c492a59f3_13 e).1, f check_4d6c492a59f3_13.subject) :=
  ⟨recorded_iff check_4d6c492a59f3_13 e, outcome_independent check_4d6c492a59f3_13 e f⟩
example : tests check_4d6c492a59f3_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第六十八条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过召开新闻发布会等形式发布立法信息、介绍立法情况、回应社会关切，推动地方性法规贯彻实施。
工作措施与目标分列核对
-/
def check_918c4982f5e0_68 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过召开新闻发布会等形式发布立法信息、介绍立法情况、回应社会关切，推动地方性法规贯彻实施"⟩
theorem rule_918c4982f5e0_68 (e : Evidence) (f : String → Fact) :
    ((review check_918c4982f5e0_68 e).1 = .recorded ↔
      check_918c4982f5e0_68.verbs ≠ [] ∧ e.scope check_918c4982f5e0_68.context = .yes ∧
      e.sameSubject check_918c4982f5e0_68.subject = .yes ∧
      ∀ v ∈ check_918c4982f5e0_68.verbs, e.measure v check_918c4982f5e0_68.subject = .yes) ∧
    review check_918c4982f5e0_68 {e with outcome := f} = ((review check_918c4982f5e0_68 e).1, f check_918c4982f5e0_68.subject) :=
  ⟨recorded_iff check_918c4982f5e0_68 e, outcome_independent check_918c4982f5e0_68 e f⟩
example : tests check_918c4982f5e0_68 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
