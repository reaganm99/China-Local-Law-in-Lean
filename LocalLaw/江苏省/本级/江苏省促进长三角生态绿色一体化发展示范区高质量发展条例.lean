import Std

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-03-27
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
-/

namespace LocalLaw.«江苏省».«本级».«江苏省促进长三角生态绿色一体化发展示范区高质量发展条例»

/- 原文
第十四条　在跨区域项目建设中，行政许可依法由本省和上海市、浙江省的行政机关分别实施的，本省可以会同上海市、浙江省共同确定一个行政机关受理行政许可申请，实行集中办理、联合办理。
在跨区域项目建设中，本省具有行政许可权的行政机关在其法定职权范围内，可以依法委托上海市或者浙江省的行政机关实施行政许可。
-/

/- 跨区域建设项目的行政许可。分别实施时可共同确定一个受理机关；依法委托限于本省有许可权机关的法定职权，并限于上海市或浙江省的行政机关。 -/
def jointAcceptance (crossRegional separateByLaw : Bool) : Bool :=
  crossRegional && separateByLaw

def delegatedPermit (crossRegional jiangsuLicensingAuthority withinAuthority lawful shanghaiOrZhejiangAgency : Bool) : Bool :=
  crossRegional && jiangsuLicensingAuthority && withinAuthority && lawful && shanghaiOrZhejiangAgency

theorem permit_routes_conditions
    (crossRegional separateByLaw jiangsuLicensingAuthority withinAuthority lawful shanghaiOrZhejiangAgency : Bool) :
    (jointAcceptance crossRegional separateByLaw = true ↔
      crossRegional = true ∧ separateByLaw = true) ∧
    (delegatedPermit crossRegional jiangsuLicensingAuthority withinAuthority lawful shanghaiOrZhejiangAgency = true ↔
      crossRegional = true ∧ jiangsuLicensingAuthority = true ∧
      withinAuthority = true ∧ lawful = true ∧ shanghaiOrZhejiangAgency = true) := by
  simp [jointAcceptance, delegatedPermit, Bool.and_eq_true, and_assoc]

example : jointAcceptance true true = true := by decide
example : jointAcceptance true false = false := by decide
example : delegatedPermit true true true true true = true := by decide
example : delegatedPermit true true false true true = false := by decide

/- 原文
第十七条　吴江区人民政府组织编制国民经济和社会发展规划纲要，应当体现示范区一体化高质量发展要求，并征求执委会的意见。
-/

/- 吴江区人民政府组织编制国民经济和社会发展规划纲要。编制时应当体现示范区一体化高质量发展要求，并征求执委会意见。 -/
def meetsOutlineRequirements (reflectsDevelopmentRequirements consultedExecutiveCommittee : Bool) : Bool :=
  reflectsDevelopmentRequirements && consultedExecutiveCommittee

theorem outline_requirements_conditions (reflectsDevelopmentRequirements consultedExecutiveCommittee : Bool) :
    meetsOutlineRequirements reflectsDevelopmentRequirements consultedExecutiveCommittee = true ↔
      reflectsDevelopmentRequirements = true ∧ consultedExecutiveCommittee = true := by
  simp [meetsOutlineRequirements, Bool.and_eq_true]

example : meetsOutlineRequirements true true = true := by decide
example : meetsOutlineRequirements true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省促进长三角生态绿色一体化发展示范区高质量发展条例»
