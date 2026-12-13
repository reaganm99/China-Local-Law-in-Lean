import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第十四条（节选）　业主在物业管理活动中应当依照法律、法规、管理规约以及业主大会议事规则等，参加业主自治活动，行使权利、履行义务。
义务限定核对·依据或标准
-/
def check_038f39fadb8d_14 : Rule :=
  ⟨"业主在物业管理活动中应当", .basis, "依照法律、法规、管理规约以及业主大会议事规则等，参加业主自治活动，行使权利、履行义务"⟩
theorem rule_038f39fadb8d_14 (e : Evidence) :
    (review check_038f39fadb8d_14 e = .matched ↔
      e.scope check_038f39fadb8d_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_038f39fadb8d_14.conduct = .yes ∧ e.qualification check_038f39fadb8d_14.aspect check_038f39fadb8d_14.conduct = .yes) ∧
    (review check_038f39fadb8d_14 e = .wrongQualification ↔
      e.scope check_038f39fadb8d_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_038f39fadb8d_14.conduct = .yes ∧ e.qualification check_038f39fadb8d_14.aspect check_038f39fadb8d_14.conduct = .no) :=
  outcomes check_038f39fadb8d_14 e
example : tests check_038f39fadb8d_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第十七条（节选）　施工方和监理方应当由不同主体承担。
义务限定核对·实施方
-/
def check_32cec86be6e9_17 : Rule :=
  ⟨"施工方和监理方应当", .executor, "由不同主体承担"⟩
theorem rule_32cec86be6e9_17 (e : Evidence) :
    (review check_32cec86be6e9_17 e = .matched ↔
      e.scope check_32cec86be6e9_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_32cec86be6e9_17.conduct = .yes ∧ e.qualification check_32cec86be6e9_17.aspect check_32cec86be6e9_17.conduct = .yes) ∧
    (review check_32cec86be6e9_17 e = .wrongQualification ↔
      e.scope check_32cec86be6e9_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_32cec86be6e9_17.conduct = .yes ∧ e.qualification check_32cec86be6e9_17.aspect check_32cec86be6e9_17.conduct = .no) :=
  outcomes check_32cec86be6e9_17 e
example : tests check_32cec86be6e9_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
