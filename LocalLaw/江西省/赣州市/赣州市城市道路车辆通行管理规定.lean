import Std

/- 《赣州市城市道路车辆通行管理规定》
赣州市人民代表大会常务委员会 · 索引公布日 2020-04-20，施行日 2020-04-20
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市城市道路车辆通行管理规定»

/- 原文
第三十三条　驾驶人违反道路通行规定，公安机关交通管理部门应当依据事实和相关法律法规予以处罚。违法行为轻微并及时纠正，没有造成危害后果的，可以免予处罚。
-/

/- 第二句免予处罚裁量条件。违法行为轻微、及时纠正且未造成危害后果时，可免予处罚 -/
def mayExemptUnderArticle33 (violated minor correctedPromptly harmful : Bool) : Bool :=
  violated && minor && correctedPromptly && !harmful

theorem harmfulViolationFailsExemption (violated minor corrected harmful : Bool)
    (h : harmful = true) :
    mayExemptUnderArticle33 violated minor corrected harmful = false := by
  simp [mayExemptUnderArticle33, h]

example : mayExemptUnderArticle33 true true true false = true := by decide
example : mayExemptUnderArticle33 true true true true = false := by decide

/- 原文
第三十四条　违反本规定第十一条规定，驾驶应当登记而未登记的电动自行车、残疾人机动轮椅车上道路行驶的，由公安机关交通管理部门处三十元罚款，并责令当事人限期补办相关手续。
-/

/- 应登记却未登记上道路行驶。应登记未登记的两类车辆上道路行驶时罚款三十元并责令限期补办 -/
def unregisteredVehicleMeasures (listedType required registered onRoad : Bool) : Option (Nat × Bool) :=
  if listedType && required && !registered && onRoad then some (30, true) else none

theorem unregisteredRoadUseGetsFineAndOrder (listedType required registered onRoad : Bool)
    (ht : listedType = true) (hq : required = true) (hr : registered = false) (ho : onRoad = true) :
    unregisteredVehicleMeasures listedType required registered onRoad = some (30, true) := by
  simp [unregisteredVehicleMeasures, ht, hq, hr, ho]

example : unregisteredVehicleMeasures true true false true = some (30, true) := by decide
example : unregisteredVehicleMeasures true true false false = none := by decide

/- 原文
第四十七条　违反本规定第三十条规定，驾驶人应当自行撤离现场而未撤离，造成交通堵塞的，由公安机关交通管理部门处二百元罚款。
-/

/- 未自行撤离事故现场造成堵塞。应自行撤离却未撤离并造成交通堵塞时，罚款二百元 -/
def failureToClearFine (mustClear didClear causedCongestion : Bool) : Option Nat :=
  if mustClear && !didClear && causedCongestion then some 200 else none

theorem blockedTrafficFine (mustClear didClear causedCongestion : Bool)
    (hm : mustClear = true) (hd : didClear = false) (hc : causedCongestion = true) :
    failureToClearFine mustClear didClear causedCongestion = some 200 := by
  simp [failureToClearFine, hm, hd, hc]

example : failureToClearFine true false true = some 200 := by decide
example : failureToClearFine true false false = none := by decide

end LocalLaw.«江西省».«赣州市».«赣州市城市道路车辆通行管理规定»


/- 《赣州市城市道路车辆通行管理规定》
赣州市人民代表大会常务委员会 · 索引公布日 2020-04-20，施行日 2020-04-20
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市城市道路车辆通行管理规定».Extra15

/- 原文
第十五条　公安机关交通管理部门发放非机动车牌证、临时通行标志，不收取任何费用。
-/

/- 公安机关交通管理部门发放非机动车牌证、临时通行标志。两类证件的发放均不得收取任何费用 -/
inductive NonmotorIssuance
  | registrationCredential | temporaryPassMark

def issuanceFeeComplies (_document : NonmotorIssuance) (fee : Nat) : Prop :=
  fee = 0

theorem issuanceFeeComplies_iff_zero (document : NonmotorIssuance) (fee : Nat) :
    issuanceFeeComplies document fee ↔ fee = 0 := Iff.rfl

example : issuanceFeeComplies .registrationCredential 0 := by
  unfold issuanceFeeComplies
  decide

example : ¬ issuanceFeeComplies .temporaryPassMark 1 := by
  unfold issuanceFeeComplies
  decide

end LocalLaw.«江西省».«赣州市».«赣州市城市道路车辆通行管理规定».Extra15
