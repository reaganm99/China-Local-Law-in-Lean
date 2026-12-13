import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第二十一条（节选）　红色精神的传承和红色资源的利用应当坚持以社会主义核心价值观为引领，尊重历史史实，反对历史虚无主义。
义务限定核对·原则要求
-/
def check_c4f8dae6f95c_21 : Rule :=
  ⟨"红色精神的传承和红色资源的利用应当", .principle, "坚持以社会主义核心价值观为引领，尊重历史史实，反对历史虚无主义"⟩
theorem rule_c4f8dae6f95c_21 (e : Evidence) :
    (review check_c4f8dae6f95c_21 e = .matched ↔
      e.scope check_c4f8dae6f95c_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4f8dae6f95c_21.conduct = .yes ∧ e.qualification check_c4f8dae6f95c_21.aspect check_c4f8dae6f95c_21.conduct = .yes) ∧
    (review check_c4f8dae6f95c_21 e = .wrongQualification ↔
      e.scope check_c4f8dae6f95c_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4f8dae6f95c_21.conduct = .yes ∧ e.qualification check_c4f8dae6f95c_21.aspect check_c4f8dae6f95c_21.conduct = .no) :=
  outcomes check_c4f8dae6f95c_21 e
example : tests check_c4f8dae6f95c_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
