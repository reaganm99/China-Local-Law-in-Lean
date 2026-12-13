import Std

/- 《大理白族自治州乡村清洁条例》
大理白族自治州人民代表大会常务委员会 · 索引公布日 2017-04-27，施行日 2017-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
-/

namespace LocalLaw.«云南省».«大理白族自治州».«大理白族自治州乡村清洁条例»

/- 原文
第十四条　自治州各级人民政府应当建立政府扶持、村集体经济组织投入、村民自筹、受益主体付费、社会资金支持的乡村清洁经费多元投入机制。
村（居）民委员会、自然村村民自治组织、村民小组通过村规民约、一事一议和有关规定收取保洁和生活垃圾处理费。
保洁和生活垃圾处理费应当专门用于乡村清洁工作，每年定期公布收支使用情况，接受群众监督。
-/

/- 第三款。保洁和生活垃圾处理费须专款用于乡村清洁，每年定期公开收支使用并接受群众监督。 -/
def feeUseCompliant (cleaningOnly annualDisclosure publicOversight : Bool) : Bool :=
  cleaningOnly && annualDisclosure && publicOversight

theorem disclosureRequired (cleaningOnly publicOversight : Bool) :
    feeUseCompliant cleaningOnly false publicOversight = false := by
  cases cleaningOnly <;> rfl

example : feeUseCompliant true true true = true := by decide
example : feeUseCompliant true false true = false := by decide

/- 原文
第十七条　县（市）、乡（镇）人民政府应当推行生活垃圾分类收集、集中转运处置，实现垃圾无害化、减量化、资源化处理。不具备集中收集、转运条件的，可以选择适当方式对生活垃圾就地进行无害化处理。
-/

/- 第二句。缺少集中收集或者转运条件时，可以用适当方式对生活垃圾就地作无害化处理。 -/
def localDisposalAllowed (centralCollection centralTransfer appropriate harmless : Bool) : Bool :=
  !(centralCollection && centralTransfer) && appropriate && harmless

theorem bothConditionsExcludeException (appropriate harmless : Bool) :
    localDisposalAllowed true true appropriate harmless = false := rfl

example : localDisposalAllowed true false true true = true := by decide
example : localDisposalAllowed false false true false = false := by decide

end LocalLaw.«云南省».«大理白族自治州».«大理白族自治州乡村清洁条例»


/- 《大理白族自治州乡村清洁条例》
大理白族自治州人民代表大会常务委员会 · 索引公布日 2017-04-27，施行日 2017-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
-/

namespace LocalLaw.«云南省».«大理白族自治州».«大理白族自治州乡村清洁条例».Extra12

/- 原文
第十二条　乡村范围内的单位、企业、生产经营等场所，负责其管理范围内的清洁工作。
-/

/- 乡村场所清洁责任。乡村内单位、企业、生产经营等场所自行负责其管理范围内清洁。 -/
def ruralSiteCleaningResponsibility (rural coveredSite withinItsManagementScope : Bool) : Bool :=
  rural && coveredSite && withinItsManagementScope
theorem ruralSiteCleaningResponsibilityIff (rural coveredSite withinItsManagementScope : Bool) :
    ruralSiteCleaningResponsibility rural coveredSite withinItsManagementScope = true ↔
    rural = true ∧ coveredSite = true ∧ withinItsManagementScope = true := by
  simp [ruralSiteCleaningResponsibility, Bool.and_eq_true, and_assoc]
example : ruralSiteCleaningResponsibility true true true = true := by decide
example : ruralSiteCleaningResponsibility true true false = false := by decide

end LocalLaw.«云南省».«大理白族自治州».«大理白族自治州乡村清洁条例».Extra12
