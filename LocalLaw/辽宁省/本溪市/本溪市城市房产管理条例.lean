import Std

/- 《本溪市城市房产管理条例》
本溪市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285b56ea1aac
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市城市房产管理条例»

/- 原文
第二十二条　依据国家有关规定并符合下列条件的公有房屋使用权，经房屋产权单位同意，征求房产行政主管部门意见后，可以有偿转让：
（一）产权明晰；
（二）承租人有合法承租权；
（三）无房屋租赁纠纷；
（四）共同居住人无异议；
（五）不属于危险房屋或征收范围的房屋。
工企用房使用权转让后，承租人可以按照国家有关规定，经拍卖后购买房屋所有权。
有偿转让的公有房屋，同等条件下房屋的共用户（含共厨、共厕、共厅等）有优先受让权。
-/

/- 第一款，公有房屋使用权有偿转让。依国家规定并满足规定的房屋与承租条件，经产权单位同意、征求房产行政主管部门意见后，方可有偿转让 -/
structure PublicHousingTransfer where
  compliesWithNationalRules : Bool
  clearTitle : Bool
  lawfulTenancy : Bool
  tenancyDispute : Bool
  coResidentObjects : Bool
  dangerousBuilding : Bool
  inExpropriationArea : Bool
  ownerConsented : Bool
  housingAuthorityConsulted : Bool

def paidTransferAllowed (transfer : PublicHousingTransfer) : Bool :=
  transfer.compliesWithNationalRules && transfer.clearTitle && transfer.lawfulTenancy &&
    !transfer.tenancyDispute && !transfer.coResidentObjects && !transfer.dangerousBuilding &&
    !transfer.inExpropriationArea && transfer.ownerConsented && transfer.housingAuthorityConsulted

theorem dangerOrExpropriationBarsTransfer (transfer : PublicHousingTransfer)
    (barred : transfer.dangerousBuilding = true ∨ transfer.inExpropriationArea = true) :
    paidTransferAllowed transfer = false := by
  rcases barred with danger | expropriation
  · simp [paidTransferAllowed, danger]
  · simp [paidTransferAllowed, expropriation]

example : paidTransferAllowed ⟨true, true, true, false, false, false, false, true, true⟩ = true := by decide
example : paidTransferAllowed ⟨true, true, true, false, false, false, false, true, false⟩ = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市城市房产管理条例»


/- 《本溪市城市房产管理条例》
本溪市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285b56ea1aac
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市城市房产管理条例».Extra32

/- 原文
第三十二条　房屋所有权人、使用人应当在国家规定的范围内行使所有权、使用权，不得利用房屋从事可能危及公共利益和他人合法权益以及污染环境的行为，禁止在非专用房屋存放有毒、有害、易燃、易爆等危险品。
-/

/- 房屋权利行使与危险品禁止。房屋所有权人、使用人在国家规定范围内行使权利，避免危害公共利益他人权益或污染环境；危险品不得存于非专用房屋。 -/
def housingUseCompliance (withinNationalRules risksPublicInterestOrRights causesPollution
    storesDangerousGoods designatedHousing : Bool) : Bool :=
  withinNationalRules && !risksPublicInterestOrRights && !causesPollution &&
    (!storesDangerousGoods || designatedHousing)
theorem hazardousStorageForbiddenInOrdinaryHousing (withinNationalRules risksPublicInterestOrRights causesPollution : Bool) :
    housingUseCompliance withinNationalRules risksPublicInterestOrRights causesPollution true false = false := by
  simp [housingUseCompliance]
example : housingUseCompliance true false false true true = true := by decide
example : housingUseCompliance true false false true false = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市城市房产管理条例».Extra32
