import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第十七条（节选）　电梯的维护保养应当由电梯制造单位或者依法取得许可的电梯安装、改造、修理单位进行。
义务限定核对·实施方
-/
def check_6ff06faa899d_17 : Rule :=
  ⟨"电梯的维护保养应当", .executor, "由电梯制造单位或者依法取得许可的电梯安装、改造、修理单位进行"⟩
theorem rule_6ff06faa899d_17 (e : Evidence) :
    (review check_6ff06faa899d_17 e = .matched ↔
      e.scope check_6ff06faa899d_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_6ff06faa899d_17.conduct = .yes ∧ e.qualification check_6ff06faa899d_17.aspect check_6ff06faa899d_17.conduct = .yes) ∧
    (review check_6ff06faa899d_17 e = .wrongQualification ↔
      e.scope check_6ff06faa899d_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_6ff06faa899d_17.conduct = .yes ∧ e.qualification check_6ff06faa899d_17.aspect check_6ff06faa899d_17.conduct = .no) :=
  outcomes check_6ff06faa899d_17 e
example : tests check_6ff06faa899d_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
