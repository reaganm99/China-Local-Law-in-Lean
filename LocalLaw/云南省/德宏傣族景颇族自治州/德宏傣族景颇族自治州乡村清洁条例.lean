import Std

/- 《德宏傣族景颇族自治州乡村清洁条例》
德宏傣族景颇族自治州人民代表大会常务委员会 · 索引公布日 2019-12-23，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州乡村清洁条例»

/- 原文
第十条　村（居）民委员会、村（居）民小组等村（居）民自治组织通过村规民约（居民公约）、“一事一议”约定和收取保洁、生活垃圾和污水处理费，确定违反乡村清洁约定的处理措施，报乡（镇）人民政府备案。
保洁、生活垃圾和污水处理费应当专门用于乡村清洁工作，每年定期公布收支使用情况，接受群众监督。
-/

/- 乡村清洁收费管理。处理费专用、每年定期公开收支使用情况并接受群众监督 -/
def feeCompliance (dedicated annualDisclosure publicOversight : Bool) : Bool :=
  dedicated && annualDisclosure && publicOversight

theorem feeComplianceRequiresDisclosure {dedicated disclosure oversight : Bool}
    (h : feeCompliance dedicated disclosure oversight = true) : disclosure = true := by
  cases disclosure <;> simp_all [feeCompliance]

example : feeCompliance true true true = true := by decide
example : feeCompliance true false true = false := by decide

/- 原文
第十七条　自然村应当集中或者分散处理生产生活污水，防止任意排放。已经建成公共排污管网的，应当将污水接入排污管网。
-/

/- 自然村生产生活污水处理。集中或分散处理并避免随意排放，公共管网已建成时应接入 -/
def villageWastewaterCompliance (central decentralized arbitraryDischarge network connected : Bool) : Bool :=
  (central || decentralized) && !arbitraryDischarge && (!network || connected)

theorem builtNetworkRequiresConnection (central decentralized arbitraryDischarge : Bool) :
    villageWastewaterCompliance central decentralized arbitraryDischarge true false = false := by
  simp [villageWastewaterCompliance]

example : villageWastewaterCompliance false true false false false = true := by decide
example : villageWastewaterCompliance true false false true false = false := by decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州乡村清洁条例»


/- 《德宏傣族景颇族自治州乡村清洁条例》
德宏傣族景颇族自治州人民代表大会常务委员会 · 索引公布日 2019-12-23，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州乡村清洁条例».Extra7

/- 原文
第七条　乡村范围内的单位、企业、生产经营等场所，负责其管理范围内的清洁工作。
-/

/- 单位和经营场所的清洁义务。乡村单位企业及生产经营等场所负责管理范围内清洁 -/
def villageVenueCleaningResponsibility (insideVillage coveredVenue withinManagedArea : Bool) : Bool :=
  insideVillage && coveredVenue && withinManagedArea

theorem villageVenueCleaningResponsibilityBoundary :
    villageVenueCleaningResponsibility true true true = true ∧ villageVenueCleaningResponsibility true true false = false := by decide

example : villageVenueCleaningResponsibility true true true = true := by decide
example : villageVenueCleaningResponsibility true true false = false := by decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州乡村清洁条例».Extra7
