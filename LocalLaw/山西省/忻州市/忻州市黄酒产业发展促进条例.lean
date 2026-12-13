import Std

/- 《忻州市黄酒产业发展促进条例》
忻州市人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市黄酒产业发展促进条例»

/- 原文
第九条　支持黄酒生产企业建设黄酒产业高品质原料种植基地，对具有特殊地理条件要求的特色种植区域，经县级人民政府批准，可以划定为生产示范基地。
-/

/- 特色种植区域的示范基地划定。以特殊地理条件要求和县级政府批准为划定条件 -/
def demonstrationDesignationEligible (specialGeography countyApproval : Bool) : Bool :=
  specialGeography && countyApproval

theorem noDesignationWithoutCountyApproval (specialGeography : Bool) :
    demonstrationDesignationEligible specialGeography false = false := by
  cases specialGeography <;> decide

example : demonstrationDesignationEligible true true = true := by decide
example : demonstrationDesignationEligible true false = false := by decide

/- 原文
第十一条　市和相关县（市、区）人民政府有关部门应当在黍米种植中推广使用有机肥料，开展测土配方施肥，推广病虫害生物、物理和其他综合防控技术，禁止使用剧毒、高毒、高残留农药以及国家明令禁止使用的农业投入品。
-/

/- 黍米种植中的投入品禁用类别。判断投入品是否触及本条列出的任何禁用类别 -/
def inputProhibited (highlyToxic veryToxic highResidue nationallyBanned : Bool) : Bool :=
  highlyToxic || veryToxic || highResidue || nationallyBanned

theorem nationalBanSuffices (highlyToxic veryToxic highResidue : Bool) :
    inputProhibited highlyToxic veryToxic highResidue true = true := by
  cases highlyToxic <;> cases veryToxic <;> cases highResidue <;> decide

example : inputProhibited false false true false = true := by decide
example : inputProhibited false false false false = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市黄酒产业发展促进条例»
