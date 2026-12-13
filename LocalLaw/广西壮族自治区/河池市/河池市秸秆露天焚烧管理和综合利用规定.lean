import Std

/- 《河池市秸秆露天焚烧管理和综合利用规定》
河池市人民代表大会常务委员会 · 索引公布日 2025-04-14，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
-/

namespace LocalLaw.«广西壮族自治区».«河池市».«河池市秸秆露天焚烧管理和综合利用规定»

/- 原文
第十条　在禁烧区或者限烧区禁烧时段因病虫害秸秆需要焚烧的，由县（区）人民政府农业农村主管部门及时对病虫害秸秆进行检疫，确需露天焚烧的，由乡（镇）人民政府、街道办事处组织就地焚烧并报告生态环境主管部门。
-/

/- 因病虫害秸秆确需露天焚烧时的报告条件。限于禁烧区或限烧区禁烧时段，确需焚烧并由乡镇政府或街道办组织就地焚烧时，应报告生态环境主管部门。 -/
def environmentalReportRequired
    (inProhibitedArea inRestrictedArea inProhibitedHours necessary locallyOrganized : Bool) : Bool :=
  (inProhibitedArea || (inRestrictedArea && inProhibitedHours)) && necessary && locallyOrganized

theorem report_required_during_restricted_hours :
    environmentalReportRequired false true true true true = true := by decide

example : environmentalReportRequired true false false true true = true := by decide
example : environmentalReportRequired false true false true true = false := by decide
example : environmentalReportRequired true false false false true = false := by decide

/- 原文
第十二条　市、县（区）人民政府农业农村、糖业等主管部门负责秸秆肥料化利用相关工作，根据不同类型秸秆的生物特性和当地实际情况，引导农业生产经营者将秸秆科学还田，推进秸秆还田方式的转变和农机农艺融合，提升秸秆还田效果。
-/

/- 肥料化利用相关工作的列举主管部门。市、县（区）人民政府的农业农村和糖业主管部门均承担相关工作。 -/
inductive FertilizerDepartment where
  | agriculture | sugarIndustry | other

def listedFertilizerResponsibility (municipalOrCountyDistrict : Bool)
    (department : FertilizerDepartment) : Bool :=
  municipalOrCountyDistrict && (match department with
    | .agriculture | .sugarIndustry => true
    | .other => false)

theorem fertilizer_responsibility_at_both_levels :
    listedFertilizerResponsibility true .agriculture = true ∧
    listedFertilizerResponsibility true .sugarIndustry = true := by decide

example : listedFertilizerResponsibility true .sugarIndustry = true := by decide
example : listedFertilizerResponsibility false .agriculture = false := by decide

/- 原文
第十三条　市、县（区）人民政府农业农村、糖业等主管部门负责秸秆饲料化利用相关工作，推广适宜的秸秆饲料化利用方式和技术，鼓励、支持秸秆饲料规模化生产，引导、鼓励畜禽养殖生产经营者采用秸秆饲料。
-/

/- 饲料化利用相关工作的列举主管部门。市、县（区）人民政府的农业农村和糖业主管部门承担饲料化利用相关工作。 -/
inductive FeedAuthorityLevel where
  | city | countyDistrict | township

inductive FeedDepartment where
  | agriculture | sugarIndustry | other

def listedFeedResponsibility (level : FeedAuthorityLevel) (department : FeedDepartment) : Bool :=
  (match level with
  | .city | .countyDistrict => true
  | .township => false) &&
  (match department with
  | .agriculture | .sugarIndustry => true
  | .other => false)

theorem feed_responsibility_at_both_levels :
    listedFeedResponsibility .countyDistrict .sugarIndustry = true ∧
    listedFeedResponsibility .city .agriculture = true := by decide

example : listedFeedResponsibility .city .sugarIndustry = true := by decide
example : listedFeedResponsibility .township .sugarIndustry = false := by decide

/- 原文
第十六条　市、县（区）人民政府农业农村、林业等主管部门负责秸秆基料化利用相关工作，推动以秸秆为原料生产食用菌基质、栽培基质等基料化产业发展。
-/

/- 基料化利用相关工作的列举主管部门。市、县（区）人民政府的农业农村和林业主管部门均负责基料化利用相关工作。 -/
inductive SubstrateDepartment where
  | agriculture | forestry | other

def listedSubstrateResponsibility (municipalOrCountyDistrict : Bool)
    (department : SubstrateDepartment) : Bool :=
  municipalOrCountyDistrict && (match department with
    | .agriculture | .forestry => true
    | .other => false)

theorem forestry_has_substrate_responsibility :
    listedSubstrateResponsibility true .forestry = true := by decide

example : listedSubstrateResponsibility true .agriculture = true := by decide
example : listedSubstrateResponsibility false .forestry = false := by decide

end LocalLaw.«广西壮族自治区».«河池市».«河池市秸秆露天焚烧管理和综合利用规定»
