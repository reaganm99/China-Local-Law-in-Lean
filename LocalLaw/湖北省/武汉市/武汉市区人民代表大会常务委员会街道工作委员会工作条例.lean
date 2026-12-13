import Std

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
武汉市人民代表大会常务委员会 · 索引公布日 2019-03-19，施行日 2019-04-15
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市区人民代表大会常务委员会街道工作委员会工作条例»

/- 原文
第二条　人大街道工委是区人民代表大会常务委员会（以下简称区人大常委会）在街道的工作机构，在区人大常委会和街道党工委领导下开展工作，向区人大常委会和街道党工委报告工作。
-/

/- 报告工作对象。街道工委向区人大常委会和街道党工委报告工作。 -/
def streetCommitteeReporting (reportedToDistrict reportedToStreetParty : Bool) : Bool :=
  reportedToDistrict && reportedToStreetParty
theorem streetCommitteeReporting_criterion (reportedToDistrict reportedToStreetParty : Bool) :
    streetCommitteeReporting reportedToDistrict reportedToStreetParty = (reportedToDistrict && reportedToStreetParty) := rfl
example : streetCommitteeReporting true true = true := by decide
example : streetCommitteeReporting true false = false := by decide

/- 原文
第十一条　人大街道工委的工作受本辖区人大代表和人民群众的监督。
-/

/- 监督主体。街道工委工作受辖区人大代表和人民群众监督。 -/
def streetCommitteeSupervision (localDeputySupervision publicSupervision : Bool) : Bool :=
  localDeputySupervision && publicSupervision
theorem streetCommitteeSupervision_criterion (localDeputySupervision publicSupervision : Bool) :
    streetCommitteeSupervision localDeputySupervision publicSupervision = (localDeputySupervision && publicSupervision) := rfl
example : streetCommitteeSupervision true true = true := by decide
example : streetCommitteeSupervision true false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市区人民代表大会常务委员会街道工作委员会工作条例»
