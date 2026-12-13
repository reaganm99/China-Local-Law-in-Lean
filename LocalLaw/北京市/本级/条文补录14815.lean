import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第二十二条（节选）　有关单位和个人应当协助配合，如实提供情况。
义务限定核对·共同参与
-/
def check_c8e0383d6045_22 : Rule :=
  ⟨"有关单位和个人应当", .joint, "协助配合，如实提供情况"⟩
theorem rule_c8e0383d6045_22 (e : Evidence) :
    (review check_c8e0383d6045_22 e = .matched ↔
      e.scope check_c8e0383d6045_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_c8e0383d6045_22.conduct = .yes ∧ e.qualification check_c8e0383d6045_22.aspect check_c8e0383d6045_22.conduct = .yes) ∧
    (review check_c8e0383d6045_22 e = .wrongQualification ↔
      e.scope check_c8e0383d6045_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_c8e0383d6045_22.conduct = .yes ∧ e.qualification check_c8e0383d6045_22.aspect check_c8e0383d6045_22.conduct = .no) :=
  outcomes check_c8e0383d6045_22 e
example : tests check_c8e0383d6045_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

end LocalLaw.Supplement
