import Std

/- 《南京市科学技术协会条例》
南京市人民代表大会常务委员会 · 索引公布日 1998-07-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
-/

namespace LocalLaw.«江苏省».«南京市».«南京市科学技术协会条例»

/- 原文
第九条　科协的经费主要用于本条例和科协章　程所规定的各项事业及业务活动的开展，其经费支出应当严格执行国家有关规定，并接受有关部门的审计、检查和监督。
-/

/- 科协经费支出的合规及受监督要求。科协经费支出须执行国家有关规定，且接受有关部门审计、检查和监督。 -/
def spendingMeetsRequirements
    (followsNationalRules acceptsAudit acceptsInspection acceptsSupervision : Bool) : Bool :=
  followsNationalRules && acceptsAudit && acceptsInspection && acceptsSupervision

theorem supervisionRequiredForSpending :
    spendingMeetsRequirements true true true false = false := by decide

example : spendingMeetsRequirements true true true true = true := by decide
example : spendingMeetsRequirements false true true true = false := by decide
example : spendingMeetsRequirements true false true true = false := by decide

/- 原文
第十四条　在科协工作或在科学技术活动中做出突出贡献的团体和个人，应当给予表彰和奖励。
-/

/- 团体和个人的表彰奖励条件。团体或个人在科协工作或科学技术活动中做出突出贡献的，应得到表彰和奖励。 -/
def commendationAndRewardRequired
    (outstandingInAssociationWork outstandingInScienceAndTechnology : Bool) : Bool :=
  outstandingInAssociationWork || outstandingInScienceAndTechnology

theorem eitherContributionQualifies :
    commendationAndRewardRequired true false = true ∧
    commendationAndRewardRequired false true = true := by decide

example : commendationAndRewardRequired true true = true := by decide
example : commendationAndRewardRequired false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市科学技术协会条例»


/- 《南京市科学技术协会条例》
南京市人民代表大会常务委员会 · 索引公布日 1998-07-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
-/

namespace LocalLaw.«江苏省».«南京市».«南京市科学技术协会条例».Extra5

/- 原文
第五条　科协贯彻国家科学技术工作基本方针，弘扬"尊重知识、尊重人才"的风尚，倡导献身、创新、求实、协作的精神，树立良好的职业道德。
-/

/- 全文。科协贯彻国家科技方针并倡导尊重知识人才、求实协作与职业道德。 -/
def scienceAssociationEthos5 (scienceAssociation nationalPolicy respectKnowledgeTalent integrityInnovationCooperation professionalEthics : Bool) : Bool := scienceAssociation && nationalPolicy && respectKnowledgeTalent && integrityInnovationCooperation && professionalEthics
theorem scienceAssociationEthos5Positive : scienceAssociationEthos5 true true true true true = true := rfl
example : scienceAssociationEthos5 true true true true true = true := rfl
example : scienceAssociationEthos5 true true true false true = false := rfl

/- 原文
第六条　市、区、县科协按其章程独立设立，依法取得社会团体法人资格。
-/

/- 全文。市区县科协依章程独立设立并依法取得社团法人资格。 -/
def scienceAssociationStatus6 (city district county underCharter independentEstablishment lawfulQualification : Bool) : Bool := (city || district || county) && underCharter && independentEstablishment && lawfulQualification
theorem scienceAssociationStatus6Positive : scienceAssociationStatus6 false false true true true true = true := rfl
example : scienceAssociationStatus6 false false true true true true = true := rfl
example : scienceAssociationStatus6 false false true true false true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市科学技术协会条例».Extra5
