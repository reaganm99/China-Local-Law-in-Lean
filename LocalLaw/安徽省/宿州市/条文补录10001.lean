import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第二十九条（节选）　淮海战役红色资源展览展示应当坚持政治性、思想性、艺术性相统一。
义务限定核对·原则要求
-/
def check_194f2de6a466_29 : Rule :=
  ⟨"淮海战役红色资源展览展示应当", .principle, "坚持政治性、思想性、艺术性相统一"⟩
theorem rule_194f2de6a466_29 (e : Evidence) :
    (review check_194f2de6a466_29 e = .matched ↔
      e.scope check_194f2de6a466_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_194f2de6a466_29.conduct = .yes ∧ e.qualification check_194f2de6a466_29.aspect check_194f2de6a466_29.conduct = .yes) ∧
    (review check_194f2de6a466_29 e = .wrongQualification ↔
      e.scope check_194f2de6a466_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_194f2de6a466_29.conduct = .yes ∧ e.qualification check_194f2de6a466_29.aspect check_194f2de6a466_29.conduct = .no) :=
  outcomes check_194f2de6a466_29 e
example : tests check_194f2de6a466_29 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
