import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第五十九条（节选）　代表在市人民代表大会会议上的发言应当围绕会议确定的议题进行。
义务限定核对·所涉对象
-/
def check_bbf407120c28_59 : Rule :=
  ⟨"代表在市人民代表大会会议上的发言应当", .target, "围绕会议确定的议题进行"⟩
theorem rule_bbf407120c28_59 (e : Evidence) :
    (review check_bbf407120c28_59 e = .matched ↔
      e.scope check_bbf407120c28_59.context = .yes ∧ e.linked = .yes ∧
      e.action check_bbf407120c28_59.conduct = .yes ∧ e.qualification check_bbf407120c28_59.aspect check_bbf407120c28_59.conduct = .yes) ∧
    (review check_bbf407120c28_59 e = .wrongQualification ↔
      e.scope check_bbf407120c28_59.context = .yes ∧ e.linked = .yes ∧
      e.action check_bbf407120c28_59.conduct = .yes ∧ e.qualification check_bbf407120c28_59.aspect check_bbf407120c28_59.conduct = .no) :=
  outcomes check_bbf407120c28_59 e
example : tests check_bbf407120c28_59 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
