import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第十三条（节选）　鼓励对关闭煤矸石堆场、历史遗留煤矸石山进行生态修复，修复方式应当参照煤矸石山生态修复技术规范。
义务限定核对·依据或标准
-/
def check_4ebd1e790f6a_13 : Rule :=
  ⟨"鼓励对关闭煤矸石堆场、历史遗留煤矸石山进行生态修复，修复方式应当", .basis, "参照煤矸石山生态修复技术规范"⟩
theorem rule_4ebd1e790f6a_13 (e : Evidence) :
    (review check_4ebd1e790f6a_13 e = .matched ↔
      e.scope check_4ebd1e790f6a_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_4ebd1e790f6a_13.conduct = .yes ∧ e.qualification check_4ebd1e790f6a_13.aspect check_4ebd1e790f6a_13.conduct = .yes) ∧
    (review check_4ebd1e790f6a_13 e = .wrongQualification ↔
      e.scope check_4ebd1e790f6a_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_4ebd1e790f6a_13.conduct = .yes ∧ e.qualification check_4ebd1e790f6a_13.aspect check_4ebd1e790f6a_13.conduct = .no) :=
  outcomes check_4ebd1e790f6a_13 e
example : tests check_4ebd1e790f6a_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
