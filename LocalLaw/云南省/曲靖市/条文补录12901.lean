import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《曲靖市严重精神障碍患者救助保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
原文节选
第二条（节选）　本市行政区域内的严重精神障碍患者救助保障及相关工作适用本条例。
地域边界与适用事项比对
-/
def check_4941c8b91a10_2 : Rule :=
  ⟨.area, "本市行政区域内的", "严重精神障碍患者救助保障及相关工作"⟩
theorem rule_4941c8b91a10_2 (e : Evidence) :
    route check_4941c8b91a10_2 e = .matches ↔ e.sameVersion = true ∧ gate check_4941c8b91a10_2 e = .yes ∧
      e.matter check_4941c8b91a10_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_4941c8b91a10_2 e
example : tests check_4941c8b91a10_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规及相关立法活动适用本条例。
机关边界与适用事项比对
-/
def check_79d7e9ae22cb_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改、废止和解释地方性法规及相关立法活动"⟩
theorem rule_79d7e9ae22cb_2 (e : Evidence) :
    route check_79d7e9ae22cb_2 e = .matches ↔ e.sameVersion = true ∧ gate check_79d7e9ae22cb_2 e = .yes ∧
      e.matter check_79d7e9ae22cb_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_79d7e9ae22cb_2 e
example : tests check_79d7e9ae22cb_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
