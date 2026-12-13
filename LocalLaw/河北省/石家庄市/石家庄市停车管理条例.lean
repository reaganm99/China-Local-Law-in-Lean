import Std

/- 《石家庄市停车管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-04-01，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市停车管理条例»

/- 原文
第十五条　在城市公共交通枢纽以及其他可以实现个人车辆与公共交通换乘的地段，应当规划建设停车设施，方便公众停车和换乘。
-/

/- 第十五条规划建设。城市公共交通枢纽和其他可以实现个人车辆与公共交通换乘的地段均须规划建设停车设施 -/
def satisfiesParkingPlanning (urbanTransitHub canTransfer hasPlannedConstruction : Bool) : Prop :=
  (urbanTransitHub = true ∨ canTransfer = true) → hasPlannedConstruction = true

theorem missingParkingExcludesTransferSites {hub transfer : Bool}
    (h : satisfiesParkingPlanning hub transfer false) :
    hub = false ∧ transfer = false := by
  constructor
  · cases hub with
    | false => rfl
    | true => exact (h (Or.inl rfl)).symm
  · cases transfer with
    | false => rfl
    | true => exact (h (Or.inr rfl)).symm

example : satisfiesParkingPlanning false true true := by
  unfold satisfiesParkingPlanning
  decide

example : ¬ satisfiesParkingPlanning true false false := by
  unfold satisfiesParkingPlanning
  decide

/- 原文
第二十八条　提供经营服务的停车设施应当给予车辆不少于二十分钟的免费停放时间；医院等医疗机构配建、内设或者增建的停车设施应当给予车辆不少于六十分钟的免费停放时间。
军车和正在执行公务的警车、消防车、救护车、工程抢险车等实行免费停放。
-/

/- 第二十八条首款免费时限。经营服务停车设施至少免费二十分钟，医疗机构配建、内设或增建设施至少免费六十分钟 -/
def satisfiesFreeParkingTime (operated medicalFacilityParking : Bool) (minutes : Nat) : Prop :=
  (operated = true → 20 ≤ minutes) ∧ (medicalFacilityParking = true → 60 ≤ minutes)

theorem twentyMinutesExcludesMedicalFacility {operated medical : Bool}
    (h : satisfiesFreeParkingTime operated medical 20) : medical = false := by
  cases medical with
  | false => rfl
  | true => exact False.elim ((by decide : ¬ 60 ≤ 20) (h.2 rfl))

example : satisfiesFreeParkingTime true false 20 := by
  unfold satisfiesFreeParkingTime
  decide

example : ¬ satisfiesFreeParkingTime true true 59 := by
  unfold satisfiesFreeParkingTime
  decide

end LocalLaw.«河北省».«石家庄市».«石家庄市停车管理条例»
