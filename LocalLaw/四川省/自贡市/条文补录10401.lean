import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第二十三条（节选）　鼓励合理利用恐龙地质遗迹相关元素，开展文艺创作、影视制作、动漫游戏、文化创意产品开发等活动，支持仿真恐龙研发、制作和出口，加强对衍生创作成果的知识产权保护，促进恐龙特色文化贸易和特色文化创意产业发展。
工作措施与目标分列核对
-/
def check_270f8c71081a_23 : Rule :=
  ⟨"", ["鼓励"], "合理利用恐龙地质遗迹相关元素，开展文艺创作、影视制作、动漫游戏、文化创意产品开发等活动，支持仿真恐龙研发、制作和出口，加强对衍生创作成果的知识产权保护，促进恐龙特色文化贸易和特色文化创意产业发展"⟩
theorem rule_270f8c71081a_23 (e : Evidence) (f : String → Fact) :
    ((review check_270f8c71081a_23 e).1 = .recorded ↔
      check_270f8c71081a_23.verbs ≠ [] ∧ e.scope check_270f8c71081a_23.context = .yes ∧
      e.sameSubject check_270f8c71081a_23.subject = .yes ∧
      ∀ v ∈ check_270f8c71081a_23.verbs, e.measure v check_270f8c71081a_23.subject = .yes) ∧
    review check_270f8c71081a_23 {e with outcome := f} = ((review check_270f8c71081a_23 e).1, f check_270f8c71081a_23.subject) :=
  ⟨recorded_iff check_270f8c71081a_23 e, outcome_independent check_270f8c71081a_23 e f⟩
example : tests check_270f8c71081a_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
