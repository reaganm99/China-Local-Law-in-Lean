import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第十七条（节选）　民宿经营者应当按照规定开具发票，如实申报纳税，依法办理各类涉税事项。
义务限定核对·依据或标准
-/
def check_49f3d306932f_17 : Rule :=
  ⟨"民宿经营者应当", .basis, "按照规定开具发票，如实申报纳税，依法办理各类涉税事项"⟩
theorem rule_49f3d306932f_17 (e : Evidence) :
    (review check_49f3d306932f_17 e = .matched ↔
      e.scope check_49f3d306932f_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_49f3d306932f_17.conduct = .yes ∧ e.qualification check_49f3d306932f_17.aspect check_49f3d306932f_17.conduct = .yes) ∧
    (review check_49f3d306932f_17 e = .wrongQualification ↔
      e.scope check_49f3d306932f_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_49f3d306932f_17.conduct = .yes ∧ e.qualification check_49f3d306932f_17.aspect check_49f3d306932f_17.conduct = .no) :=
  outcomes check_49f3d306932f_17 e
example : tests check_49f3d306932f_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
