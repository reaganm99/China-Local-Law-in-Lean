import Std

/- 《德阳市海绵城市建设管理条例》
德阳市人民代表大会常务委员会 · 索引公布日 2023-04-04，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
-/

namespace LocalLaw.«四川省».«德阳市».«德阳市海绵城市建设管理条例»

/- 原文
第二十五条　建设、设计、施工图审查、施工、监理、工程质量检测、运营维护等单位有违反本条例规定行为的，依照《中华人民共和国城乡规划法》《中华人民共和国建筑法》《中华人民共和国防洪法》和国务院《建设工程质量管理条例》等法律法规的规定追究法律责任，并由住房城乡建设主管部门依照国家规定记入建筑市场信用监管系统。
-/

/- 建筑市场信用监管系统记载。条例所列单位有违反条例规定的行为，由住房城乡建设主管部门依国家规定记入建筑市场信用监管系统。 -/
def recordConstructionCreditViolation (coveredEntity violatesOrdinance : Bool) : Bool :=
  coveredEntity && violatesOrdinance

theorem recordConstructionCreditViolation_iff (coveredEntity violatesOrdinance : Bool) :
    recordConstructionCreditViolation coveredEntity violatesOrdinance = true ↔ coveredEntity = true ∧ violatesOrdinance = true := by
  simp [recordConstructionCreditViolation, Bool.and_eq_true]

example : recordConstructionCreditViolation true true = true := by decide
example : recordConstructionCreditViolation true false = false := by decide

/- 原文
第二十七条　本条例相关用语的含义：
（一）雨水年径流总量控制率，是指通过自然与人工强化的渗透、蓄滞、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
（二）海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
1.透水铺装、绿地屋顶、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等蓄滞渗透设施；
2.湿塘、蓄水池、雨水罐等集蓄利用设施；
3.调节塘、调节池等调节设施；
4.植草沟、渗管、渗渠等转输设施；
5.植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地等净化设施。
（三）非常规水资源，是指除地表水、地下水资源以外，雨水、再生水等经过处理后可以再生利用的水源。
-/

/- 非常规水资源定义。非常规水资源是指地表水和地下水资源以外、经过处理后可以再生利用的水源。 -/
def unconventionalWater (surface groundwater reusableAfterTreatment : Bool) : Bool :=
  !surface && !groundwater && reusableAfterTreatment

theorem unconventionalWater_iff (surface groundwater reusableAfterTreatment : Bool) :
    unconventionalWater surface groundwater reusableAfterTreatment = true ↔
      surface = false ∧ groundwater = false ∧ reusableAfterTreatment = true := by
  cases surface <;> cases groundwater <;> cases reusableAfterTreatment <;> decide

example : unconventionalWater false false true = true := by decide
example : unconventionalWater false true true = false := by decide

end LocalLaw.«四川省».«德阳市».«德阳市海绵城市建设管理条例»
