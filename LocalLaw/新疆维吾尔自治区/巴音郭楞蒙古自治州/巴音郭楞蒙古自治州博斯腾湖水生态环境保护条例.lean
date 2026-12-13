import Std

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
巴音郭楞蒙古自治州人民代表大会 · 索引公布日 2020-12-14，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例»

/- 原文
第三条　在博斯腾湖周边县及焉耆垦区团（镇）区域（以下简称博斯腾湖周边区域）内从事开发建设、生产经营的单位和个人应当遵守本条例。
-/

/- 第三条适用范围。在博斯腾湖周边县及焉耆垦区团（镇）内从事开发建设或生产经营的单位和个人应遵守条例。 -/
def lakeOrdinanceApplicabilityRule (surroundingCounty yanqiRegimentTown construction business : Bool) : Bool :=
  (surroundingCounty || yanqiRegimentTown) && (construction || business)

theorem lakeOrdinanceApplicability : lakeOrdinanceApplicabilityRule true false true false = true ∧ lakeOrdinanceApplicabilityRule false true false true = true := by
  decide

example : lakeOrdinanceApplicabilityRule false true false true = true := by decide
example : lakeOrdinanceApplicabilityRule false false true true = false := by decide

/- 原文
第二十二条　机动船舶应当采取防止污染物渗漏、溢流或者散落的措施，及时回收残油、废油，防止油类或者其他有害物质造成水污染。
-/

/- 第二十二条污染防治义务。机动船舶须采取措施防止污染物渗漏、溢流、散落，及时回收残油和废油。 -/
def vesselPollutionDutyRule (preventLeaks preventOverflow preventSpillage collectResidualOil collectWasteOil : Bool) : Bool :=
  preventLeaks && preventOverflow && preventSpillage && collectResidualOil && collectWasteOil

theorem vesselPollutionDuty : vesselPollutionDutyRule true true true true false = false := by
  decide

example : vesselPollutionDutyRule true true true true true = true := by decide
example : vesselPollutionDutyRule true true true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例»
