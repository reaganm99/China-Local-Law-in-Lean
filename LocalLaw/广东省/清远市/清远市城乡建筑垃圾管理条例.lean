import Std

/- 《清远市城乡建筑垃圾管理条例》
清远市人民代表大会常务委员会 · 索引公布日 2024-12-17，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
-/

namespace LocalLaw.«广东省».«清远市».«清远市城乡建筑垃圾管理条例»

/- 原文
第十条　拆除工程的施工单位应当配备施工现场建筑垃圾管理人员，采取污染防治措施，按照下列规定加强施工现场管理：
（一）分类收集、堆放建筑垃圾；
（二）对可以回收利用的建筑垃圾落实回收利用措施；
（三）及时清运各类垃圾，不能及时清运的，采取防尘、防渗、防滑坡等措施；
（四）拆除工程完成后及时将建筑垃圾清运完毕；
（五）法律、法规规定的其他要求。
拆除化工、金属冶炼、农药、电镀和危险化学品生产、储存、使用等企业的建筑物、构筑物，应当严格按照法律、行政法规、本省省级地方性法规的有关规定执行。
-/

/- 拆除工程现场人员配置和分类收集堆放。拆除工程施工单位须配备现场建筑垃圾管理人员并分类收集、堆放建筑垃圾。 -/
def siteStaffingAndSorting (staffAssigned sortedCollection sortedStorage : Bool) : Bool :=
  staffAssigned && sortedCollection && sortedStorage

theorem sortingDoesNotReplaceStaffing :
    siteStaffingAndSorting false true true = false := by decide

example : siteStaffingAndSorting true true true = true := by decide
example : siteStaffingAndSorting true true false = false := by decide

end LocalLaw.«广东省».«清远市».«清远市城乡建筑垃圾管理条例»
