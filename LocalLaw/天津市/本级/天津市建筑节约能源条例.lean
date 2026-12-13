import Std

/- 《天津市建筑节约能源条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
-/

namespace LocalLaw.«天津市».«本级».«天津市建筑节约能源条例»

/- 原文
第三十八条　既有居住建筑节能改造费用，由市和区人民政府以及建筑所有权人、供热单位等共同负担。
国家机关办公建筑和教育、科学、文化、卫生、体育等公益事业使用的既有公共建筑节能改造费用，由政府、建筑所有权人和使用权人共同负担。
商场、酒店、写字楼等既有商业性公共建筑的节能改造费用，由建筑所有权人、使用权人负担。
-/

/- 既有建筑节能改造费用的主体分工。住宅由政府所有者及供热单位等，机关和公益公共建筑由政府所有者使用者，商业公共建筑由所有权人与使用权人承担 -/
def energyRetrofitCostAllocation (residentialRenovation governmentsAndOwnerAndHeatProvider publicServiceRenovation governmentOwnerAndUser commercialPublicRenovation ownerAndUser : Bool) : Bool :=
  (residentialRenovation && governmentsAndOwnerAndHeatProvider) || (publicServiceRenovation && governmentOwnerAndUser) || (commercialPublicRenovation && ownerAndUser)

theorem energyRetrofitCostAllocationBoundary :
    energyRetrofitCostAllocation true true true true true true = true ∧ energyRetrofitCostAllocation true false true false true false = false := by decide

example : energyRetrofitCostAllocation true true true true true true = true := by decide
example : energyRetrofitCostAllocation true false true false true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市建筑节约能源条例»
