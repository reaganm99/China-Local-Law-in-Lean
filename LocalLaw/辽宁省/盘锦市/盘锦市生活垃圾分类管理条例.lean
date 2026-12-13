import Std

/- 《盘锦市生活垃圾分类管理条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2021-04-16，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市生活垃圾分类管理条例»

/- 原文
第十五条　生活垃圾收集容器归集点不具备收集运输车辆通行和装载作业条件的，街道办事处（镇人民政府）应当组织生活垃圾分类管理责任人和收集运输单位协商确定归集点。
归集点确需临时设置在城市道路两侧的，街道办事处（镇人民政府）可以根据需要，向公安机关交通管理部门申请收集运输车辆专用停车泊位。
-/

/- 生活垃圾收集容器归集点。缺乏车辆通行或装载条件时，由街道办事处或镇人民政府组织责任人与收运单位协商归集点。确需临时设置在城市道路两侧且有泊位需求时，可向公安机关交通管理部门提出申请。 -/
def consultationRequired (vehicleAccess loadingPossible : Bool) : Bool :=
  !(vehicleAccess && loadingPossible)

def mayApplyForParking (necessaryTemporaryRoadsidePoint parkingNeeded : Bool) : Bool :=
  necessaryTemporaryRoadsidePoint && parkingNeeded

theorem lackOfLoadingRequiresConsultation (vehicleAccess : Bool) :
    consultationRequired vehicleAccess false = true := by
  cases vehicleAccess <;> decide

example : consultationRequired true false = true := by decide
example : consultationRequired true true = false := by decide
example : mayApplyForParking true true = true := by decide
example : mayApplyForParking true false = false := by decide

/- 原文
第二十一条　生活垃圾处置单位应当按照国家有关规定取得城市生活垃圾经营性处置服务许可证，并遵守下列规定：
（一）按规定接收、分类处置生活垃圾；
（二）建立生活垃圾管理台账，如实记录生活垃圾来源、种类、数量等情况，并及时向市、县（区）住房和城乡建设行政主管部门报送；
（三）将在线监测系统信息传送至生活垃圾分类管理信息平台；
（四）经过处置产生的肥料、炉渣等，应当进行资源化利用；
（五）其他有关法律法规和行业规范、操作规程等规定。
-/

/- 生活垃圾处置单位的许可证和台账报送。本模型核对经营性处置服务许可证、如实记录来源种类数量和向住房城乡建设主管部门及时报送。 -/
def meetsLicenseAndRecordChecks (licensed truthfulSource truthfulType truthfulQuantity
    timelySubmissionToHousingAuthority : Bool) : Bool :=
  licensed && truthfulSource && truthfulType && truthfulQuantity &&
    timelySubmissionToHousingAuthority

theorem lateSubmissionFailsRecordChecks (licensed truthfulSource truthfulType
    truthfulQuantity : Bool) :
    meetsLicenseAndRecordChecks licensed truthfulSource truthfulType truthfulQuantity false =
      false := by
  cases licensed <;> cases truthfulSource <;> cases truthfulType <;>
    cases truthfulQuantity <;> decide

example : meetsLicenseAndRecordChecks true true true true true = true := by decide
example : meetsLicenseAndRecordChecks true true true false true = false := by decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市生活垃圾分类管理条例»
