import Std

/- 《龙岩市客家文化保护条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市客家文化保护条例»

/- 原文
第二十二条　提供公共文化服务的文化馆、博物馆等机构和教育实践基地，以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，根据各自业务范围，推动开展客家文化的整理、研究、学术交流和项目宣传、展示。
-/

/- 客家文化工作主体与业务范围。提供公共文化服务的相关机构和教育实践基地，以及使用财政性资金举办的相关文艺表演团体和演出场所经营单位，在其业务范围内推动相关客家文化工作。 -/
inductive CultureBody where
  | cultureInstitution | educationPracticeBase | performingGroup | venueOperator | other
def promotesHakkaCulture
    (body : CultureBody) (publicService fiscalFunding withinScope : Bool) : Bool :=
  withinScope && (match body with
    | .cultureInstitution | .educationPracticeBase => publicService
    | .performingGroup | .venueOperator => fiscalFunding
    | .other => false)
theorem fundedPerformanceGroupPromotesWithinScope (publicService : Bool) :
    promotesHakkaCulture .performingGroup publicService true true = true := by rfl
example : promotesHakkaCulture .cultureInstitution true false true = true := by decide
example : promotesHakkaCulture .venueOperator true true false = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市客家文化保护条例»
