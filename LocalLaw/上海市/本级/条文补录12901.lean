import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第二条（节选）　本办法适用于在本市行政区域内各级各类学校和其他教育机构（以下统称学校）中专门从事教育教学工作的教师。
地域边界与适用事项比对
-/
def check_338df1f281c2_2 : Rule :=
  ⟨.area, "在本市行政区域内", "各级各类学校和其他教育机构（以下统称学校）中专门从事教育教学工作的教师"⟩
theorem rule_338df1f281c2_2 (e : Evidence) :
    route check_338df1f281c2_2 e = .matches ↔ e.sameVersion = true ∧ gate check_338df1f281c2_2 e = .yes ∧
      e.matter check_338df1f281c2_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_338df1f281c2_2 e
example : tests check_338df1f281c2_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第二条（节选）　本市行政区域内排水与污水处理的规划，排水与污水处理设施的建设、维护与保护，向排水与污水处理设施排水和污水处理，及其相关监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_efc9d9465cf8_2 : Rule :=
  ⟨.area, "本市行政区域内", "排水与污水处理的规划，排水与污水处理设施的建设、维护与保护，向排水与污水处理设施排水和污水处理，及其相关监督管理活动"⟩
theorem rule_efc9d9465cf8_2 (e : Evidence) :
    route check_efc9d9465cf8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_efc9d9465cf8_2 e = .yes ∧
      e.matter check_efc9d9465cf8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_efc9d9465cf8_2 e
example : tests check_efc9d9465cf8_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第二条（节选）　本条例适用于在本市行政区域内从事营业性国内国际的水路货物运输、水路旅客运输（含旅游运输）和水路运输服务（以下统称水路运输）以及相关的管理活动。
地域边界与适用事项比对
-/
def check_8e8be50d9280_2 : Rule :=
  ⟨.area, "在本市行政区域内", "从事营业性国内国际的水路货物运输、水路旅客运输（含旅游运输）和水路运输服务（以下统称水路运输）以及相关的管理活动"⟩
theorem rule_8e8be50d9280_2 (e : Evidence) :
    route check_8e8be50d9280_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8e8be50d9280_2 e = .yes ∧
      e.matter check_8e8be50d9280_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8e8be50d9280_2 e
example : tests check_8e8be50d9280_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
