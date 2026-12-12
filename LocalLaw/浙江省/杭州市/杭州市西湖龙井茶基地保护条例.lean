import Std

/- 《杭州市西湖龙井茶基地保护条例》
杭州市人民代表大会常务委员会 · 索引公布日 2010-12-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市西湖龙井茶基地保护条例»

/- 原文
第九条　符合本条例第八条　规定征收西湖龙井茶基地的，必须在规划定点前征求市农业行政主管部门意见，一级保护区还应征求杭州西湖风景名胜区管理委员会意见，二级保护区征求西湖区人民政府意见，并报市人民政府审查同意后，依法办理有关报批手续。
-/

/- 茶基地征收的前置程序。在征收符合第八条的前提下，核查规划定点前征求市农业主管部门与对应保护区机关意见，以及报批前取得市人民政府审查同意 -/
inductive TeaZone where
  | first
  | second

structure RequisitionProcedure where
  zone : TeaZone
  agricultureConsultedBeforeSiting : Bool
  scenicCommitteeConsultedBeforeSiting : Bool
  districtConsultedBeforeSiting : Bool
  cityApprovedBeforeFiling : Bool

def requisitionProcedureSatisfied (x : RequisitionProcedure) : Bool :=
  let zoneConsulted := match x.zone with
    | .first => x.scenicCommitteeConsultedBeforeSiting
    | .second => x.districtConsultedBeforeSiting
  x.agricultureConsultedBeforeSiting && zoneConsulted && x.cityApprovedBeforeFiling

theorem districtOpinionCannotReplaceScenicCommittee
    (agriculture district city : Bool) :
    requisitionProcedureSatisfied ⟨.first, agriculture, false, district, city⟩ = false := by
  simp [requisitionProcedureSatisfied]

example : requisitionProcedureSatisfied ⟨.second, true, false, true, true⟩ = true := by decide
example : requisitionProcedureSatisfied ⟨.first, true, false, true, true⟩ = false := by decide

/- 原文
第十条　征收西湖龙井茶基地和西湖龙井茶后备基地，用于非农业建设的，用地单位必须缴纳每亩不少于三万元的西湖龙井茶基地保护费，具体标准由市人民政府确定。
西湖龙井茶基地保护费由市人民政府委托市土地行政主管部门统一收取，全额上交市财政，实行财政专户管理，专款用于西湖龙井茶基地的保护和建设。
-/

/- 非农业建设征收茶基地的保护费下限。征收茶基地或后备基地用于非农业建设时，按每亩三万元核查法定最低额 -/
inductive RequisitionLand where
  | teaBase
  | reserveBase
  | other

def protectionFeeApplies (land : RequisitionLand) (nonAgricultural : Bool) : Bool :=
  match land with
  | .teaBase | .reserveBase => nonAgricultural
  | .other => false

def meetsStatutoryFeeFloor (land : RequisitionLand)
    (nonAgricultural : Bool) (yuanPerMu : Nat) : Bool :=
  !protectionFeeApplies land nonAgricultural || decide (30000 ≤ yuanPerMu)

theorem belowStatutoryFloorFails (land : RequisitionLand)
    (yuanPerMu : Nat) (hApplies : protectionFeeApplies land true = true)
    (hBelow : yuanPerMu < 30000) :
    meetsStatutoryFeeFloor land true yuanPerMu = false := by
  simp [meetsStatutoryFeeFloor, hApplies, Nat.not_le_of_lt hBelow]

example : meetsStatutoryFeeFloor .reserveBase true 30000 = true := by decide
example : meetsStatutoryFeeFloor .teaBase true 29999 = false := by decide
example : meetsStatutoryFeeFloor .teaBase false 0 = true := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市西湖龙井茶基地保护条例»
