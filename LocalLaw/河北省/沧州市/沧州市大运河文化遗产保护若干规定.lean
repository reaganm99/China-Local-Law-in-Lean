import Std

/- 《沧州市大运河文化遗产保护若干规定》
沧州市人民代表大会常务委员会 · 索引公布日 2022-06-02，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市大运河文化遗产保护若干规定»

/- 原文
第六条　市大运河文化带建设主管部门按照本规定和市人民政府的授权，具体负责统筹协调沧州大运河文化保护传承利用工作，组织推进大运河文化带建设。
大运河沿线县（市、区）人民政府应当确定本辖区内的大运河文化带建设主管部门，具体负责综合协调和组织推进大运河文化带建设相关工作。
-/

/- 第二款沿线县级大运河文化带建设主管部门。沿线县级人民政府须确定辖区主管部门，主管部门具体负责综合协调和组织推进建设。 -/
def CountyAgencyArrangement (alongCanal designated coordinates advances : Bool) : Prop :=
  alongCanal = true → designated = true ∧ coordinates = true ∧ advances = true

theorem countyAgencyMustHandleBothFunctions
    (coordinates advances : Bool) :
    CountyAgencyArrangement true true coordinates advances ↔
      coordinates = true ∧ advances = true := by
  simp [CountyAgencyArrangement]

example : CountyAgencyArrangement true true true true := by
  simp [CountyAgencyArrangement]

example : ¬ CountyAgencyArrangement true true true false := by
  simp [CountyAgencyArrangement]

/- 原文
第十九条　在大运河文化遗产保护范围内，除依法开展下列工程建设外，不得进行其他建设：
（一）大运河文化遗产保护和展示、历史文化街区整治、景观维护、环境整治工程；
（二）防洪排涝、清淤疏浚、堤顶道路、水利工程设施的维护，水文水质监测设施、气象监测设施工程；
（三）航道和码头设施、跨河桥梁和隧道、水上交通安全设施工程，管线设施工程；
（四）居民住宅修缮。
-/

/- 保护范围内的建设限制及第（四）项。保护范围内原则上禁止建设，依法进行的居民住宅修缮属于列明例外。 -/
def ProtectedAreaConstructionBar
    (inProtectedArea coveredByFirstThree residentialRepair lawful : Bool) : Prop :=
  inProtectedArea = true ∧
    ¬ ((coveredByFirstThree = true ∨ residentialRepair = true) ∧ lawful = true)

theorem homeRepairExceptionRequiresLawfulWork (residentialRepair lawful : Bool) :
    ProtectedAreaConstructionBar true false residentialRepair lawful ↔
      ¬ (residentialRepair = true ∧ lawful = true) := by
  simp [ProtectedAreaConstructionBar]

example : ProtectedAreaConstructionBar true false true false := by
  simp [ProtectedAreaConstructionBar]

example : ¬ ProtectedAreaConstructionBar true false true true := by
  simp [ProtectedAreaConstructionBar]

end LocalLaw.«河北省».«沧州市».«沧州市大运河文化遗产保护若干规定»
