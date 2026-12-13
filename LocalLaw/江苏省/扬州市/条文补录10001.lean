import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第三条（节选）　产教融合应当坚持政府引导、行业指导、校企为主、社会参与的原则，坚持以教促产、以产助教，形成产业和教育有效对接、良性互动的发展格局。
义务限定核对·原则要求
-/
def check_ff80da77009e_3 : Rule :=
  ⟨"产教融合应当", .principle, "坚持政府引导、行业指导、校企为主、社会参与的原则，坚持以教促产、以产助教，形成产业和教育有效对接、良性互动的发展格局"⟩
theorem rule_ff80da77009e_3 (e : Evidence) :
    (review check_ff80da77009e_3 e = .matched ↔
      e.scope check_ff80da77009e_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff80da77009e_3.conduct = .yes ∧ e.qualification check_ff80da77009e_3.aspect check_ff80da77009e_3.conduct = .yes) ∧
    (review check_ff80da77009e_3 e = .wrongQualification ↔
      e.scope check_ff80da77009e_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff80da77009e_3.conduct = .yes ∧ e.qualification check_ff80da77009e_3.aspect check_ff80da77009e_3.conduct = .no) :=
  outcomes check_ff80da77009e_3 e
example : tests check_ff80da77009e_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
