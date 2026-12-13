import Std

/- 《成都市《中华人民共和国渔业法》实施办法》
成都市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
-/

namespace LocalLaw.«四川省».«成都市».«成都市《中华人民共和国渔业法》实施办法»

/- 原文
第十七条　市和区（市）县渔业行政主管部门所属的水生动物防疫检疫机构负责水生动物的防疫、检疫工作，防止疾病的侵害和传播。
-/

/- 水生动物防疫检疫的行政职责。由市区市县渔业主管部门所属机构负责防疫检疫 -/
def aquaticAnimalAgencyAuthority (affiliatedToMunicipalOrCountyFisheryAuthority aquaticAnimal preventionResponsibility quarantineResponsibility : Bool) : Bool :=
  affiliatedToMunicipalOrCountyFisheryAuthority && aquaticAnimal && (preventionResponsibility || quarantineResponsibility)

theorem aquaticAnimalAgencyAuthorityBoundary :
    aquaticAnimalAgencyAuthority true true true true = true ∧ aquaticAnimalAgencyAuthority true false true true = false := by decide

example : aquaticAnimalAgencyAuthority true true true true = true := by decide
example : aquaticAnimalAgencyAuthority true false true true = false := by decide

end LocalLaw.«四川省».«成都市».«成都市《中华人民共和国渔业法》实施办法»
