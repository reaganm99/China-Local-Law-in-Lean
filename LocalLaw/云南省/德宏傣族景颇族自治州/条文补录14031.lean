import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第二条（节选）　自治州行政区域内城乡网格化服务管理以及相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_689f1197be44_2 : Rule :=
  ⟨.area, "自治州行政区域内", "城乡网格化服务管理以及相关活动"⟩
theorem rule_689f1197be44_2 (e : Evidence) :
    route check_689f1197be44_2 e = .matches ↔ e.sameVersion = true ∧ gate check_689f1197be44_2 e = .yes ∧
      e.matter check_689f1197be44_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_689f1197be44_2 e
example : tests check_689f1197be44_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第二条（节选）　自治州行政区域内的文明行为促进工作，适用本条例。
地域边界与适用事项比对
-/
def check_26adc26992a1_2 : Rule :=
  ⟨.area, "自治州行政区域内的", "文明行为促进工作"⟩
theorem rule_26adc26992a1_2 (e : Evidence) :
    route check_26adc26992a1_2 e = .matches ↔ e.sameVersion = true ∧ gate check_26adc26992a1_2 e = .yes ∧
      e.matter check_26adc26992a1_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_26adc26992a1_2 e
example : tests check_26adc26992a1_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第二条（节选）　自治州行政区域内法治乡村建设及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_cbceb2a9c5d9_2 : Rule :=
  ⟨.area, "自治州行政区域内", "法治乡村建设及其相关活动"⟩
theorem rule_cbceb2a9c5d9_2 (e : Evidence) :
    route check_cbceb2a9c5d9_2 e = .matches ↔ e.sameVersion = true ∧ gate check_cbceb2a9c5d9_2 e = .yes ∧
      e.matter check_cbceb2a9c5d9_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_cbceb2a9c5d9_2 e
example : tests check_cbceb2a9c5d9_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第二条（节选）　在自治州行政区域内从事野生鸟类保护、管理以及相关活动适用本条例。
地域边界与适用事项比对
-/
def check_5ae52315fb27_2 : Rule :=
  ⟨.area, "在自治州行政区域内", "从事野生鸟类保护、管理以及相关活动"⟩
theorem rule_5ae52315fb27_2 (e : Evidence) :
    route check_5ae52315fb27_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5ae52315fb27_2 e = .yes ∧
      e.matter check_5ae52315fb27_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5ae52315fb27_2 e
example : tests check_5ae52315fb27_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第二条（节选）　本条例适用于自治州行政区域内非物质文化遗产的调查、记录、保存、认定、传承、传播、发展及利用等保护活动及相关管理工作。
地域边界与适用事项比对
-/
def check_1e943acc02a0_2 : Rule :=
  ⟨.area, "自治州行政区域内", "非物质文化遗产的调查、记录、保存、认定、传承、传播、发展及利用等保护活动及相关管理工作"⟩
theorem rule_1e943acc02a0_2 (e : Evidence) :
    route check_1e943acc02a0_2 e = .matches ↔ e.sameVersion = true ∧ gate check_1e943acc02a0_2 e = .yes ∧
      e.matter check_1e943acc02a0_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_1e943acc02a0_2 e
example : tests check_1e943acc02a0_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
