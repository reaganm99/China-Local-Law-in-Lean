import Std

/- 《承德市快递市场管理条例》
承德市人民代表大会常务委员会 · 索引公布日 2025-08-05，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
-/

namespace LocalLaw.«河北省».«承德市».«承德市快递市场管理条例»

/- 原文
第八条　公安、交通运输等有关部门和邮政管理机构依法保障快递服务车辆通行和临时停靠的权利，并加强快递服务车辆统一编号和标识管理。
机关、学校和企事业单位的办公场所，以及商业楼宇、住宅区、工业区等封闭管理场所的管理单位，应当为快递从业人员提供临时停车、派送等便利。
-/

/- 封闭管理场所的快递临时停车和派送便利。封闭管理场所的管理单位应当为快递从业人员提供临时停车和派送便利。 -/
def courierFacilitiesRequired (closedSite siteManager courier : Bool) : Bool :=
  closedSite && siteManager && courier

def listedCourierFacilitiesProvided (temporaryParking delivery : Bool) : Bool :=
  temporaryParking && delivery

theorem closed_site_both_facilities (temporaryParking delivery : Bool)
    (provided : listedCourierFacilitiesProvided temporaryParking delivery = true) :
    temporaryParking = true ∧ delivery = true := by
  cases temporaryParking <;> cases delivery <;> simp_all [listedCourierFacilitiesProvided]

example : courierFacilitiesRequired true true true = true := by decide
example : courierFacilitiesRequired true false true = false := by decide
example : listedCourierFacilitiesProvided true false = false := by decide

/- 原文
第十二条　任何单位或者个人不得利用信件、包裹、印刷品以及其他寄递物品（以下统称快件）从事危害国家安全、社会公共利益或者他人合法权益的活动。
除有关部门依照法律对快件进行检查外，任何单位或者个人不得非法检查他人快件。任何单位或者个人不得私自开拆、隐匿、毁弃、倒卖他人快件。
-/

/- 他人快件检查的隐私保护。就本条的他人快件检查而言，例外限于有关部门依照法律检查。 -/
def parcelInspectionProhibited (othersParcel competentDepartment lawfulInspection : Bool) : Bool :=
  othersParcel && !(competentDepartment && lawfulInspection)

theorem department_status_alone_insufficient (competentDepartment : Bool) :
    parcelInspectionProhibited true competentDepartment false = true := by
  cases competentDepartment <;> decide

example : parcelInspectionProhibited true true true = false := by decide
example : parcelInspectionProhibited true false true = true := by decide

end LocalLaw.«河北省».«承德市».«承德市快递市场管理条例»
