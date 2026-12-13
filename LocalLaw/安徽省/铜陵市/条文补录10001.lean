import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第九条（节选）　排水户应当按照排水许可证确定的排水类别、总量、浓度等要求排放污水。
义务限定核对·依据或标准
-/
def check_0ab94f3eed60_9 : Rule :=
  ⟨"排水户应当", .basis, "按照排水许可证确定的排水类别、总量、浓度等要求排放污水"⟩
theorem rule_0ab94f3eed60_9 (e : Evidence) :
    (review check_0ab94f3eed60_9 e = .matched ↔
      e.scope check_0ab94f3eed60_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ab94f3eed60_9.conduct = .yes ∧ e.qualification check_0ab94f3eed60_9.aspect check_0ab94f3eed60_9.conduct = .yes) ∧
    (review check_0ab94f3eed60_9 e = .wrongQualification ↔
      e.scope check_0ab94f3eed60_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ab94f3eed60_9.conduct = .yes ∧ e.qualification check_0ab94f3eed60_9.aspect check_0ab94f3eed60_9.conduct = .no) :=
  outcomes check_0ab94f3eed60_9 e
example : tests check_0ab94f3eed60_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
