import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第五十五条（节选）　代表发言应当围绕会议确定的议题进行。
义务限定核对·所涉对象
-/
def check_ff1f610a09ca_55 : Rule :=
  ⟨"代表发言应当", .target, "围绕会议确定的议题进行"⟩
theorem rule_ff1f610a09ca_55 (e : Evidence) :
    (review check_ff1f610a09ca_55 e = .matched ↔
      e.scope check_ff1f610a09ca_55.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff1f610a09ca_55.conduct = .yes ∧ e.qualification check_ff1f610a09ca_55.aspect check_ff1f610a09ca_55.conduct = .yes) ∧
    (review check_ff1f610a09ca_55 e = .wrongQualification ↔
      e.scope check_ff1f610a09ca_55.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff1f610a09ca_55.conduct = .yes ∧ e.qualification check_ff1f610a09ca_55.aspect check_ff1f610a09ca_55.conduct = .no) :=
  outcomes check_ff1f610a09ca_55 e
example : tests check_ff1f610a09ca_55 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
