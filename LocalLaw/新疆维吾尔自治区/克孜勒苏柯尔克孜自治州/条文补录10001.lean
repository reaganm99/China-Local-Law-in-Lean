import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第五十四条（节选）　代表发言应当围绕会议确定的议题进行。
义务限定核对·所涉对象
-/
def check_073362df1073_54 : Rule :=
  ⟨"代表发言应当", .target, "围绕会议确定的议题进行"⟩
theorem rule_073362df1073_54 (e : Evidence) :
    (review check_073362df1073_54 e = .matched ↔
      e.scope check_073362df1073_54.context = .yes ∧ e.linked = .yes ∧
      e.action check_073362df1073_54.conduct = .yes ∧ e.qualification check_073362df1073_54.aspect check_073362df1073_54.conduct = .yes) ∧
    (review check_073362df1073_54 e = .wrongQualification ↔
      e.scope check_073362df1073_54.context = .yes ∧ e.linked = .yes ∧
      e.action check_073362df1073_54.conduct = .yes ∧ e.qualification check_073362df1073_54.aspect check_073362df1073_54.conduct = .no) :=
  outcomes check_073362df1073_54 e
example : tests check_073362df1073_54 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
