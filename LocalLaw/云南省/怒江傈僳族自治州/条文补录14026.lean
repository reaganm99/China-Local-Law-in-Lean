import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第二条（节选）　本州行政区域内城乡环境卫生管理及其有关活动，适用本条例。
地域边界与适用事项比对
-/
def check_6b0da92686d8_2 : Rule :=
  ⟨.area, "本州行政区域内", "城乡环境卫生管理及其有关活动"⟩
theorem rule_6b0da92686d8_2 (e : Evidence) :
    route check_6b0da92686d8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_6b0da92686d8_2 e = .yes ∧
      e.matter check_6b0da92686d8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_6b0da92686d8_2 e
example : tests check_6b0da92686d8_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第二条（节选）　本条例适用于本州行政区域内的文明行为促进工作及其相关活动。
地域边界与适用事项比对
-/
def check_52b1ad72c27d_2 : Rule :=
  ⟨.area, "本州行政区域内的", "文明行为促进工作及其相关活动"⟩
theorem rule_52b1ad72c27d_2 (e : Evidence) :
    route check_52b1ad72c27d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_52b1ad72c27d_2 e = .yes ∧
      e.matter check_52b1ad72c27d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_52b1ad72c27d_2 e
example : tests check_52b1ad72c27d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第二条（节选）　本条例适用于本州行政区域内非物质文化遗产的调查、保存、认定、传承、传播、利用等保护活动及相关管理工作。
地域边界与适用事项比对
-/
def check_008e04bcb31b_2 : Rule :=
  ⟨.area, "本州行政区域内", "非物质文化遗产的调查、保存、认定、传承、传播、利用等保护活动及相关管理工作"⟩
theorem rule_008e04bcb31b_2 (e : Evidence) :
    route check_008e04bcb31b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_008e04bcb31b_2 e = .yes ∧
      e.matter check_008e04bcb31b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_008e04bcb31b_2 e
example : tests check_008e04bcb31b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
