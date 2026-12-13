import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第四十一条（节选）　黄冈河流域进行河道采砂作业应当依法办理相关手续，并服从水行政主管部门的管理。
义务限定核对·依据或标准
-/
def check_e2c06bf84c40_41 : Rule :=
  ⟨"黄冈河流域进行河道采砂作业应当", .basis, "依法办理相关手续，并服从水行政主管部门的管理"⟩
theorem rule_e2c06bf84c40_41 (e : Evidence) :
    (review check_e2c06bf84c40_41 e = .matched ↔
      e.scope check_e2c06bf84c40_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_e2c06bf84c40_41.conduct = .yes ∧ e.qualification check_e2c06bf84c40_41.aspect check_e2c06bf84c40_41.conduct = .yes) ∧
    (review check_e2c06bf84c40_41 e = .wrongQualification ↔
      e.scope check_e2c06bf84c40_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_e2c06bf84c40_41.conduct = .yes ∧ e.qualification check_e2c06bf84c40_41.aspect check_e2c06bf84c40_41.conduct = .no) :=
  outcomes check_e2c06bf84c40_41 e
example : tests check_e2c06bf84c40_41 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
