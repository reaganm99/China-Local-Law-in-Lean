import Std

/- 《那曲市那曲冬虫夏草保护管理条例》
那曲市人民代表大会常务委员会 · 索引公布日 2025-04-01，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
-/

namespace LocalLaw.«西藏自治区».«那曲市».«那曲市那曲冬虫夏草保护管理条例»

/- 原文
第十三条　市、县（区）人民政府应当依法将天然生长那曲冬虫夏草区域纳入种质资源保护区的保护范围，防范和治理外来物种入侵，保护那曲冬虫夏草种质、基因资源。
根据需要依法建立那曲冬虫夏草种质资源库。
-/

/- 天然生长区域纳入保护范围的行政职责。市、县（区）人民政府应依法将天然生长那曲冬虫夏草的区域纳入种质资源保护区的保护范围。 -/
inductive AreaProtectionAuthority where
  | municipalGovernment
  | countyOrDistrictGovernment
  | other

def mustIncludeProtectedArea : AreaProtectionAuthority → Bool → Bool
  | .municipalGovernment, naturalGrowthArea => naturalGrowthArea
  | .countyOrDistrictGovernment, naturalGrowthArea => naturalGrowthArea
  | .other, _ => false

theorem inclusion_required_for_natural_growth_area :
    mustIncludeProtectedArea .municipalGovernment true = true ∧
    mustIncludeProtectedArea .countyOrDistrictGovernment true = true := by
  decide

example : mustIncludeProtectedArea .countyOrDistrictGovernment true = true := by decide
example : mustIncludeProtectedArea .municipalGovernment false = false := by decide
example : mustIncludeProtectedArea .other true = false := by decide

/- 原文
第二十六条　市、县（区）人民政府和有关部门鼓励支持各类机构为那曲冬虫夏草品牌保护引进和提供技术信息、质量标准、实验试验、检验检测等服务，引进专业冬虫夏草检测机构，保障那曲冬虫夏草产业发展与公众消费安全。
-/

/- 品牌保护服务的鼓励支持主体与目的。市、县（区）人民政府和有关部门鼓励支持各类机构为那曲冬虫夏草品牌保护引进和提供服务。 -/
inductive BrandServiceAuthority where
  | municipalGovernment
  | countyOrDistrictGovernment
  | relevantDepartment
  | other

def supportsBrandProtectionServices : BrandServiceAuthority → Bool → Bool
  | .other, _ => false
  | _, forBrandProtection => forBrandProtection

theorem listed_authorities_support_brand_services :
    supportsBrandProtectionServices .municipalGovernment true = true ∧
    supportsBrandProtectionServices .countyOrDistrictGovernment true = true ∧
    supportsBrandProtectionServices .relevantDepartment true = true := by
  decide

example : supportsBrandProtectionServices .relevantDepartment true = true := by decide
example : supportsBrandProtectionServices .other true = false := by decide
example : supportsBrandProtectionServices .municipalGovernment false = false := by decide

end LocalLaw.«西藏自治区».«那曲市».«那曲市那曲冬虫夏草保护管理条例»
