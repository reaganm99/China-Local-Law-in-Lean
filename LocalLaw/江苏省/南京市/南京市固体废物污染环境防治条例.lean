import Std

/- 《南京市固体废物污染环境防治条例》
南京市人民代表大会常务委员会 · 索引公布日 2023-08-10，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
-/

namespace LocalLaw.«江苏省».«南京市».«南京市固体废物污染环境防治条例»

/- 原文
第三十一条　本市实行生活垃圾分类制度。生活垃圾应当按照可回收物、有害垃圾、厨余垃圾和其他垃圾进行分类投放、分类收集、分类运输、分类处理。从生活垃圾中分类并集中收集的有害垃圾，属于危险废物的，应当按照危险废物管理。
市、区人民政府和江北新区管理机构应当规范设置有害垃圾收集点和集中贮存点。
-/

/- 生活垃圾中分类并集中收集的危险废物。有害垃圾经分类并集中收集且属于危险废物时，适用危险废物管理。 -/
def hazardousWasteManagement (sortedHarmful centrallyCollected hazardousWaste : Bool) : Bool :=
  sortedHarmful && centrallyCollected && hazardousWaste

theorem collectedHazardousWasteManaged :
    hazardousWasteManagement true true true = true := by decide

example : hazardousWasteManagement true true false = false := by decide
example : hazardousWasteManagement true false true = false := by decide

/- 原文
第四十九条　产生、收集、贮存、利用、处置危险废物的单位应当建设符合规定和标准的危险废物贮存设施或者设置贮存场所，根据危险废物的种类和特性在贮存设施或者贮存场所内分类贮存。贮存设施中不相容的危险废物存放区域之间应当采用有效隔离措施进行分区。
-/

/- 危险废物贮存设施内的不相容废物存放区域。在贮存设施中，不相容危险废物的存放区域之间须采用有效隔离措施。 -/
def requiresEffectiveIsolation (inStorageFacility incompatible : Bool) : Bool :=
  inStorageFacility && incompatible

theorem incompatibleFacilityAreasRequireIsolation :
    requiresEffectiveIsolation true true = true := by decide

example : requiresEffectiveIsolation true false = false := by decide
example : requiresEffectiveIsolation false true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市固体废物污染环境防治条例»
