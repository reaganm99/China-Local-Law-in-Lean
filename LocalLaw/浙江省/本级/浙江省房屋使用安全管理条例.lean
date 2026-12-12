import Std

/- 《浙江省房屋使用安全管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
-/

namespace LocalLaw.«浙江省».«本级».«浙江省房屋使用安全管理条例»

/- 原文
第七条　房屋使用安全责任人承担下列房屋使用安全责任：
（一）按照房屋设计用途或者有关部门依法批准改变的用途合理使用房屋；
（二）按照规定要求对房屋进行安全检查和修缮、维护，及时排除安全隐患和对危险房屋采取维修加固、拆除等解危措施；
（三）房屋装修活动符合本条例的规定；
（四）依法委托房屋安全鉴定；
（五）配合政府及有关部门组织实施的房屋安全隐患排查、危险房屋治理与应急处置；
（六）按照规定进行白蚁防治；
（七）法律、法规规定的其他责任。
建筑物共有部分的安全检查和修缮、维护，建筑区划实行委托管理的，由受委托的物业服务企业或者其他管理单位按照约定实施，并建立相应的管理档案；实行自我管理的，由房屋使用安全责任人共同承担。
-/

/- 共有部分检查和修缮维护。委托管理由受托物业服务企业或其他管理单位按约实施并建档，自我管理由房屋使用安全责任人共同承担 -/
inductive BuildingManagement where
  | entrusted
  | selfManaged

inductive CommonAreaDuty where
  | carryOutAsAgreed
  | keepManagementRecords
  | safetyHoldersActTogether
  deriving DecidableEq

def commonAreaDuties : BuildingManagement → List CommonAreaDuty
  | .entrusted => [.carryOutAsAgreed, .keepManagementRecords]
  | .selfManaged => [.safetyHoldersActTogether]

theorem commonAreaDutiesByManagement :
    (CommonAreaDuty.carryOutAsAgreed ∈ commonAreaDuties .entrusted ∧
      CommonAreaDuty.keepManagementRecords ∈ commonAreaDuties .entrusted) ∧
    commonAreaDuties .selfManaged = [.safetyHoldersActTogether] := by decide

example : CommonAreaDuty.safetyHoldersActTogether ∈ commonAreaDuties .selfManaged := by decide
example : CommonAreaDuty.keepManagementRecords ∉ commonAreaDuties .selfManaged := by decide

/- 原文
第二十三条　对危险房屋实施拆除的，房屋所有权人应当委托具有相应资质的施工单位实施拆除。
未列入征收范围的危险房屋拆除后，原房屋所有权人按照原房屋用途申请重建，且重建不突破原有建筑基底、建筑高度和建筑面积，不减少相邻住宅房屋原有日照时间的，自然资源主管部门应当依法核发建设工程规划许可证或者乡村建设规划许可证。
原房屋所有权人申请领取建设工程规划许可证或者乡村建设规划许可证时，应当提交原土地使用权证或者使用土地的有关证明文件、建设工程设计方案或者农村住宅设计图件等材料。
-/

/- 危险房屋拆除后重建的规划许可。原所有权人为未纳入征收的已拆除危险房屋按原用途申请，基底、高度和面积均不突破原有尺度，且不减少相邻住宅原有日照时间 -/
def meetsRebuildingConditions
    (demolishedDangerousHouse inExpropriation originalOwner sameUse : Bool)
    (oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight : Nat) : Prop :=
  demolishedDangerousHouse = true ∧ inExpropriation = false ∧
    originalOwner = true ∧ sameUse = true ∧
    newFootprint ≤ oldFootprint ∧ newHeight ≤ oldHeight ∧ newArea ≤ oldArea ∧
    oldSunlight ≤ newSunlight

theorem shorterSunlightDefeatsRebuildingConditions
    (oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight : Nat)
    (shorter : newSunlight < oldSunlight) :
    ¬ meetsRebuildingConditions true false true true
      oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight := by
  intro conditions
  exact (Nat.not_le_of_gt shorter) conditions.2.2.2.2.2.2.2

example : meetsRebuildingConditions true false true true 20 20 8 8 50 50 120 120 := by
  unfold meetsRebuildingConditions
  decide
example : ¬ meetsRebuildingConditions true false true true 20 20 8 8 50 51 120 120 := by
  unfold meetsRebuildingConditions
  decide

end LocalLaw.«浙江省».«本级».«浙江省房屋使用安全管理条例»
