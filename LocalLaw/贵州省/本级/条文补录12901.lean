import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第二条（节选）　本省行政区域内的优秀民族文化传承发展及其相关工作，适用本条例。
地域边界与适用事项比对
-/
def check_e4d9db9a20ae_2 : Rule :=
  ⟨.area, "本省行政区域内的", "优秀民族文化传承发展及其相关工作"⟩
theorem rule_e4d9db9a20ae_2 (e : Evidence) :
    route check_e4d9db9a20ae_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e4d9db9a20ae_2 e = .yes ∧
      e.matter check_e4d9db9a20ae_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e4d9db9a20ae_2 e
example : tests check_e4d9db9a20ae_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第二条（节选）　本省行政区域内的养老服务及其监督管理工作适用本条例。
地域边界与适用事项比对
-/
def check_452161a4cf5b_2 : Rule :=
  ⟨.area, "本省行政区域内的", "养老服务及其监督管理工作"⟩
theorem rule_452161a4cf5b_2 (e : Evidence) :
    route check_452161a4cf5b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_452161a4cf5b_2 e = .yes ∧
      e.matter check_452161a4cf5b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_452161a4cf5b_2 e
example : tests check_452161a4cf5b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
