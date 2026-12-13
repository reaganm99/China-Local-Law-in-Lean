import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第九条（节选）　新建居民住宅区应当按照每千规划人口不低于四十五个学位的标准规划配建独立幼儿园。
义务限定核对·依据或标准
-/
def check_aa29410bbfca_9 : Rule :=
  ⟨"新建居民住宅区应当", .basis, "按照每千规划人口不低于四十五个学位的标准规划配建独立幼儿园"⟩
theorem rule_aa29410bbfca_9 (e : Evidence) :
    (review check_aa29410bbfca_9 e = .matched ↔
      e.scope check_aa29410bbfca_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_aa29410bbfca_9.conduct = .yes ∧ e.qualification check_aa29410bbfca_9.aspect check_aa29410bbfca_9.conduct = .yes) ∧
    (review check_aa29410bbfca_9 e = .wrongQualification ↔
      e.scope check_aa29410bbfca_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_aa29410bbfca_9.conduct = .yes ∧ e.qualification check_aa29410bbfca_9.aspect check_aa29410bbfca_9.conduct = .no) :=
  outcomes check_aa29410bbfca_9 e
example : tests check_aa29410bbfca_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
