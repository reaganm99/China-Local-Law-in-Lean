import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第十三条（节选）　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起三个月内，将燃气设施建设工程档案移交当地城建档案管理机构。
义务限定核对·依据或标准
-/
def check_c0fb7ef6d5ce_13 : Rule :=
  ⟨"燃气设施建设工程竣工后，建设单位应当", .basis, "依法组织竣工验收，并自竣工验收合格之日起三个月内，将燃气设施建设工程档案移交当地城建档案管理机构"⟩
theorem rule_c0fb7ef6d5ce_13 (e : Evidence) :
    (review check_c0fb7ef6d5ce_13 e = .matched ↔
      e.scope check_c0fb7ef6d5ce_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0fb7ef6d5ce_13.conduct = .yes ∧ e.qualification check_c0fb7ef6d5ce_13.aspect check_c0fb7ef6d5ce_13.conduct = .yes) ∧
    (review check_c0fb7ef6d5ce_13 e = .wrongQualification ↔
      e.scope check_c0fb7ef6d5ce_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0fb7ef6d5ce_13.conduct = .yes ∧ e.qualification check_c0fb7ef6d5ce_13.aspect check_c0fb7ef6d5ce_13.conduct = .no) :=
  outcomes check_c0fb7ef6d5ce_13 e
example : tests check_c0fb7ef6d5ce_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
