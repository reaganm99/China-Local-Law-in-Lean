import Std

/- 《太原市晋祠保护条例》
太原市人民代表大会常务委员会 · 索引公布日 2017-12-04，施行日 2017-12-04
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
-/

namespace LocalLaw.«山西省».«太原市».«太原市晋祠保护条例»

/- 原文
第二条　晋祠保护区分为重点保护区和建设控制区。
重点保护区的范围是晋祠围墙内和以围墙为基线，向东、南、北方向各延伸50米，向西延伸至悬瓮山主峰的区域。
建设控制区的范围是从重点保护区外围向东延伸至晋夏公路，向南延伸至马房峪沙河，向北延伸明仙峪沙河，向西延伸至悬瓮山西麓。
-/

/- 东、南、北三向重点保护区边界。按距围墙向外的整数米数核对三向五十米边界，西向界线不在此模型内 -/
inductive BoundedDirection where
  | east | south | north

def WithinOuterBoundary (_direction : BoundedDirection) (distance : Nat) : Prop :=
  distance ≤ 50

theorem beyondOuterBoundary (direction : BoundedDirection) (distance : Nat)
    (h : 50 < distance) : ¬ WithinOuterBoundary direction distance := by
  unfold WithinOuterBoundary
  omega

example : WithinOuterBoundary .north 50 := by unfold WithinOuterBoundary; decide
example : ¬ WithinOuterBoundary .east 51 := by unfold WithinOuterBoundary; decide

/- 原文
第五条　晋祠保护、管理和维修经费的主要来源：
（一）国家、省人民政府和其他有关部门的专项拨款；
（二）市财政预算；
（三）国内外团体和个人的捐赠款。
-/

/- 保护、管理和维修经费的主要来源。核对所列专项拨款、市财政预算和境内外团体或个人捐赠三类经费 -/
inductive DonorOrigin where
  | domestic | foreign

inductive DonorKind where
  | organization | individual

inductive FundingSource where
  | specialAppropriation
  | municipalBudget
  | donation (origin : DonorOrigin) (kind : DonorKind)
  | other

def IsListedMainSource : FundingSource → Bool
  | .specialAppropriation | .municipalBudget | .donation _ _ => true
  | .other => false

theorem donationsFromBothOrigins (kind : DonorKind) :
    IsListedMainSource (.donation .domestic kind) = true ∧
    IsListedMainSource (.donation .foreign kind) = true := by
  exact ⟨rfl, rfl⟩

example : IsListedMainSource .municipalBudget = true := by decide
example : IsListedMainSource .other = false := by decide

end LocalLaw.«山西省».«太原市».«太原市晋祠保护条例»


/- 《太原市晋祠保护条例》
太原市人民代表大会常务委员会 · 索引公布日 2017-12-04，施行日 2017-12-04
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
-/

namespace LocalLaw.«山西省».«太原市».«太原市晋祠保护条例».Extra12

/- 原文
第十二条　禁止机动车辆驶入晋祠围墙内，执行消防、急救、抢险任务的车辆除外。
-/

/- 全文。机动车不得驶入晋祠围墙内，执行消防、急救、抢险任务除外。 -/
def jinsiVehicleBan12 (motorVehicle withinTempleWall firefighting emergencyMedical rescue : Bool) : Bool := motorVehicle && withinTempleWall && !(firefighting || emergencyMedical || rescue)
theorem jinsiVehicleBan12Positive : jinsiVehicleBan12 true true false false false = true := rfl
example : jinsiVehicleBan12 true true false false false = true := rfl
example : jinsiVehicleBan12 true true false false true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市晋祠保护条例».Extra12
