import Std

/- 《江苏省哲学社会科学促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
-/

namespace LocalLaw.«江苏省».«本级».«江苏省哲学社会科学促进条例»

/- 原文
第四十二条　哲学社会科学工作主管部门、教育部门和哲学社会科学机构，应当加强学术评价制度建设，完善评价标准和指标体系，建立健全科学规范、公开透明的哲学社会科学评价体系。
学术评价应当突出质量、创新、贡献导向，实行分类评价。基础前沿类研究突出同行评价，应用类研究突出决策咨询成效和经济社会效益评估。
科学设置考核评价周期，建立健全多元主体综合评价、学术成果代表作评价、第三方评估评价监督等制度。
-/

/- 分类学术评价。基础前沿类研究突出同行评价，应用类研究突出决策咨询成效和经济社会效益评估。 -/
inductive Article42ResearchClass where
  | foundationalFrontier | applied

def Article42EmphasisMet (researchClass : Article42ResearchClass)
    (peerReview consultationResults economicBenefits socialBenefits : Bool) : Bool :=
  match researchClass with
  | .foundationalFrontier => peerReview
  | .applied => consultationResults && economicBenefits && socialBenefits

theorem appliedResearchCoversAllThreeCriteria (peerReview : Bool) :
    Article42EmphasisMet .applied peerReview true true true = true := rfl

example : Article42EmphasisMet .foundationalFrontier true false false false = true := rfl
example : Article42EmphasisMet .applied true true false true = false := rfl

/- 原文
第四十四条　本省实行财政性哲学社会科学资金绩效管理制度，提高资金配置效率和使用效益。财政性哲学社会科学资金的管理和使用，应当接受审计、财政等部门的监督检查。
-/

/- 财政性哲学社会科学资金的绩效管理与监督。财政性哲学社会科学资金适用绩效管理；其管理和使用均应接受监督检查。 -/
inductive Article44Activity where
  | management | spending | other

def Article44OversightRequired (publicSocialScienceFunding : Bool)
    (activity : Article44Activity) : Bool :=
  match activity with
  | .management | .spending => publicSocialScienceFunding
  | .other => false

theorem managementAndSpendingAreSubjectToOversight :
    Article44OversightRequired true .management = true ∧
      Article44OversightRequired true .spending = true := by decide

example : Article44OversightRequired true .spending = true := rfl
example : Article44OversightRequired false .management = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省哲学社会科学促进条例»
