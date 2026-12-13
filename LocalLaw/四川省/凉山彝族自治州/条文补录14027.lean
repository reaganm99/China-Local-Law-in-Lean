import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第二条（节选）　自治州行政区域内优化营商环境工作适用本条例。
地域边界与适用事项比对
-/
def check_d25c599932f0_2 : Rule :=
  ⟨.area, "自治州行政区域内", "优化营商环境工作"⟩
theorem rule_d25c599932f0_2 (e : Evidence) :
    route check_d25c599932f0_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d25c599932f0_2 e = .yes ∧
      e.matter check_d25c599932f0_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d25c599932f0_2 e
example : tests check_d25c599932f0_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第二条（节选）　自治州行政区域内的文明行为促进工作及其相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_73fb3fb68f61_2 : Rule :=
  ⟨.area, "自治州行政区域内的", "文明行为促进工作及其相关活动"⟩
theorem rule_73fb3fb68f61_2 (e : Evidence) :
    route check_73fb3fb68f61_2 e = .matches ↔ e.sameVersion = true ∧ gate check_73fb3fb68f61_2 e = .yes ∧
      e.matter check_73fb3fb68f61_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_73fb3fb68f61_2 e
example : tests check_73fb3fb68f61_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第二条（节选）　自治州行政区域内电动自行车的生产、销售、登记、通行、停放、充（换）电、维修、回收等行为及其监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_023a6a3a325c_2 : Rule :=
  ⟨.area, "自治州行政区域内", "电动自行车的生产、销售、登记、通行、停放、充（换）电、维修、回收等行为及其监督管理"⟩
theorem rule_023a6a3a325c_2 (e : Evidence) :
    route check_023a6a3a325c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_023a6a3a325c_2 e = .yes ∧
      e.matter check_023a6a3a325c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_023a6a3a325c_2 e
example : tests check_023a6a3a325c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
