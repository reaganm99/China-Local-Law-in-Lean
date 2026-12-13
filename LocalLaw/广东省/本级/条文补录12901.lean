import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第二条（节选）　本条例适用于本省各级人民代表大会常务委员会开展规范性文件备案审查工作。
机关边界与适用事项比对
-/
def check_b392c501fc4c_2 : Rule :=
  ⟨.actor, "本省各级人民代表大会常务委员会", "开展规范性文件备案审查工作"⟩
theorem rule_b392c501fc4c_2 (e : Evidence) :
    route check_b392c501fc4c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_b392c501fc4c_2 e = .yes ∧
      e.matter check_b392c501fc4c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_b392c501fc4c_2 e
example : tests check_b392c501fc4c_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第二条（节选）　本条例适用于本省县级以上各级人民代表大会及其常务委员会对预算的审批监督。
机关边界与适用事项比对
-/
def check_591612901918_2 : Rule :=
  ⟨.actor, "本省县级以上各级人民代表大会及其常务委员会", "对预算的审批监督"⟩
theorem rule_591612901918_2 (e : Evidence) :
    route check_591612901918_2 e = .matches ↔ e.sameVersion = true ∧ gate check_591612901918_2 e = .yes ∧
      e.matter check_591612901918_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_591612901918_2 e
example : tests check_591612901918_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第二条（节选）　本条例适用于在本省行政区域内的食品、食品添加剂和食品相关产品的生产经营和安全管理，食品添加剂、食品相关产品的使用，食品的贮存和运输，以及食用农产品的市场销售等活动。
地域边界与适用事项比对
-/
def check_963e732d8d37_2 : Rule :=
  ⟨.area, "在本省行政区域内的", "食品、食品添加剂和食品相关产品的生产经营和安全管理，食品添加剂、食品相关产品的使用，食品的贮存和运输，以及食用农产品的市场销售等活动"⟩
theorem rule_963e732d8d37_2 (e : Evidence) :
    route check_963e732d8d37_2 e = .matches ↔ e.sameVersion = true ∧ gate check_963e732d8d37_2 e = .yes ∧
      e.matter check_963e732d8d37_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_963e732d8d37_2 e
example : tests check_963e732d8d37_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
