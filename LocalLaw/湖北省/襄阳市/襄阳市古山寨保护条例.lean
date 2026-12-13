import Std

/- 《襄阳市古山寨保护条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2023-12-20，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市古山寨保护条例»

/- 原文
第三条　本条例所称古山寨，是指本市行政区域内历史上形成的，依山而建，具有居住、屯兵、防守、避难等民用、军事功能，能够反映历史风貌和地方特色，具有历史进步意义和保护价值的古建筑、古遗址及其附属建（构）筑物，包括寨墙、寨房、寨门、碉楼、碉堡、巡道、关隘、哨卡、烽火台、牌匾、碑刻、题记、图腾标志、古井、古道等。
古山寨的认定标准和办法由市人民政府文化和旅游主管部门制定，报市人民政府批准。
-/

/- 古山寨认定标准与办法的制定审批。市文化旅游主管部门制定，报市政府批准。 -/
def recognitionProcedure (draftedByCityCulture approvedByCityGovernment : Bool) : Bool :=
  draftedByCityCulture && approvedByCityGovernment
theorem approvalNeeded (drafted : Bool) : recognitionProcedure drafted false = false := by
  simp [recognitionProcedure]
example : recognitionProcedure true true = true := rfl
example : recognitionProcedure false true = false := rfl

/- 原文
第十四条　古山寨实行分类保护：
（一）纳入保护名录符合不可移动文物认定标准的，应当依照程序分别申请核定公布为全国重点文物保护单位，省级文物保护单位，市、县级文物保护单位或者登记公布为一般不可移动文物，并按照文物保护的相关规定予以重点保护；
（二）纳入保护名录未核定公布为不可移动文物的，自保护名录公布之日起一年内，由县（市、区）人民政府文化和旅游主管部门建立记录档案，设置保护标志，明确保护责任主体，制定具体保护措施，并公布施行。
-/

/- 已入保护名录但未核定公布为不可移动文物。县级文旅主管部门须在保护名录公布起一年内完成建档、设标、明确责任和制定公布措施。 -/
def countyProtectionDue (listed recognizedAndPublished : Bool) : Bool :=
  listed && !recognizedAndPublished
def countyProtectionComplete (withinYear archived marked responsibilitySet measuresPublished : Bool) : Bool :=
  withinYear && archived && marked && responsibilitySet && measuresPublished
theorem listedUnrecognizedTriggers : countyProtectionDue true false = true := rfl
example : countyProtectionComplete true true true true true = true := rfl
example : countyProtectionComplete true true false true true = false := rfl
example : countyProtectionDue true true = false := rfl

end LocalLaw.«湖北省».«襄阳市».«襄阳市古山寨保护条例»
