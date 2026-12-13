import Std

/- 《淄博市公共场所禁止吸烟的规定》
淄博市人民代表大会常务委员会 · 索引公布日 1995-06-14
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市公共场所禁止吸烟的规定»

/- 原文
第三条　本行政区域内的地方国家机关、企业事业单位、社会团体以及其他组织，可以对其内部的会议室、图书室、非营业性娱乐场所等，设定为禁止吸烟的场所，并做好监督管理工作。
-/

/- 内部场所禁烟设定。本行政区域内的组织可以对其内部会议室等场所设定禁烟并做好监督管理。 -/
def mayDesignateInternalNoSmoking (localOrganization internalVenue : Bool) : Bool := localOrganization && internalVenue
theorem mayDesignateInternalNoSmokingConditions (localOrganization internalVenue : Bool) :
    mayDesignateInternalNoSmoking localOrganization internalVenue = (localOrganization && internalVenue) := rfl
example : mayDesignateInternalNoSmoking true true = true := by decide
example : mayDesignateInternalNoSmoking true false = false := by decide

/- 原文
第七条　在禁止吸烟场所内，被动吸烟者有权要求该场所内吸烟者停止吸烟。
被动吸烟者有权要求禁止吸烟场所的所在单位履行本规定的职责，并有权向市、区（县）卫生行政管理部门举报违反本规定的行为。
-/

/- 被动吸烟者的请求权。在禁烟场所内，被动吸烟者可以要求该场所内的吸烟者停止吸烟。 -/
def mayRequestSmokingStop (passiveSmoker insideNoSmokingVenue : Bool) : Bool := passiveSmoker && insideNoSmokingVenue
theorem mayRequestSmokingStopConditions (passiveSmoker insideNoSmokingVenue : Bool) :
    mayRequestSmokingStop passiveSmoker insideNoSmokingVenue = (passiveSmoker && insideNoSmokingVenue) := rfl
example : mayRequestSmokingStop true true = true := by decide
example : mayRequestSmokingStop true false = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市公共场所禁止吸烟的规定»
