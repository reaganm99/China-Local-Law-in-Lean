import Std

/- 《威海市海上交通安全条例》
威海市人民代表大会常务委员会 · 索引公布日 2023-09-29，施行日 2023-09-29
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
-/

namespace LocalLaw.«山东省».«威海市».«威海市海上交通安全条例»

/- 原文
第二十一条　禁止未按照规定取得船名船号、船籍港、船舶证书的船舶以及国家规定应当强制报废的船舶在海上航行、作业。
-/

/- 海上航行和作业禁止情形。未按规定取得船名船号、船籍港或船舶证书，或者依法应强制报废的船舶，不得在海上航行、作业。 -/
def prohibitedAtSea (shipNameAndNumber portOfRegistry certificates mandatoryScrapping : Bool) : Bool :=
  mandatoryScrapping || !(shipNameAndNumber && portOfRegistry && certificates)

theorem mandatoryScrappingProhibits (nameNumber port certificates : Bool) :
    prohibitedAtSea nameNumber port certificates true = true := rfl

example : prohibitedAtSea true true true false = false := rfl
example : prohibitedAtSea true false true false = true := rfl

/- 原文
第五十九条　违反本条例第四十一条、第四十六条规定，谎报、瞒报、夸大海上险情信息以及恶意拨打海上搜救报警电话的，或者编造、散布有关海上险情或者搜寻救助的虚假信息的，依照《中华人民共和国治安管理处罚法》及有关法律、法规的规定处理。
-/

/- 海上险情和搜救虚假信息的法律衔接。违反援引条文的相关行为，或编造、散布有关虚假信息的，转由治安管理处罚法及有关法律法规处理。 -/
def externalLawApplies (breachesReferencedArticles falseReport concealment exaggeration
    maliciousRescueCall fabrication dissemination : Bool) : Bool :=
  dissemination || fabrication ||
    (breachesReferencedArticles && (falseReport || concealment || exaggeration || maliciousRescueCall))

theorem disseminationTriggersReferral (breach report conceal exaggerate call fabricate : Bool) :
    externalLawApplies breach report conceal exaggerate call fabricate true = true := rfl

example : externalLawApplies true false false false true false false = true := rfl
example : externalLawApplies false false false false false false false = false := rfl

/- 原文
第六十一条　海上军事管辖区和军用船舶、海上设施的内部海上交通安全管理，军用航标的设立和管理，以及为军事目的进行作业或者水上水下活动的管理，不适用本条例。
-/

/- 条例适用范围排除。军事管辖区和军用船舶、海上设施的内部管理，军用航标设立和管理，以及军事目的作业或活动的管理均列为排除事项。 -/
def excludedFromRegulation (militaryInternalManagement militaryNavigationAids
    militaryPurposeOperationsOrActivities : Bool) : Bool :=
  militaryNavigationAids || militaryInternalManagement || militaryPurposeOperationsOrActivities

theorem militaryNavigationAidsExcluded (internalManagement militaryActivity : Bool) :
    excludedFromRegulation internalManagement true militaryActivity = true := rfl

example : excludedFromRegulation false false true = true := rfl
example : excludedFromRegulation false false false = false := rfl

end LocalLaw.«山东省».«威海市».«威海市海上交通安全条例»
