import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改和废止地方性法规，适用本办法。
机关边界与适用事项比对
-/
def check_e5f148387d01_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改和废止地方性法规"⟩
theorem rule_e5f148387d01_2 (e : Evidence) :
    route check_e5f148387d01_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e5f148387d01_2 e = .yes ∧
      e.matter check_e5f148387d01_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e5f148387d01_2 e
example : tests check_e5f148387d01_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第二条（节选）　本条例适用于本市行政区域内养犬行为及相关监督管理活动。
地域边界与适用事项比对
-/
def check_c6901a439bd2_2 : Rule :=
  ⟨.area, "本市行政区域内", "养犬行为及相关监督管理活动"⟩
theorem rule_c6901a439bd2_2 (e : Evidence) :
    route check_c6901a439bd2_2 e = .matches ↔ e.sameVersion = true ∧ gate check_c6901a439bd2_2 e = .yes ∧
      e.matter check_c6901a439bd2_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_c6901a439bd2_2 e
example : tests check_c6901a439bd2_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
