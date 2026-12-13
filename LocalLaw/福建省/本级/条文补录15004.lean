import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第十五条（节选）　有关单位和公民应当配合征兵政治审查工作，如实提供有关情况。
义务限定核对·共同参与
-/
def check_39a786f2b6fd_15 : Rule :=
  ⟨"有关单位和公民应当", .joint, "配合征兵政治审查工作，如实提供有关情况"⟩
theorem rule_39a786f2b6fd_15 (e : Evidence) :
    (review check_39a786f2b6fd_15 e = .matched ↔
      e.scope check_39a786f2b6fd_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_39a786f2b6fd_15.conduct = .yes ∧ e.qualification check_39a786f2b6fd_15.aspect check_39a786f2b6fd_15.conduct = .yes) ∧
    (review check_39a786f2b6fd_15 e = .wrongQualification ↔
      e.scope check_39a786f2b6fd_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_39a786f2b6fd_15.conduct = .yes ∧ e.qualification check_39a786f2b6fd_15.aspect check_39a786f2b6fd_15.conduct = .no) :=
  outcomes check_39a786f2b6fd_15 e
example : tests check_39a786f2b6fd_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

end LocalLaw.Supplement
