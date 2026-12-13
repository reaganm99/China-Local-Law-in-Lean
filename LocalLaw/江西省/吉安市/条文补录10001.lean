import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第十八条（节选）　在临时占用期间，占用人应当按照要求设置环境卫生设施，保持场地周围环境卫生整洁，并在活动结束后及时清除临时设施和废弃物。
义务限定核对·依据或标准
-/
def check_8c7b31f3f7b5_18 : Rule :=
  ⟨"在临时占用期间，占用人应当", .basis, "按照要求设置环境卫生设施，保持场地周围环境卫生整洁，并在活动结束后及时清除临时设施和废弃物"⟩
theorem rule_8c7b31f3f7b5_18 (e : Evidence) :
    (review check_8c7b31f3f7b5_18 e = .matched ↔
      e.scope check_8c7b31f3f7b5_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_8c7b31f3f7b5_18.conduct = .yes ∧ e.qualification check_8c7b31f3f7b5_18.aspect check_8c7b31f3f7b5_18.conduct = .yes) ∧
    (review check_8c7b31f3f7b5_18 e = .wrongQualification ↔
      e.scope check_8c7b31f3f7b5_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_8c7b31f3f7b5_18.conduct = .yes ∧ e.qualification check_8c7b31f3f7b5_18.aspect check_8c7b31f3f7b5_18.conduct = .no) :=
  outcomes check_8c7b31f3f7b5_18 e
example : tests check_8c7b31f3f7b5_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
