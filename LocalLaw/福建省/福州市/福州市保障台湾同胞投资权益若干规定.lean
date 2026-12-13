import Std

/- 《福州市保障台湾同胞投资权益若干规定》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612804c3b34663
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
-/

namespace LocalLaw.«福建省».«福州市».«福州市保障台湾同胞投资权益若干规定»

/- 原文
第九条　 
台湾同胞投资者及其聘用的台湾员工和子女、眷属在福州市购买商品房、租赁住房以及购物、住宿、就医、参观、旅行、通讯、安装私人付费住宅电话等付费标准与本市居民相同。
-/

/- 非医疗的列举付费事项。符合身份、地域及事项条件时适用本市居民付费标准 -/
inductive CoveredParty where
  | investor | hiredTaiwanEmployee | child | dependent | other
  deriving DecidableEq

inductive PaymentActivity where
  | homePurchase | homeRental | shopping | lodging | visit | travel
  | communications | paidResidentialTelephoneInstallation | other
  deriving DecidableEq

def residentRateApplies (party : CoveredParty) (inFuzhou : Bool)
    (activity : PaymentActivity) : Bool :=
  decide (party ≠ CoveredParty.other) && inFuzhou &&
    decide (activity ≠ PaymentActivity.other)

theorem residentRateForEligibleLocalTransaction (party : CoveredParty)
    (activity : PaymentActivity) (eligible : party ≠ CoveredParty.other)
    (listed : activity ≠ PaymentActivity.other) :
    residentRateApplies party true activity = true := by
  simp [residentRateApplies, eligible, listed]

example : residentRateApplies .hiredTaiwanEmployee true .homeRental = true := rfl
example : residentRateApplies .investor false .shopping = false := rfl
example : residentRateApplies .other true .travel = false := rfl

/- 原文
第十六条　 
涉及台湾同胞投资企业的行政、事业性收费，按《福建省行政事业性收费管理条例》执行。
-/

/- 涉及台湾同胞投资企业的行政、事业性收费。两类收费适用条文指定的福建省管理条例 -/
inductive FeeKind where
  | administrative | publicInstitution | other

def provincialFeeRegulationApplies (involvesTaiwanInvestedEnterprise : Bool)
    (kind : FeeKind) : Bool :=
  involvesTaiwanInvestedEnterprise && (match kind with
    | .administrative | .publicInstitution => true
    | .other => false)

theorem designatedRegulationForBothFeeKinds :
    provincialFeeRegulationApplies true .administrative = true ∧
      provincialFeeRegulationApplies true .publicInstitution = true := ⟨rfl, rfl⟩

example : provincialFeeRegulationApplies true .publicInstitution = true := rfl
example : provincialFeeRegulationApplies false .administrative = false := rfl
example : provincialFeeRegulationApplies true .other = false := rfl

end LocalLaw.«福建省».«福州市».«福州市保障台湾同胞投资权益若干规定»
