import Std

/- 《临汾市城市建筑垃圾管理条例》
临汾市人民代表大会常务委员会 · 索引公布日 2026-08-08，施行日 2026-08-08
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市城市建筑垃圾管理条例»

/- 原文
第二条　本市市区城市规划区内建筑垃圾的产生、贮存、运输、利用、消纳、处置及其监督管理活动，适用本条例。
-/

/- 空间与活动范围。建筑垃圾活动须发生在本市市区城市规划区内，并属于条文列举的活动 -/
inductive WasteActivity where
  | generation | storage | transport | reuse | absorption | disposal | supervision | other

def applies (inPlanningArea : Bool) (activity : WasteActivity) : Bool :=
  match activity with
  | .other => false
  | _ => inPlanningArea

theorem outsidePlanningArea (activity : WasteActivity) :
    applies false activity = false := by
  cases activity <;> rfl

example : applies true .reuse = true := rfl
example : applies true .other = false := rfl
example : applies false .reuse = false := rfl

/- 原文
第十二条　装修垃圾实行管理责任人制度。管理责任人按照下列规定确定：
（一）机关、团体、学校等单位实施装修的，本单位为装修垃圾管理责任人；
（二）住宅小区实行物业管理的，物业服务单位为装修垃圾管理责任人；实行自我管理的，业主委员会为装修垃圾管理责任人；无物业管理且未成立业主委员会的，由乡镇人民政府或者街道办事处确定装修垃圾管理责任人；
（三）经营场所、公共场所、居民自建房以及其他场所，经营单位、管理单位或者产权人为装修垃圾管理责任人。
-/

/- 住宅小区的装修垃圾管理责任。按物业管理、自我管理有业委会、无物业管理且无业委会三种情形确定责任 -/
inductive ResidentialManagement where
  | propertyService | selfManagedWithCommittee | noServiceOrCommittee

inductive ResponsibilityAssignment where
  | propertyServiceProvider | ownersCommittee | designatedByTownshipOrSubdistrict
  deriving DecidableEq

def residentialAssignment : ResidentialManagement → ResponsibilityAssignment
  | .propertyService => .propertyServiceProvider
  | .selfManagedWithCommittee => .ownersCommittee
  | .noServiceOrCommittee => .designatedByTownshipOrSubdistrict

theorem designationWithoutCommittee :
    residentialAssignment .noServiceOrCommittee = .designatedByTownshipOrSubdistrict := rfl

example : residentialAssignment .selfManagedWithCommittee = .ownersCommittee := rfl
example : residentialAssignment .propertyService ≠ .ownersCommittee := by decide

end LocalLaw.«山西省».«临汾市».«临汾市城市建筑垃圾管理条例»
