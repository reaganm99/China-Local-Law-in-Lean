import Std

/- 《福州市湿地保护办法》
福州市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
-/

namespace LocalLaw.«福建省».«福州市».«福州市湿地保护办法»

/- 原文
第十一条　市、县（市、区）林业主管部门组织设立湿地保护专家委员会，为下列活动提供技术咨询以及评估、评审、论证等服务：
（一）编制湿地保护规划；
（二）拟定湿地名录、划定湿地保护范围；
（三）监测评估湿地资源、制定湿地保护修复方案；
（四）在湿地保护范围内开展建设和利用等活动。
-/

/- 第四项。市、县（市、区）林业主管部门组织设立的湿地保护专家委员会，为在湿地保护范围内开展的建设和利用等活动提供技术咨询以及评估、评审、论证等服务。 -/
def itemFourExpertServicesApply (insideProtectedArea constructionUseOrSimilarActivity : Bool) :
    Bool :=
  insideProtectedArea && constructionUseOrSimilarActivity

theorem outsideProtectedAreaExcludesItemFour (insideProtectedArea activity : Bool)
    (outside : insideProtectedArea = false) :
    itemFourExpertServicesApply insideProtectedArea activity = false := by
  simp [itemFourExpertServicesApply, outside]

example : itemFourExpertServicesApply true true = true := by decide
example : itemFourExpertServicesApply true false = false := by decide

end LocalLaw.«福建省».«福州市».«福州市湿地保护办法»
