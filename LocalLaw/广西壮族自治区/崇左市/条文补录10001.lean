import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第十八条（节选）　左江花山岩画文化景观保护区域内新建的建设项目和民居建筑应当符合左江花山岩画文化景观保护管理总体规划要求。
义务限定核对·依据或标准
-/
def check_99fabc6ed951_18 : Rule :=
  ⟨"左江花山岩画文化景观保护区域内新建的建设项目和民居建筑应当", .basis, "符合左江花山岩画文化景观保护管理总体规划要求"⟩
theorem rule_99fabc6ed951_18 (e : Evidence) :
    (review check_99fabc6ed951_18 e = .matched ↔
      e.scope check_99fabc6ed951_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_99fabc6ed951_18.conduct = .yes ∧ e.qualification check_99fabc6ed951_18.aspect check_99fabc6ed951_18.conduct = .yes) ∧
    (review check_99fabc6ed951_18 e = .wrongQualification ↔
      e.scope check_99fabc6ed951_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_99fabc6ed951_18.conduct = .yes ∧ e.qualification check_99fabc6ed951_18.aspect check_99fabc6ed951_18.conduct = .no) :=
  outcomes check_99fabc6ed951_18 e
example : tests check_99fabc6ed951_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
