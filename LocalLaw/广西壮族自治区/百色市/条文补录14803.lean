import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第十七条（节选）　因工程建设等需要，确需挖掘、拆除、改动、占用海绵城市设施的，建设单位或者个人应当依法向相关主管部门提出申请，办理相关手续，按照不降低设施使用效果的原则进行恢复或者建设，并承担相关费用。
义务限定核对·依据或标准
-/
def check_0201aaa4c06d_17 : Rule :=
  ⟨"因工程建设等需要，确需挖掘、拆除、改动、占用海绵城市设施的，建设单位或者个人应当", .basis, "依法向相关主管部门提出申请，办理相关手续，按照不降低设施使用效果的原则进行恢复或者建设，并承担相关费用"⟩
theorem rule_0201aaa4c06d_17 (e : Evidence) :
    (review check_0201aaa4c06d_17 e = .matched ↔
      e.scope check_0201aaa4c06d_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_0201aaa4c06d_17.conduct = .yes ∧ e.qualification check_0201aaa4c06d_17.aspect check_0201aaa4c06d_17.conduct = .yes) ∧
    (review check_0201aaa4c06d_17 e = .wrongQualification ↔
      e.scope check_0201aaa4c06d_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_0201aaa4c06d_17.conduct = .yes ∧ e.qualification check_0201aaa4c06d_17.aspect check_0201aaa4c06d_17.conduct = .no) :=
  outcomes check_0201aaa4c06d_17 e
example : tests check_0201aaa4c06d_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
