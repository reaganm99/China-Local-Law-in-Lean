import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第二条（节选）　本州行政区域内农村村民在集体所有土地上新建、改建、扩建住房及其相关管理监督和服务工作，适用本规定。
地域边界与适用事项比对
-/
def check_26d9d4c6c0ea_2 : Rule :=
  ⟨.area, "本州行政区域内", "农村村民在集体所有土地上新建、改建、扩建住房及其相关管理监督和服务工作"⟩
theorem rule_26d9d4c6c0ea_2 (e : Evidence) :
    route check_26d9d4c6c0ea_2 e = .matches ↔ e.sameVersion = true ∧ gate check_26d9d4c6c0ea_2 e = .yes ∧
      e.matter check_26d9d4c6c0ea_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_26d9d4c6c0ea_2 e
example : tests check_26d9d4c6c0ea_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第二条（节选）　本条例适用于本州行政区域内的文明行为促进工作。
地域边界与适用事项比对
-/
def check_41ac4967feaa_2 : Rule :=
  ⟨.area, "本州行政区域内的", "文明行为促进工作"⟩
theorem rule_41ac4967feaa_2 (e : Evidence) :
    route check_41ac4967feaa_2 e = .matches ↔ e.sameVersion = true ∧ gate check_41ac4967feaa_2 e = .yes ∧
      e.matter check_41ac4967feaa_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_41ac4967feaa_2 e
example : tests check_41ac4967feaa_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《湘西土家族苗族自治州爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812
原文节选
第一条（节选）　本州行政区域内的爱国卫生工作，适用本规定。
地域边界与适用事项比对
-/
def check_c8554389a40b_1 : Rule :=
  ⟨.area, "本州行政区域内的", "爱国卫生工作"⟩
theorem rule_c8554389a40b_1 (e : Evidence) :
    route check_c8554389a40b_1 e = .matches ↔ e.sameVersion = true ∧ gate check_c8554389a40b_1 e = .yes ∧
      e.matter check_c8554389a40b_1.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_c8554389a40b_1 e
example : tests check_c8554389a40b_1 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
