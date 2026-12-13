import Std

/- 《呼和浩特市生物制造产业创新发展促进条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-09-21，施行日 2026-10-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市生物制造产业创新发展促进条例»

/- 原文
第十二条　市、有关旗县区人民政府应当利用生物制造龙头企业集聚、创新体系健全、发酵产能领先等产业发展基础，发挥本地区位、气候、能源、算力、原料等方面的比较优势，建立科技、要素、场景、资本等一体化招商引资推进机制，遵循公平竞争、非歧视原则，加快重点项目引进。
支持各类主体举办生物制造领域全国性赛事，承办、参加国际国内产业技术论坛、博览会、创新发展大会等活动，提升呼和浩特生物制造产业影响力，吸引产业链上下游企业集聚落地。
-/

/- 第一款招商引资的公平竞争和非歧视要求。招商引资的推进工作应同时遵循公平竞争和非歧视原则。 -/
def investmentPrinciples (fairCompetition nonDiscrimination : Bool) : Bool :=
  fairCompetition && nonDiscrimination

theorem investmentPrinciplesRequireBoth (fairCompetition nonDiscrimination : Bool) :
    investmentPrinciples fairCompetition nonDiscrimination = true ↔
      fairCompetition = true ∧ nonDiscrimination = true := by
  cases fairCompetition <;> cases nonDiscrimination <;> decide

example : investmentPrinciples true true = true := rfl
example : investmentPrinciples true false = false := rfl

/- 原文
第二十七条　市、有关旗县区人民政府及其有关部门应当开展生物制造领域的科学普及，宣传生物资源和生态环境保护、生物安全、生物制造等知识，为生物制造产业发展营造良好社会环境。
-/

/- 科普和宣传职责的行政主体。市人民政府和有关旗县区人民政府，以及其有关部门，承担本条的科普和宣传职责。 -/
inductive OutreachAuthority where
  | municipalGovernment
  | countyGovernment (concerned : Bool)
  | department (ofListedGovernment concerned : Bool)

def owesOutreachDuty : OutreachAuthority → Bool
  | .municipalGovernment => true
  | .countyGovernment concerned => concerned
  | .department ofListedGovernment concerned => ofListedGovernment && concerned

theorem outreachDutyCoversListedAuthorities (ofListedGovernment concerned : Bool) :
    owesOutreachDuty (.department ofListedGovernment concerned) = true ↔
      ofListedGovernment = true ∧ concerned = true := by
  cases ofListedGovernment <;> cases concerned <;> decide

example : owesOutreachDuty (.countyGovernment true) = true := rfl
example : owesOutreachDuty (.department true false) = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市生物制造产业创新发展促进条例»
