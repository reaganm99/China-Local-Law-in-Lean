import Std

/- 《楚雄彝族自治州乡村清洁条例》
楚雄彝族自治州人民代表大会常务委员会 · 索引公布日 2020-10-16，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
-/

namespace LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州乡村清洁条例»

/- 原文
第十一条　村（居）民委员会、村（居）民小组通过村规民约（居民公约）、"一事一议"约定和收取保洁费、生活垃圾处理费，确定违反乡村清洁约定的处理措施，报乡（镇）人民政府备案。
保洁费、生活垃圾处理费应当专门用于乡村清洁工作，每年定期公布收支情况，接受群众监督。
-/

/- 乡村清洁收费管理。两类清洁收费须专用于乡村清洁，每年定期公开收支，并接受群众监督。 -/
def feeManagementMeetsRequirements (dedicatedToRuralCleaning annualRegularDisclosure
    publicOversight : Bool) : Bool :=
  dedicatedToRuralCleaning && annualRegularDisclosure && publicOversight

theorem missingDisclosureFailsFeeRequirements (dedicated oversight : Bool) :
    feeManagementMeetsRequirements dedicated false oversight = false := by
  simp [feeManagementMeetsRequirements]

example : feeManagementMeetsRequirements true true true = true := by decide
example : feeManagementMeetsRequirements false true true = false := by decide

/- 原文
第十三条　县（市）、乡（镇）人民政府应当积极推行生活垃圾源头减量、分类投放、分类收集、集中转运处置，实现无害化、减量化处理和资源化利用。
不具备集中收集、转运条件的，应当在当地环境容量范围内，合理选择经济、适用、环保、安全的工艺和技术进行处理。
收集、贮存、运输、利用、处置垃圾的单位和个人，应当采取防扬散、防流失和防渗漏措施。
-/

/- 生活垃圾分散处理。不具备集中收集、转运条件时，当地环境容量和处理工艺的四项要求同时适用。 -/
def localDisposalMeetsRequirements (withinEnvironmentalCapacity economical suitable
    environmentallySound safeProcess : Bool) : Bool :=
  withinEnvironmentalCapacity && economical && suitable && environmentallySound && safeProcess

theorem nonEnvironmentalProcessFailsRequirements (capacity economical suitable safeProcess : Bool) :
    localDisposalMeetsRequirements capacity economical suitable false safeProcess = false := by
  simp [localDisposalMeetsRequirements]

example : localDisposalMeetsRequirements true true true true true = true := by decide
example : localDisposalMeetsRequirements false true true true true = false := by decide

end LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州乡村清洁条例»
