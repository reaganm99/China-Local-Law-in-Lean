import Std

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
铜川市人民代表大会常务委员会 · 索引公布日 2021-10-14，施行日 2021-10-14
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
-/

namespace LocalLaw.«陕西省».«铜川市».«铜川市陕甘边根据地照金革命旧址保护条例»

/- 原文
第一条　为了加强陕甘边根据地照金革命旧址保护，弘扬照金精神，传承红色基因，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《陕西省文物保护条例》和有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。按原文顺序以零至三编码保护革命旧址、弘扬照金精神、传承红色基因和培育践行社会主义核心价值观。 -/
def isRevolutionarySitePurpose (purpose : Nat) : Bool :=
  purpose == 0 || purpose == 1 || purpose == 2 || purpose == 3

theorem zhaojinSpiritIsPurpose : isRevolutionarySitePurpose 1 = true := by decide

example : isRevolutionarySitePurpose 1 = true := by decide
example : isRevolutionarySitePurpose 4 = false := by decide

/- 原文
第三条　本条例所称陕甘边根据地照金革命旧址，是指本市已被登记公布为不可移动文物，反映陕甘边根据地以照金为中心时期历史的遗址、遗迹和纪念设施，包括：
（一）重要机构和重要会议旧址、遗址；
（二）重要人物旧居、墓地、活动地；
（三）重要事件和重大战斗遗址、遗迹；
（四）具有重要影响的烈士事迹发生地或烈士墓地；
（五）专题纪念馆、专题陈列馆等纪念设施。
-/

/- 革命旧址定义的共同条件。以本市范围、登记公布为不可移动文物、反映照金中心时期历史与属于遗址遗迹或纪念设施为共同条件。 -/
def qualifiesAsHistoricSite (inCity registeredAndPublished reflectsPeriod qualifyingSiteType : Bool) : Bool :=
  inCity && registeredAndPublished && reflectsPeriod && qualifyingSiteType

theorem registeredLocalSiteQualifies : qualifiesAsHistoricSite true true true true = true := by decide

example : qualifiesAsHistoricSite true true true true = true := by decide
example : qualifiesAsHistoricSite true false true true = false := by decide

/- 原文
第三十九条　对歪曲、丑化、亵渎、否定照金革命旧址承载的革命历史和革命精神，破坏照金革命旧址等损害国家利益和社会公共利益的行为，检察机关可依法向人民法院提起公益诉讼。
-/

/- 检察机关提起公益诉讼。对本条所述损害国家利益和社会公共利益的行为，检察机关可依法向人民法院提起公益诉讼。 -/
def allowsProcuratorialPublicInterestAction (specifiedConduct harmsProtectedInterests statutoryConditions : Bool) : Bool :=
  specifiedConduct && harmsProtectedInterests && statutoryConditions

theorem qualifyingConductCanSupportAction : allowsProcuratorialPublicInterestAction true true true = true := by decide

example : allowsProcuratorialPublicInterestAction true true true = true := by decide
example : allowsProcuratorialPublicInterestAction true false true = false := by decide

end LocalLaw.«陕西省».«铜川市».«铜川市陕甘边根据地照金革命旧址保护条例»
