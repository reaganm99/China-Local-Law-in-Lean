import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第二条（节选）　本市行政区域内的城市、镇建成区，以及市、区县人民政府划定并公布的实行城市化管理的其他区域的车辆停放管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_613df14624c2_2 : Rule :=
  ⟨.area, "本市行政区域内的", "城市、镇建成区，以及市、区县人民政府划定并公布的实行城市化管理的其他区域的车辆停放管理活动"⟩
theorem rule_613df14624c2_2 (e : Evidence) :
    route check_613df14624c2_2 e = .matches ↔ e.sameVersion = true ∧ gate check_613df14624c2_2 e = .yes ∧
      e.matter check_613df14624c2_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_613df14624c2_2 e
example : tests check_613df14624c2_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
