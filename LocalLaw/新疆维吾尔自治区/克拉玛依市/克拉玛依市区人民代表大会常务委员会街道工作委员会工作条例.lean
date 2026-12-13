import Std

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
克拉玛依市人民代表大会常务委员会 · 索引公布日 2025-11-10，施行日 2025-11-10
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
-/

namespace LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例»

/- 原文
第二十条　人大街道工委的工作受本辖区内的人大代表和人民群众的监督。
-/

/- 人大街道工委工作监督。本辖区的人大代表和人民群众均属于条文规定的监督主体 -/
def streetCommitteeSupervisor (inDistrict deputy memberOfPublic : Bool) : Bool :=
  inDistrict && (deputy || memberOfPublic)

theorem districtResidentsMaySupervise (deputy : Bool) :
    streetCommitteeSupervisor true deputy true = true := by
  cases deputy <;> rfl

example : streetCommitteeSupervisor true false true = true := rfl
example : streetCommitteeSupervisor false true true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例»
