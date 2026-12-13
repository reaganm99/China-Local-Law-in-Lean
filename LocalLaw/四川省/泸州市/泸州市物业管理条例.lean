import Std

/- 《泸州市物业管理条例》
泸州市人民代表大会常务委员会 · 索引公布日 2023-10-08，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市物业管理条例»

/- 原文
第六条　一个物业服务区域设立一个业主大会，并选举产生业主委员会。但是，只有一个业主的，或者业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
不能依法选举产生业主委员会的物业服务区域，专有部分面积占比百分之十以上的业主且人数占比百分之十以上的业主向街道办事处（乡镇人民政府）提出书面申请，街道办事处（乡镇人民政府）应当组建该物业服务区域的物业管理委员会。
应当由业主共同决定的事项，未经业主共同决定的，业主委员会或者物业管理委员会及其成员不得越权作出决定。越权作出侵害业主合法权益的决定无效。
-/

/- 第二款物业管理委员会组建。不能依法选出业主委员会时，两项占比均达到百分之十且向主管机关提交书面申请，触发组建义务。 -/
def propertyCommitteeRequired
    (cannotElect writtenApplicationToAuthority : Bool) (areaPercent ownerPercent : Nat) : Bool :=
  cannotElect && writtenApplicationToAuthority &&
    decide (10 ≤ areaPercent) && decide (10 ≤ ownerPercent)

theorem property_committee_at_threshold :
    propertyCommitteeRequired true true 10 10 = true := by decide

example : propertyCommitteeRequired true true 20 10 = true := by decide
example : propertyCommitteeRequired true true 9 20 = false := by decide
example : propertyCommitteeRequired true false 20 20 = false := by decide

end LocalLaw.«四川省».«泸州市».«泸州市物业管理条例»
