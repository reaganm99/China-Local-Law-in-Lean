import Std

/- 《遂宁市城区机动车公共停车场管理条例》
遂宁市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
-/

namespace LocalLaw.«四川省».«遂宁市».«遂宁市城区机动车公共停车场管理条例»

/- 原文
第二条　遂宁市城镇开发边界内以及市、县（市、区）人民政府确定实行城市化管理区域内的机动车公共停车场的规划、建设、使用和管理活动，适用本条例。
公共交通、道路客（货）运、危险物品运输等车辆专用的停车场，以及仅供本单位、本住宅区等特定对象停放车辆的专用停车场（站、泊位）的规划、建设、使用和管理等活动不适用本条例。
-/

/- 停车场管理适用范围。仅覆盖城镇开发边界内或确定实行城市化管理的公共停车场，并排除专用停车场 -/
def dedicatedParkingExcludedRule (developmentBoundary urbanManagement publicParking dedicated : Bool) : Bool :=
  (developmentBoundary || urbanManagement) && publicParking && !dedicated

theorem dedicatedParkingExcluded (boundary urban publicParking : Bool) : dedicatedParkingExcludedRule boundary urban publicParking true = false := by
  simp [dedicatedParkingExcludedRule]

example : dedicatedParkingExcludedRule false true true false = true := by decide
example : dedicatedParkingExcludedRule true false true true = false := by decide

/- 原文
第九条　住房和城乡建设部门会同自然资源和规划、城管执法、公安机关交通管理等部门以及乡（镇）人民政府、街道办事处，可以在城市道路规划红线范围以外与建筑物、构筑物之间的开放式公共区域以及边角空地、高架桥下等场所设置临时公共停车场。
土地使用权人依法利用城市道路规划红线与建筑物、构筑物外缘之间共有或者独有的场地，或者待建土地、空闲厂区等设置临时公共停车场的，应当在设置前向所在地住房和城乡建设部门提出申请方案，由住房和城乡建设部门会同相关部门现场查勘并指导设置。
设置临时公共停车场不得违法占用绿化用地，不得占用消防通道或者妨碍消防设施使用，不得占用按照规划配建的专用设施用地，不得妨碍其他车辆、行人安全通行。
-/

/- 土地使用权人设置临时场地。土地使用权人依法利用场地设置临时公共停车场前，应向所在地住房城乡建设部门提出申请方案 -/
def temporaryParkingApplicationRule (filedBeforeSetup atLocalHousingAuthority : Bool) : Bool :=
  filedBeforeSetup && atLocalHousingAuthority

theorem temporaryParkingApplication (filedBeforeSetup atLocalHousingAuthority : Bool) : temporaryParkingApplicationRule filedBeforeSetup atLocalHousingAuthority = true ↔ filedBeforeSetup = true ∧ atLocalHousingAuthority = true := by
  cases filedBeforeSetup <;> cases atLocalHousingAuthority <;> decide

example : temporaryParkingApplicationRule true true = true := by decide
example : temporaryParkingApplicationRule true false = false := by decide

/- 原文
第十一条　新建、改建、扩建大中型商场、车站、公交场站、学校、医院、农贸市场以及其他客流集中的公共场所，应当在规划用地范围内设置下客区，用于机动车临时停放、限时驶离。
公安机关交通管理部门可以根据交通条件，在客流集中的公共场所周边道路施划用于上下乘客的临时停放车位，标明临时停放时长。
-/

/- 大中型等客流集中公共场所的建设。新改扩建所涵盖的客流集中场所须在规划用地内设置供临时停放、限时驶离的下客区 -/
def dropOffAreaRule (provided withinPlannedSite temporaryStops departureTimeLimit : Bool) : Bool :=
  provided && withinPlannedSite && temporaryStops && departureTimeLimit

theorem dropOffArea (provided withinPlannedSite temporaryStops departureTimeLimit : Bool) : dropOffAreaRule provided withinPlannedSite temporaryStops departureTimeLimit = true ↔ provided = true ∧ withinPlannedSite = true ∧ temporaryStops = true ∧ departureTimeLimit = true := by
  cases provided <;> cases withinPlannedSite <;> cases temporaryStops <;> cases departureTimeLimit <;> decide

example : dropOffAreaRule true true true true = true := by decide
example : dropOffAreaRule true true true false = false := by decide

end LocalLaw.«四川省».«遂宁市».«遂宁市城区机动车公共停车场管理条例»
