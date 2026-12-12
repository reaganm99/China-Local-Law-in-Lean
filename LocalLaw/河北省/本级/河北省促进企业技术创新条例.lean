import Std

/- 《河北省促进企业技术创新条例》
河北省人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
-/

namespace LocalLaw.«河北省».«本级».«河北省促进企业技术创新条例»

/- 原文
第十四条　鼓励企业创建企业技术中心、工程研究中心、重点实验室、技术创新中心等创新平台，支持企业牵头组建工业设计中心、产业创新中心、制造业创新中心、产业技术研究院等研发组织。
对创新平台、研发组织建设应当按照国家和本省有关规定给予一定的财政补助资金。
-/

/- 创新平台和研发组织建设的财政补助。创新平台或研发组织建设按国家和本省有关规定给予一定财政补助 -/
def constructionSubsidy (innovationPlatform researchOrganization
    meetsNationalAndProvincialRules : Bool) : Bool :=
  (innovationPlatform || researchOrganization) && meetsNationalAndProvincialRules

theorem eachConstructionCategoryQualifies :
    constructionSubsidy true false true = true ∧
    constructionSubsidy false true true = true := by decide

example : constructionSubsidy true true false = false := by decide
example : constructionSubsidy false false true = false := by decide
example : constructionSubsidy false true true = true := by decide

/- 原文
第二十一条　鼓励企业推进技术创新与质量创新、品牌培育、标准研制融合发展，推动标准、质量、品牌、信誉联动提升。
以高新技术产业开发区、农业高新技术产业示范区、经济技术开发区、新型工业化产业示范基地等为重点，开展检验检测认证公共服务平台建设和区域品牌培育。对产业技术基础公共服务平台、工业产品质量控制和技术评价实验室等产业公共服务平台可以根据服务绩效给予资金补助。
鼓励企业参与技术标准制定，对主导制定国际、国家、行业、团体标准的企业，应当按照国家和本省有关规定给予补助。
-/

/- 第三款的技术标准制定补助。企业主导制定国际、国家、行业或团体标准时按国家和本省有关规定给予补助 -/
inductive StandardRole where
  | participant
  | lead
  deriving DecidableEq

def standardsSubsidy (enterprise : Bool) (role : StandardRole)
    (international national industry groupStandard meetsNationalAndProvincialRules : Bool) : Bool :=
  enterprise && decide (role = .lead) &&
    (international || national || industry || groupStandard) && meetsNationalAndProvincialRules

theorem standardsSubsidyRequiresLeadingRole
    (enterprise international national industry groupStandard meetsNationalAndProvincialRules : Bool) :
    standardsSubsidy enterprise .participant international national industry groupStandard
      meetsNationalAndProvincialRules = false := by
  simp [standardsSubsidy]

example : standardsSubsidy true .lead false false false true true = true := by decide
example : standardsSubsidy true .participant false true false false true = false := by decide
example : standardsSubsidy true .lead true false false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省促进企业技术创新条例»
