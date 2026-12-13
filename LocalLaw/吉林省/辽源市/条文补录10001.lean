import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第二十六条（节选）　村内架空线缆和杆架应当按照规划逐步改造入地埋设或者采取隐蔽措施。
义务限定核对·依据或标准
-/
def check_b3804afb5945_26 : Rule :=
  ⟨"村内架空线缆和杆架应当", .basis, "按照规划逐步改造入地埋设或者采取隐蔽措施"⟩
theorem rule_b3804afb5945_26 (e : Evidence) :
    (review check_b3804afb5945_26 e = .matched ↔
      e.scope check_b3804afb5945_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_b3804afb5945_26.conduct = .yes ∧ e.qualification check_b3804afb5945_26.aspect check_b3804afb5945_26.conduct = .yes) ∧
    (review check_b3804afb5945_26 e = .wrongQualification ↔
      e.scope check_b3804afb5945_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_b3804afb5945_26.conduct = .yes ∧ e.qualification check_b3804afb5945_26.aspect check_b3804afb5945_26.conduct = .no) :=
  outcomes check_b3804afb5945_26 e
example : tests check_b3804afb5945_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
