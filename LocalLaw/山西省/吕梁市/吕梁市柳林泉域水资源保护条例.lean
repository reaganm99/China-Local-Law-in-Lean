import Std

/- 《吕梁市柳林泉域水资源保护条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2017-01-24，施行日 2017-03-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市柳林泉域水资源保护条例»

/- 原文
第四条　柳林泉域水资源保护工作应当坚持统一规划、分级管理，水量与水质保护并重，合理开发与持续利用相协调的原则。
-/

/- 柳林泉域水资源保护工作的原则。以四项布尔条件分别表示统一规划、分级管理、水量与水质保护并重、合理开发与持续利用相协调。 -/
def protectionPrinciples (unifiedPlanning tieredManagement equalProtection coordinatedUse : Bool) : Bool :=
  unifiedPlanning && tieredManagement && equalProtection && coordinatedUse

theorem protectionPrinciplesRequireCoordination (coordinatedUse : Bool) :
    protectionPrinciples true true true coordinatedUse = coordinatedUse := by
  rfl

example : protectionPrinciples true true true true = true := by decide
example : protectionPrinciples true true true false = false := by decide

/- 原文
第二十条　取用孔隙、裂隙地下水或者地表水的，按有关规定应当报经县（区）水行政主管部门审批，领取取水许可证；取用岩溶地下水的，按有关规定应当报经市水行政主管部门审批，领取取水许可证。
-/

/- 柳林泉域水资源取水审批。按四类水源确定县区或市级水行政主管部门，同时核对是否已领取取水许可证。 -/
inductive WithdrawalSource where
  | poreGroundwater | fissureGroundwater | surfaceWater | karstGroundwater

inductive WaterAuthority where
  | countyOrDistrict | city
  deriving DecidableEq

def requiredWaterAuthority : WithdrawalSource → WaterAuthority
  | .karstGroundwater => .city
  | .poreGroundwater | .fissureGroundwater | .surfaceWater => .countyOrDistrict

def compliantWithdrawal (source : WithdrawalSource) (approvedBy : WaterAuthority)
    (hasPermit : Bool) : Bool :=
  decide (approvedBy = requiredWaterAuthority source) && hasPermit

theorem karstWithdrawalRequiresCityAndPermit (approvedBy : WaterAuthority) (hasPermit : Bool) :
    compliantWithdrawal .karstGroundwater approvedBy hasPermit = true ↔
      approvedBy = .city ∧ hasPermit = true := by
  cases approvedBy <;> cases hasPermit <;> decide

example : compliantWithdrawal .poreGroundwater .countyOrDistrict true = true := by decide
example : compliantWithdrawal .karstGroundwater .countyOrDistrict true = false := by decide
example : compliantWithdrawal .karstGroundwater .city false = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市柳林泉域水资源保护条例»
