import Std

/- 《临汾市城市生活垃圾分类管理条例》
临汾市人民代表大会常务委员会 · 索引公布日 2026-04-20，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市城市生活垃圾分类管理条例»

/- 原文
第十三条　管理责任人应当履行下列管理责任：
（一）建立城市生活垃圾分类投放日常管理制度，并公告生活垃圾的投放时间、地点、方式以及管理责任人信息等；
（二）开展城市生活垃圾分类知识宣传、开展实操培训，引导督促单位、家庭和个人实施生活垃圾分类；
（三）按照分类目录、分类指引，设置城市生活垃圾分类投放点和收集容器，并进行卫生清洁和消毒，保障正常使用；
（四）将分类投放的城市生活垃圾交由具备条件的单位分类收集、运输，并与其签订生活垃圾收集运输服务合同；
（五）建立城市生活垃圾管理台账，记录责任范围内产生的生活垃圾种类、数量以及运输单位等信息；
（六）对不符合分类投放标准的，应当劝告投放人按照规定重新分拣后再行投放，拒不改正的，向所在地的县（市、区）人民政府环境卫生主管部门报告；
（七）制止将已经分类投放的城市生活垃圾进行混合的行为；
（八）法律、法规规定的其他管理责任。
-/

/- 第六项。投放不符合分类标准时应劝告重新分拣，拒不改正时还应向所在地主管部门报告 -/
def sortingAdviceRequired (conforms : Bool) : Bool := !conforms

def sortingReportRequired (conforms refusesCorrection : Bool) : Bool :=
  !conforms && refusesCorrection

theorem adviceAndReportOnRefusal :
    sortingAdviceRequired false = true ∧ sortingReportRequired false true = true := by
  decide

example : sortingReportRequired false false = false := by decide
example : sortingAdviceRequired true = false := by decide

/- 原文
第十五条　对已经分类的城市生活垃圾，按照下列规定进行分类收集、运输：
（一）对可回收物实行预约或者定期收集，运输至可回收物分拣中心或者再生资源回收经营者；
（二）对厨余垃圾实行每日定时定点收集，运输至处理场所；
（三）对有害垃圾实行预约或者定期收集，运输至依法设置的暂存点；
（四）对其他垃圾实行每日定时定点收集，运输至转运站或者处理场所；
（五）对大件垃圾、废弃电器电子产品等特殊垃圾，设置专门的收集点或者提供预约清运服务。
-/

/- 第一项。已分类可回收物须采用预约或定期收集，并运往分拣中心或再生资源回收经营者 -/
def recyclableCollectionComplies
    (byAppointment periodically toSortingCenter toRecyclingOperator : Bool) : Bool :=
  (byAppointment || periodically) && (toSortingCenter || toRecyclingOperator)

theorem recyclableRoutesAccepted :
    recyclableCollectionComplies true false false true = true ∧
    recyclableCollectionComplies false true true false = true := by
  decide

example : recyclableCollectionComplies false true false false = false := by decide
example : recyclableCollectionComplies false false true false = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市城市生活垃圾分类管理条例»


/- 《临汾市城市生活垃圾分类管理条例》
临汾市人民代表大会常务委员会 · 索引公布日 2026-04-20，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市城市生活垃圾分类管理条例».Extra8

/- 原文
第八条　城市生活垃圾按照可回收物、厨余垃圾、有害垃圾和其他垃圾进行分类。
-/

/- 生活垃圾分类。城市生活垃圾分可回收物、厨余垃圾、有害垃圾、其他垃圾四类。 -/
inductive WasteCategory where
  | recyclable | kitchenWaste | hazardousWaste | other
  deriving DecidableEq

def categoryList : List WasteCategory :=
  [.recyclable, .kitchenWaste, .hazardousWaste, .other]

theorem classificationHasFourListedCategories (category : WasteCategory) :
    category ∈ categoryList ∧ categoryList.length = 4 := by
  cases category <;> decide

example : WasteCategory.hazardousWaste ∈ categoryList := by decide
example : categoryList.length ≠ 5 := by decide

end LocalLaw.«山西省».«临汾市».«临汾市城市生活垃圾分类管理条例».Extra8
