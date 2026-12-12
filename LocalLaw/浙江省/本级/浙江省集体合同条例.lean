import Std

/- 《浙江省集体合同条例》
浙江省人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
-/

namespace LocalLaw.«浙江省».«本级».«浙江省集体合同条例»

/- 原文
第五条　依法签订的集体合同对用人单位和全体劳动者具有约束力。
用人单位与劳动者订立的劳动合同中的劳动条件和劳动报酬等标准，不得低于集体合同的规定。
劳动者一方与用人单位订立的集体合同中约定的劳动条件等标准不得低于国家和当地人民政府规定的最低标准，劳动报酬标准应当高于当地人民政府规定的最低标准。
-/

/- 第三款的最低标准。集体合同劳动条件须同时达到国家和当地最低标准，报酬须严格高于当地最低标准 -/
def collectiveStandardsMeetFloors (conditions nationalFloor localFloor wages localWageFloor : Nat) : Prop :=
  nationalFloor ≤ conditions ∧ localFloor ≤ conditions ∧ localWageFloor < wages

theorem collectiveStandardsRejectWageAtFloor (conditions nationalFloor localFloor floor : Nat) :
    ¬ collectiveStandardsMeetFloors conditions nationalFloor localFloor floor floor :=
  fun h => Nat.lt_irrefl floor h.2.2

example : collectiveStandardsMeetFloors 10 8 10 16 15 := by
  unfold collectiveStandardsMeetFloors
  decide

example : ¬ collectiveStandardsMeetFloors 10 11 10 16 15 := by
  unfold collectiveStandardsMeetFloors
  decide

/- 原文
第三十条　集体合同期限为一至三年。期满或者双方约定的终止条件出现，即行终止。
工资专项集体合同期限一般为一年，但工资集体协商的时间周期和次数可以根据用人单位和劳动者一方的实际情况确定。
集体合同期满前九十日内，任何一方均可向对方提出重新签订或者续订的要求。
-/

/- 第三款的续订请求时间窗。以正整数表示距期满的日数，重新签订或续订请求须在期满前九十日内 -/
def inRenewalRequestWindow (daysUntilExpiry : Nat) : Prop :=
  0 < daysUntilExpiry ∧ daysUntilExpiry ≤ 90

theorem renewalWindowBoundary :
    inRenewalRequestWindow 90 ∧ ¬ inRenewalRequestWindow 91 := by
  unfold inRenewalRequestWindow
  decide

example : inRenewalRequestWindow 1 := by
  unfold inRenewalRequestWindow
  decide

example : ¬ inRenewalRequestWindow 0 := by
  unfold inRenewalRequestWindow
  decide

end LocalLaw.«浙江省».«本级».«浙江省集体合同条例»
