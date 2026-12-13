import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第七条（节选）　发挥全国著名侨乡和台胞主要祖籍地优势，鼓励、支持华人华侨、台港澳同胞参与传承弘扬、创新发展“晋江经验”的相关活动，弘扬爱国爱乡、回馈桑梓的优良传统。
地方治理明确措施的记录
-/
def check_57af5347c9e1_7 : Rule :=
  ⟨"发挥全国著名侨乡和台胞主要祖籍地优势，鼓励、支持华人华侨、台港澳同胞参与传承弘扬、创新发展“晋江经验”的相关活动，", ["弘扬"], "爱国爱乡、回馈桑梓的优良传统"⟩
theorem rule_57af5347c9e1_7 (e : Evidence) (f : String → Fact) :
    ((review check_57af5347c9e1_7 e).1 = .recorded ↔
      check_57af5347c9e1_7.verbs ≠ [] ∧ e.scope check_57af5347c9e1_7.context = .yes ∧
      e.sameSubject check_57af5347c9e1_7.subject = .yes ∧
      ∀ v ∈ check_57af5347c9e1_7.verbs, e.measure v check_57af5347c9e1_7.subject = .yes) ∧
    review check_57af5347c9e1_7 {e with outcome := f} = ((review check_57af5347c9e1_7 e).1, f check_57af5347c9e1_7.subject) :=
  ⟨recorded_iff check_57af5347c9e1_7 e, outcome_independent check_57af5347c9e1_7 e f⟩
example : tests check_57af5347c9e1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
