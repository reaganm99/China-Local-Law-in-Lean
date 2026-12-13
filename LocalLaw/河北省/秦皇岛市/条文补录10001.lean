import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第十九条（节选）　商品经营者、服务提供者应当依法诚信经营、公平竞争、文明服务，自觉履行法定和约定义务，主动承担社会责任，积极参与文明行为促进活动。
义务限定核对·依据或标准
-/
def check_c340d8a07de7_19 : Rule :=
  ⟨"商品经营者、服务提供者应当", .basis, "依法诚信经营、公平竞争、文明服务，自觉履行法定和约定义务，主动承担社会责任，积极参与文明行为促进活动"⟩
theorem rule_c340d8a07de7_19 (e : Evidence) :
    (review check_c340d8a07de7_19 e = .matched ↔
      e.scope check_c340d8a07de7_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_c340d8a07de7_19.conduct = .yes ∧ e.qualification check_c340d8a07de7_19.aspect check_c340d8a07de7_19.conduct = .yes) ∧
    (review check_c340d8a07de7_19 e = .wrongQualification ↔
      e.scope check_c340d8a07de7_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_c340d8a07de7_19.conduct = .yes ∧ e.qualification check_c340d8a07de7_19.aspect check_c340d8a07de7_19.conduct = .no) :=
  outcomes check_c340d8a07de7_19 e
example : tests check_c340d8a07de7_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
