import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第十一条（节选）　自治州人民政府生态环境主管部门应当会同有关部门结合生态保护红线划定方案，编制博河流域生态环境保护总体规划，经本级人民政府批准后公布实施。
义务限定核对·共同参与
-/
def check_eb6ce32262eb_11 : Rule :=
  ⟨"自治州人民政府生态环境主管部门应当", .joint, "会同有关部门结合生态保护红线划定方案，编制博河流域生态环境保护总体规划，经本级人民政府批准后公布实施"⟩
theorem rule_eb6ce32262eb_11 (e : Evidence) :
    (review check_eb6ce32262eb_11 e = .matched ↔
      e.scope check_eb6ce32262eb_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_eb6ce32262eb_11.conduct = .yes ∧ e.qualification check_eb6ce32262eb_11.aspect check_eb6ce32262eb_11.conduct = .yes) ∧
    (review check_eb6ce32262eb_11 e = .wrongQualification ↔
      e.scope check_eb6ce32262eb_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_eb6ce32262eb_11.conduct = .yes ∧ e.qualification check_eb6ce32262eb_11.aspect check_eb6ce32262eb_11.conduct = .no) :=
  outcomes check_eb6ce32262eb_11 e
example : tests check_eb6ce32262eb_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

end LocalLaw.Supplement
