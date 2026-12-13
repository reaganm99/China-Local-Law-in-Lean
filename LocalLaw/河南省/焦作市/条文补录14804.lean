import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第二条（节选）　本市行政区域内的养老服务及其监督管理、发展促进活动，适用本条例。
地域边界与适用事项比对
-/
def check_fcbba564cc12_2 : Rule :=
  ⟨.area, "本市行政区域内的", "养老服务及其监督管理、发展促进活动"⟩
theorem rule_fcbba564cc12_2 (e : Evidence) :
    route check_fcbba564cc12_2 e = .matches ↔ e.sameVersion = true ∧ gate check_fcbba564cc12_2 e = .yes ∧
      e.matter check_fcbba564cc12_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_fcbba564cc12_2 e
example : tests check_fcbba564cc12_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第二条（节选）　本市行政区域内的文明行为促进及其相关工作，适用本条例。
地域边界与适用事项比对
-/
def check_9d349b93e0eb_2 : Rule :=
  ⟨.area, "本市行政区域内的", "文明行为促进及其相关工作"⟩
theorem rule_9d349b93e0eb_2 (e : Evidence) :
    route check_9d349b93e0eb_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9d349b93e0eb_2 e = .yes ∧
      e.matter check_9d349b93e0eb_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9d349b93e0eb_2 e
example : tests check_9d349b93e0eb_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
