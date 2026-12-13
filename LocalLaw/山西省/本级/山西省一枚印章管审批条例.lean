import Std

/- 《山西省一枚印章管审批条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
-/

namespace LocalLaw.«山西省».«本级».«山西省一枚印章管审批条例»

/- 原文
第六条　省人民政府制定集中划转审批事项基本目录，适时更新，并向社会公布。
设区的市、县（市、区）人民政府按照基本目录开展行政审批事项划转工作，也可以结合实际，划转基本目录以外的行政审批事项，并向社会公布。
-/

/- 地方政府增列划转事项。设区的市和县级政府可结合实际划转基本目录之外的行政审批事项，并向社会公布 -/
def extraTransferConditions (withinLocalScope outsideBasicCatalog fitsLocalNeeds published : Bool) : Prop :=
  withinLocalScope = true ∧ outsideBasicCatalog = true ∧ fitsLocalNeeds = true ∧ published = true

theorem extraTransfer_requiresPublication {withinLocalScope outsideBasicCatalog fitsLocalNeeds published : Bool}
    (eligible : extraTransferConditions withinLocalScope outsideBasicCatalog fitsLocalNeeds published) :
    published = true :=
  eligible.2.2.2

example : extraTransferConditions true true true true := by
  unfold extraTransferConditions
  decide

example : ¬ extraTransferConditions true true true false := by
  unfold extraTransferConditions
  decide

/- 原文
第十四条　省人民政府行政审批服务管理部门负责建设全省电子证照管理系统、电子印章系统，并与国家政务服务平台电子证照系统、电子印章系统进行对接。
电子证照和加盖电子印章的电子材料可以作为办理行政审批事项的依据，法律、行政法规另有规定的除外。
-/

/- 电子材料作为审批依据。电子证照或者加盖电子印章的电子材料可以作为依据，法律或行政法规另有规定的情形除外 -/
def generalElectronicBasis (electronicCredential electronicallySealed statutoryException : Bool) : Bool :=
  (electronicCredential || electronicallySealed) && !statutoryException

theorem electronicMaterial_exceptionOverrides (electronicCredential electronicallySealed : Bool) :
    generalElectronicBasis electronicCredential electronicallySealed true = false := by
  simp [generalElectronicBasis]

example : generalElectronicBasis false true false = true := by decide
example : generalElectronicBasis true false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省一枚印章管审批条例»
