import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第三十九条（节选）　货运站场应当按照规定对车辆配载，不准超载超限的货车驶出站场。
义务限定核对·依据或标准
-/
def check_9798e26ad56c_39 : Rule :=
  ⟨"货运站场应当", .basis, "按照规定对车辆配载，不准超载超限的货车驶出站场"⟩
theorem rule_9798e26ad56c_39 (e : Evidence) :
    (review check_9798e26ad56c_39 e = .matched ↔
      e.scope check_9798e26ad56c_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_9798e26ad56c_39.conduct = .yes ∧ e.qualification check_9798e26ad56c_39.aspect check_9798e26ad56c_39.conduct = .yes) ∧
    (review check_9798e26ad56c_39 e = .wrongQualification ↔
      e.scope check_9798e26ad56c_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_9798e26ad56c_39.conduct = .yes ∧ e.qualification check_9798e26ad56c_39.aspect check_9798e26ad56c_39.conduct = .no) :=
  outcomes check_9798e26ad56c_39 e
example : tests check_9798e26ad56c_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
