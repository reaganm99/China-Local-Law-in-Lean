import Std

/- 《乌兰察布市治理货物运输车辆超限超载条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2025-12-10，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市治理货物运输车辆超限超载条例»

/- 原文
第七条　市、旗县级人民政府交通运输、公安、发展改革、工业和信息化、市场监督管理等有关部门应当依据有关规定将货物运输源头单位、货物运输经营者、货物运输车辆所有人、驾驶人等的违法超限超载行为纳入信用管理体系。
-/

/- 信用管理范围。对条文列举主体的违法超限或超载行为，有关部门依据有关规定纳入信用管理。 -/
def creditManagementCovered (listedParty unlawfulOverlimit unlawfulOverload : Bool) : Bool :=
  listedParty && (unlawfulOverlimit || unlawfulOverload)

theorem listedIllegalOverloadCovered (unlawfulOverlimit : Bool) :
    creditManagementCovered true unlawfulOverlimit true = true := by
  cases unlawfulOverlimit <;> decide

example : creditManagementCovered true true false = true := by decide
example : creditManagementCovered true false false = false := by decide
example : creditManagementCovered false true true = false := by decide

/- 原文
第十三条　货物运输经营者应当落实安全生产主体责任，遵守下列规定：
（一）对所属货物运输车辆驾驶人进行安全知识培训考核，提供检验合格的车辆开展运输经营活动；
（二）按照国家标准或者行业标准规定的车辆允许限值装载、配载货物；
（三）不得聘用未取得从业资格证的货物运输车辆驾驶人，不得指使、强令货物运输车辆驾驶人超限超载运输货物；
（四）发现货物运输源头单位不履行安全生产义务或者存在安全问题的，及时告知有关部门；
（五）对所属货物运输车辆装载及运行情况全过程监控；
（六）法律、法规规定的其他义务。
-/

/- 第（二）、（三）项。按适用标准的车辆允许限值装载、配载，且不得聘用未取得从业资格证的驾驶人或指使、强令其超限超载运输。 -/
def loadingAndDriverRequirements
    (load limit : Nat) (hiredUnqualified directedOrCompelled : Bool) : Bool :=
  decide (load ≤ limit) && !hiredUnqualified && !directedOrCompelled

theorem directingOrCompellingFails (load limit : Nat) (hiredUnqualified : Bool) :
    loadingAndDriverRequirements load limit hiredUnqualified true = false := by
  simp [loadingAndDriverRequirements]

example : loadingAndDriverRequirements 18 18 false false = true := by decide
example : loadingAndDriverRequirements 19 18 false false = false := by decide
example : loadingAndDriverRequirements 18 18 true false = false := by decide

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市治理货物运输车辆超限超载条例»
