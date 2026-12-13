import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第二十二条（节选）　因工程建设等需要，确需占用、改动、挖掘、拆除海绵城市设施的，建设单位应当依法办理有关手续，按照不降低海绵城市建设效果的原则进行恢复或者建设，并承担包括恢复、建设和采取临时措施在内的相关费用。
义务限定核对·依据或标准
-/
def check_bc82e1c760da_22 : Rule :=
  ⟨"因工程建设等需要，确需占用、改动、挖掘、拆除海绵城市设施的，建设单位应当", .basis, "依法办理有关手续，按照不降低海绵城市建设效果的原则进行恢复或者建设，并承担包括恢复、建设和采取临时措施在内的相关费用"⟩
theorem rule_bc82e1c760da_22 (e : Evidence) :
    (review check_bc82e1c760da_22 e = .matched ↔
      e.scope check_bc82e1c760da_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc82e1c760da_22.conduct = .yes ∧ e.qualification check_bc82e1c760da_22.aspect check_bc82e1c760da_22.conduct = .yes) ∧
    (review check_bc82e1c760da_22 e = .wrongQualification ↔
      e.scope check_bc82e1c760da_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc82e1c760da_22.conduct = .yes ∧ e.qualification check_bc82e1c760da_22.aspect check_bc82e1c760da_22.conduct = .no) :=
  outcomes check_bc82e1c760da_22 e
example : tests check_bc82e1c760da_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
