import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第三十四条（节选）　出租房屋使用燃气的应当符合安全用气条件，房屋出租人承担其所有的燃气设施、用气设备的维护、维修等责任，承租人承担日常燃气使用安全责任。
义务限定核对·依据或标准
-/
def check_0a8b83b4af27_34 : Rule :=
  ⟨"出租房屋使用燃气的应当", .basis, "符合安全用气条件，房屋出租人承担其所有的燃气设施、用气设备的维护、维修等责任，承租人承担日常燃气使用安全责任"⟩
theorem rule_0a8b83b4af27_34 (e : Evidence) :
    (review check_0a8b83b4af27_34 e = .matched ↔
      e.scope check_0a8b83b4af27_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_0a8b83b4af27_34.conduct = .yes ∧ e.qualification check_0a8b83b4af27_34.aspect check_0a8b83b4af27_34.conduct = .yes) ∧
    (review check_0a8b83b4af27_34 e = .wrongQualification ↔
      e.scope check_0a8b83b4af27_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_0a8b83b4af27_34.conduct = .yes ∧ e.qualification check_0a8b83b4af27_34.aspect check_0a8b83b4af27_34.conduct = .no) :=
  outcomes check_0a8b83b4af27_34 e
example : tests check_0a8b83b4af27_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
