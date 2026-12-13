import Std

/- 《黑河市文明行为促进条例》
黑河市人民代表大会常务委员会 · 索引公布日 2020-08-25，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
-/

namespace LocalLaw.«黑龙江省».«黑河市».«黑河市文明行为促进条例»

/- 原文
第三十一条　市、县（市、区）精神文明建设指导委员会办公室应当会同有关部门以及新闻媒体设立不文明行为曝光平台，对社会反响强烈、群众反映集中的不文明行为，对拒不执行行政处罚决定、社会影响恶劣的不文明行为，依法予以曝光。
-/

/- 不文明行为依法曝光的情形。分别以社会反响强烈且群众反映集中，或拒不执行行政处罚决定且社会影响恶劣，作为对不文明行为依法曝光的情形 -/
def meetsListedExposureCriteria
    (strongPublicReaction concentratedPublicReports refusesAdministrativePenalty severePublicImpact : Bool) :
    Bool :=
  (strongPublicReaction && concentratedPublicReports) ||
    (refusesAdministrativePenalty && severePublicImpact)

theorem exposureWithoutConcentratedPublicReports
    (strongPublicReaction refusesAdministrativePenalty severePublicImpact : Bool) :
    meetsListedExposureCriteria strongPublicReaction false refusesAdministrativePenalty
      severePublicImpact = (refusesAdministrativePenalty && severePublicImpact) := by
  simp [meetsListedExposureCriteria]

example : meetsListedExposureCriteria true true false false = true := by decide
example : meetsListedExposureCriteria false false true true = true := by decide
example : meetsListedExposureCriteria true false true false = false := by decide

end LocalLaw.«黑龙江省».«黑河市».«黑河市文明行为促进条例»
