import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第二条（节选）　本自治州行政区域内的养老服务及其监督管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_c051385cd0d4_2 : Rule :=
  ⟨.area, "本自治州行政区域内的", "养老服务及其监督管理等活动"⟩
theorem rule_c051385cd0d4_2 (e : Evidence) :
    route check_c051385cd0d4_2 e = .matches ↔ e.sameVersion = true ∧ gate check_c051385cd0d4_2 e = .yes ∧
      e.matter check_c051385cd0d4_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_c051385cd0d4_2 e
example : tests check_c051385cd0d4_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第二条（节选）　自治州行政区域内的文明行为促进工作，适用本条例。
地域边界与适用事项比对
-/
def check_118e54c98881_2 : Rule :=
  ⟨.area, "自治州行政区域内的", "文明行为促进工作"⟩
theorem rule_118e54c98881_2 (e : Evidence) :
    route check_118e54c98881_2 e = .matches ↔ e.sameVersion = true ∧ gate check_118e54c98881_2 e = .yes ∧
      e.matter check_118e54c98881_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_118e54c98881_2 e
example : tests check_118e54c98881_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
