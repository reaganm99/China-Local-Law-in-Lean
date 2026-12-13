import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第十五条（节选）　补充和修改情况应当向市人民代表大会报告。
义务限定核对·接收方
-/
def check_6afa2c987780_15 : Rule :=
  ⟨"补充和修改情况应当", .recipient, "向市人民代表大会报告"⟩
theorem rule_6afa2c987780_15 (e : Evidence) :
    (review check_6afa2c987780_15 e = .matched ↔
      e.scope check_6afa2c987780_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_6afa2c987780_15.conduct = .yes ∧ e.qualification check_6afa2c987780_15.aspect check_6afa2c987780_15.conduct = .yes) ∧
    (review check_6afa2c987780_15 e = .wrongQualification ↔
      e.scope check_6afa2c987780_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_6afa2c987780_15.conduct = .yes ∧ e.qualification check_6afa2c987780_15.aspect check_6afa2c987780_15.conduct = .no) :=
  outcomes check_6afa2c987780_15 e
example : tests check_6afa2c987780_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第三条（节选）　城市供水用水应当遵循以人为本、安全卫生、服务均等，以及开发与保护水源相结合、计划用水与节约用水相结合的原则，保障供水安全，优先保障生活用水，统筹安排生产用水及公共服务用水。
义务限定核对·依据或标准
-/
def check_d8e0969f6ada_3 : Rule :=
  ⟨"城市供水用水应当", .basis, "遵循以人为本、安全卫生、服务均等，以及开发与保护水源相结合、计划用水与节约用水相结合的原则，保障供水安全，优先保障生活用水，统筹安排生产用水及公共服务用水"⟩
theorem rule_d8e0969f6ada_3 (e : Evidence) :
    (review check_d8e0969f6ada_3 e = .matched ↔
      e.scope check_d8e0969f6ada_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_d8e0969f6ada_3.conduct = .yes ∧ e.qualification check_d8e0969f6ada_3.aspect check_d8e0969f6ada_3.conduct = .yes) ∧
    (review check_d8e0969f6ada_3 e = .wrongQualification ↔
      e.scope check_d8e0969f6ada_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_d8e0969f6ada_3.conduct = .yes ∧ e.qualification check_d8e0969f6ada_3.aspect check_d8e0969f6ada_3.conduct = .no) :=
  outcomes check_d8e0969f6ada_3 e
example : tests check_d8e0969f6ada_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
