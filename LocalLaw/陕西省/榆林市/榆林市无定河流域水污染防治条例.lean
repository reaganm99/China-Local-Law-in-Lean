import Std

/- 《榆林市无定河流域水污染防治条例》
榆林市人民代表大会常务委员会 · 索引公布日 2026-08-01，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
-/

namespace LocalLaw.«陕西省».«榆林市».«榆林市无定河流域水污染防治条例»

/- 原文
第三条　无定河流域水污染防治坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
-/

/- 第三条公众参与和损害担责。防治工作遵循公众参与和损害担责原则。 -/
def meetsParticipationAndResponsibility (participation responsibility : Bool) : Bool :=
  participation && responsibility
theorem participation_required (p r : Bool)
    (h : meetsParticipationAndResponsibility p r = true) : p = true := by
  cases p <;> cases r <;> simp_all [meetsParticipationAndResponsibility]
example : meetsParticipationAndResponsibility true true = true := rfl
example : meetsParticipationAndResponsibility false true = false := rfl

/- 原文
第四条　本条例所称水污染，是指水体因某种物质的介入，而导致其化学、物理、生物或者放射性等方面特性的改变，从而影响水的有效利用，危害公众健康或者破坏生态环境，造成水质恶化的现象。
-/

/- 第四条水污染定义。以物质介入引起特性改变、影响有效利用、危害健康或破坏生态环境及水质恶化为条件。 -/
def waterPollution (change impaired health ecology deterioration : Bool) : Bool :=
  change && impaired && (health || ecology) && deterioration
theorem deterioration_required (c i h e : Bool) :
    waterPollution c i h e false = false := by
  simp [waterPollution]
example : waterPollution true true false true true = true := rfl
example : waterPollution true true false false true = false := rfl

/- 原文
第七条　无定河流域实行河湖长制，市、县（市、区）、乡（镇）分级分段组织领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
-/

/- 第七条河湖长制分级职责。市、县级和乡镇按级按段负责本行政区域内河湖工作。 -/
inductive RiverChiefLevel where
  | city | county | township
def assignedRiverDuties (_ : RiverChiefLevel) (inArea assignedSection : Bool) : Bool :=
  inArea && assignedSection
theorem outside_jurisdiction_excluded (level : RiverChiefLevel) (sectionAssigned : Bool) :
    assignedRiverDuties level false sectionAssigned = false := rfl
example : assignedRiverDuties .township true true = true := rfl
example : assignedRiverDuties .county true false = false := rfl

/- 原文
第二十二条　市、县（市、区）人民政府及其有关部门应当通过政府网站、新闻媒体和其他便于公众知晓的方式，公开以下无定河流域水环境信息：
（一）省人民政府划定的水功能区划中的保护区；
（二）集中式饮用水源、供水单位供水和用户水龙头出水水质等饮用水安全状况；
（三）县（市、区）限期达标计划；
（四）纳入国家重点监控的城镇污水集中处理设施、涉水排放的工业企业的污染物实时排放情况，包括检测时间、监测点位、污染物种类、标准限值、达标情况、排放方式及排放去向等；
（五）约谈情况；
（六）其他应当依法公开的信息。
-/

/- 第二十二条前三类公开事项及约谈情况。政府及有关部门应公开保护区、饮用水安全状况、限期达标计划及约谈情况。 -/
def disclosureComplete (protectedAreas drinkingWater plans interviews : Bool) : Bool :=
  protectedAreas && drinkingWater && plans && interviews
theorem interview_disclosure_required (a w p : Bool) :
    disclosureComplete a w p false = false := by
  simp [disclosureComplete]
example : disclosureComplete true true true true = true := rfl
example : disclosureComplete true true true false = false := rfl

end LocalLaw.«陕西省».«榆林市».«榆林市无定河流域水污染防治条例»


/- 《榆林市无定河流域水污染防治条例》
榆林市人民代表大会常务委员会 · 索引公布日 2026-08-01，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
-/

namespace LocalLaw.«陕西省».«榆林市».«榆林市无定河流域水污染防治条例».Extra24

/- 原文
第二十四条　禁止向无定河流域水体排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水。
向无定河流域水体排放含低放射性物质的废水，应当符合国家有关放射性污染防治的规定和标准。
-/

/- 行政规范。无定河流域水体禁止排放倾倒放射性固废及含高中放射性物质废水，低放射性废水排放须符合国标。 -/
def radioactiveWasteDischargeBan24 (wudingWater bodyDischargeOrDump radioactiveSolid highWastewater mediumWastewater : Bool) : Bool := wudingWater && bodyDischargeOrDump && (radioactiveSolid || highWastewater || mediumWastewater)
theorem radioactiveWasteDischargeBan24Positive : radioactiveWasteDischargeBan24 true true false false true = true := rfl
example : radioactiveWasteDischargeBan24 true true false false true = true := rfl
example : radioactiveWasteDischargeBan24 false true true true true = false := rfl
def lowWastewaterCompliance24 (wudingWater lowWastewater compliesNationalRules compliesNationalStandards : Bool) : Bool :=
  wudingWater && lowWastewater && compliesNationalRules && compliesNationalStandards
example : lowWastewaterCompliance24 true true true true = true := rfl
example : lowWastewaterCompliance24 true true true false = false := rfl

end LocalLaw.«陕西省».«榆林市».«榆林市无定河流域水污染防治条例».Extra24
