import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第十二条（节选）　电梯的安装、改造、修理应当由电梯制造单位或者其通过合同委托的取得相应许可的单位实施。
义务限定核对·实施方
-/
def check_5df0436db855_12 : Rule :=
  ⟨"电梯的安装、改造、修理应当", .executor, "由电梯制造单位或者其通过合同委托的取得相应许可的单位实施"⟩
theorem rule_5df0436db855_12 (e : Evidence) :
    (review check_5df0436db855_12 e = .matched ↔
      e.scope check_5df0436db855_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_5df0436db855_12.conduct = .yes ∧ e.qualification check_5df0436db855_12.aspect check_5df0436db855_12.conduct = .yes) ∧
    (review check_5df0436db855_12 e = .wrongQualification ↔
      e.scope check_5df0436db855_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_5df0436db855_12.conduct = .yes ∧ e.qualification check_5df0436db855_12.aspect check_5df0436db855_12.conduct = .no) :=
  outcomes check_5df0436db855_12 e
example : tests check_5df0436db855_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
