import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Conditional
import LocalLaw.Designations
import LocalLaw.DutyEvidence
import LocalLaw.HandlingStages
import LocalLaw.Numeric
import LocalLaw.Reach
import Std

/-!
《山西省人口和计划生育条例》 · 2021年9月29日第二次修订
https://wjw.shanxi.gov.cn/zfxxgk/fdzdgknr/flfg/dfxfg/202505/t20250509_9831056.shtml

第25条第二款　符合条例规定生育且子女不满三周岁，双方所在单位每年分别给 15 日育儿假。

按一个孩子、同一年内的资格时点检查。月龄是按出生日期已满的月数。
不推算年度折算或多个孩子的合并待遇。none 表示本款条件未满足。
-/

namespace LocalLaw.«山西省».«婚育假期»

/- 原文 · 第二十五条第二款首句（节选）
第二十五条第二款　符合本条例规定生育且子女不满三周岁的，夫妻双方所在单位分别给予每年十五日的育儿假。……
-/
def annual (lawful : Bool) (months : Nat) : Option (Nat × Nat) :=
  if lawful = true ∧ months < 3 * 12 then some (15, 15) else none

theorem both_iff (lawful : Bool) (months : Nat) :
    annual lawful months = some (15, 15) ↔ lawful = true ∧ months ≤ 35 := by
  simp [annual]
  omega

example : annual true 35 = some (15, 15) := by decide
example : annual true 36 = none ∧ annual false 35 = none := by decide

end LocalLaw.«山西省».«婚育假期»

/-!
补译采用上述登记版本的条次和内容。归档旧版仅供版本对照。
复核页 https://wjw.shanxi.gov.cn/zfxxgk/fdzdgknr/flfg/dfxfg/202505/t20250509_9831056.shtml
节选中省略号标记未引录范围。分支条件由调用者据事实提供，未出现的条件、例外和裁量另核。
-/

namespace LocalLaw.«山西省».Rev1

/- 原文 · 登记版本节选
第一条　为了促进人口长期均衡发展，实现人口与经济、社会、资源、环境协调……发展，根据《中华人民共和国人口与计划生育法》等有关法律、行政法规，结合本省实际，制定本条例……
-/
-- 立法目的中长期均衡和协调发展与依据、本省实际的并列关系
def branch_d7fa891ed120_1 (balancedPopulation coordinatedDevelopment statutoryBasis localContext : Bool) : Bool :=
  balancedPopulation && (coordinatedDevelopment && (statutoryBasis && localContext))

theorem rule_d7fa891ed120_1 (balancedPopulation coordinatedDevelopment statutoryBasis localContext : Bool) :
    branch_d7fa891ed120_1 balancedPopulation coordinatedDevelopment statutoryBasis localContext = true ↔
      balancedPopulation = true ∧ (coordinatedDevelopment = true ∧ (statutoryBasis = true ∧ localContext = true)) := by
  simp [branch_d7fa891ed120_1]
example : branch_d7fa891ed120_1 true true true true = true := by decide
example : branch_d7fa891ed120_1 false true true true = false := by decide
example : branch_d7fa891ed120_1 true false true true = false := by decide
example : branch_d7fa891ed120_1 true true false true = false := by decide
example : branch_d7fa891ed120_1 true true true false = false := by decide

end LocalLaw.«山西省».Rev1

namespace LocalLaw.«山西省».Rev2

/- 原文 · 登记版本节选
第二条　……本省行政区域内的机关、社会团体、企业事业单位和其他组织……户籍在本省的公民……流动人口的计划生育工作由其户籍所在地和现居住地的人民政府共同负责管理，以现居住地为主……
-/
-- 本省内列明组织与本省户籍公民分别构成适用范围，流动人口另核
def branch_d7fa891ed120_2 (inProvince listedOrg citizen provincialHousehold : Bool) : Bool :=
  (inProvince && listedOrg) || (citizen && provincialHousehold)

theorem rule_d7fa891ed120_2 (inProvince listedOrg citizen provincialHousehold : Bool) :
    branch_d7fa891ed120_2 inProvince listedOrg citizen provincialHousehold = true ↔
      (inProvince = true ∧ listedOrg = true) ∨ (citizen = true ∧ provincialHousehold = true) := by
  simp [branch_d7fa891ed120_2]
example : branch_d7fa891ed120_2 true true false false = true := by decide
example : branch_d7fa891ed120_2 false true false false = false := by decide
example : branch_d7fa891ed120_2 true false false false = false := by decide
example : branch_d7fa891ed120_2 false false true true = true := by decide
example : branch_d7fa891ed120_2 false false false true = false := by decide
example : branch_d7fa891ed120_2 false false true false = false := by decide

end LocalLaw.«山西省».Rev2

namespace LocalLaw.«山西省».Rev3

/- 原文 · 登记版本节选
第三条　……当坚持人口与发展综合决策，坚持国家指导与群众自愿、宣传教育与利益导向、依法管理与优质服务相结合，采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口……
-/
-- 人口与发展综合决策和国家指导、群众自愿结合的原则
def branch_d7fa891ed120_3 (integratedDecisions govtGuidance publicVolition : Bool) : Bool :=
  integratedDecisions && (govtGuidance && publicVolition)

theorem rule_d7fa891ed120_3 (integratedDecisions govtGuidance publicVolition : Bool) :
    branch_d7fa891ed120_3 integratedDecisions govtGuidance publicVolition = true ↔
      integratedDecisions = true ∧ (govtGuidance = true ∧ publicVolition = true) := by
  simp [branch_d7fa891ed120_3]
example : branch_d7fa891ed120_3 true true true = true := by decide
example : branch_d7fa891ed120_3 false true true = false := by decide
example : branch_d7fa891ed120_3 true false true = false := by decide
example : branch_d7fa891ed120_3 true true false = false := by decide

end LocalLaw.«山西省».Rev3

namespace LocalLaw.«山西省».Rev4

/- 原文 · 登记版本节选
第四条　公民有依法实行计划生育的义务。公民实行计划生育享有的合法权益受法律保护……
-/
-- 公民实行计划生育中合法权益的保护范围
def branch_d7fa891ed120_4 (citizen lawfulFamilyPlanning legalInterest : Bool) : Bool :=
  citizen && (lawfulFamilyPlanning && legalInterest)

theorem rule_d7fa891ed120_4 (citizen lawfulFamilyPlanning legalInterest : Bool) :
    branch_d7fa891ed120_4 citizen lawfulFamilyPlanning legalInterest = true ↔
      citizen = true ∧ (lawfulFamilyPlanning = true ∧ legalInterest = true) := by
  simp [branch_d7fa891ed120_4]
example : branch_d7fa891ed120_4 true true true = true := by decide
example : branch_d7fa891ed120_4 false true true = false := by decide
example : branch_d7fa891ed120_4 true false true = false := by decide
example : branch_d7fa891ed120_4 true true false = false := by decide

end LocalLaw.«山西省».Rev4

namespace LocalLaw.«山西省».Rev5

/- 原文 · 登记版本节选
第五条　县级以上人民政府应当将人口发展规划纳入国民经济和社会发展规划……制定和完善有利于统筹解决人口数量、素质、结构等问题的政策，组织、协调有关部门共同做好人口和计划生育工作……
-/
-- 县级以上政府同时纳入发展规划和本级预算的事项
def branch_d7fa891ed120_5 (countyOrHigher populationPlanInDevelopment costsInBudget : Bool) : Bool :=
  countyOrHigher && (populationPlanInDevelopment && costsInBudget)

theorem rule_d7fa891ed120_5 (countyOrHigher populationPlanInDevelopment costsInBudget : Bool) :
    branch_d7fa891ed120_5 countyOrHigher populationPlanInDevelopment costsInBudget = true ↔
      countyOrHigher = true ∧ (populationPlanInDevelopment = true ∧ costsInBudget = true) := by
  simp [branch_d7fa891ed120_5]
example : branch_d7fa891ed120_5 true true true = true := by decide
example : branch_d7fa891ed120_5 false true true = false := by decide
example : branch_d7fa891ed120_5 true false true = false := by decide
example : branch_d7fa891ed120_5 true true false = false := by decide

end LocalLaw.«山西省».Rev5

namespace LocalLaw.«山西省».Rev6

/- 原文 · 登记版本节选
第六条　县级以上人民政府应当采取……积极生育支持措施……普惠托育服务体系，发展……
-/
-- 县级以上政府生育支持、普惠托育与家政服务三项措施
def branch_d7fa891ed120_6 (countyOrHigher birthSupport inclusiveChildcare domesticServices : Bool) : Bool :=
  countyOrHigher && (birthSupport && (inclusiveChildcare && domesticServices))

theorem rule_d7fa891ed120_6 (countyOrHigher birthSupport inclusiveChildcare domesticServices : Bool) :
    branch_d7fa891ed120_6 countyOrHigher birthSupport inclusiveChildcare domesticServices = true ↔
      countyOrHigher = true ∧ (birthSupport = true ∧ (inclusiveChildcare = true ∧ domesticServices = true)) := by
  simp [branch_d7fa891ed120_6]
example : branch_d7fa891ed120_6 true true true true = true := by decide
example : branch_d7fa891ed120_6 false true true true = false := by decide
example : branch_d7fa891ed120_6 true false true true = false := by decide
example : branch_d7fa891ed120_6 true true false true = false := by decide
example : branch_d7fa891ed120_6 true true true false = false := by decide

end LocalLaw.«山西省».Rev6

namespace LocalLaw.«山西省».Rev7
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第七条　……人口和计划生育工作目标管理责任制的实施情况，应当作为考核各级人民政府及其主要负责人政绩的重要内容。
-/
-- 仅核对节选中的主语或事项与履行记录。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_7 : Rule :=
  ⟨"人口和计划生育工作目标管理责任制的实施情况，", .subject, "应当作为考核各级人民政府及其主要负责人政绩的重要内容"⟩
theorem rule_d7fa891ed120_7 (e : Evidence) :
    review check_d7fa891ed120_7 e = .supports ↔ e.scope check_d7fa891ed120_7.lead = .yes ∧
      e.subject check_d7fa891ed120_7.lead = .yes ∧ frameMatches check_d7fa891ed120_7 e = .yes ∧ e.excepted = .no ∧
      found check_d7fa891ed120_7 e true = true ∧ found check_d7fa891ed120_7 e false = false :=
  support_iff check_d7fa891ed120_7 e
example : tests check_d7fa891ed120_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.«山西省».Rev7

namespace LocalLaw.«山西省».Rev8
open LocalLaw.Reach

/- 原文 · 登记版本节选
第八条　……县级以上人民政府其他部门应当根据职责分工，做好有关的人口和计划生育工作。
-/
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_8 : Rule := ⟨.countyUp, "县级以上人民政府其他部门", "根据职责分工，做好有关的人口和计划生育工作", false⟩
theorem rule_d7fa891ed120_8 (xs : List Entry) :
    review check_d7fa891ed120_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7fa891ed120_8 x :=
  witness _ _
example : tests check_d7fa891ed120_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«山西省».Rev8

namespace LocalLaw.«山西省».Rev9

/- 原文 · 登记版本节选
第九条　村民委员会、居民委员会应当依法做好人口……机关、社会团体、企业事业单位和其他组织应当安排必要的……做好本单位的人口……
-/
-- 列明单位安排必要经费并做好本单位工作，村居委会职责另核
def branch_d7fa891ed120_9 (governmentBody socialGroup enterpriseOrInstitution otherOrg funding inhouseWork : Bool) : Bool :=
  (governmentBody || (socialGroup || (enterpriseOrInstitution || otherOrg))) && (funding && inhouseWork)

theorem rule_d7fa891ed120_9 (governmentBody socialGroup enterpriseOrInstitution otherOrg funding inhouseWork : Bool) :
    branch_d7fa891ed120_9 governmentBody socialGroup enterpriseOrInstitution otherOrg funding inhouseWork = true ↔
      (governmentBody = true ∨ (socialGroup = true ∨ (enterpriseOrInstitution = true ∨ otherOrg = true))) ∧ (funding = true ∧ inhouseWork = true) := by
  simp [branch_d7fa891ed120_9]
example : branch_d7fa891ed120_9 true false false false true true = true := by decide
example : branch_d7fa891ed120_9 false false false false true true = false := by decide
example : branch_d7fa891ed120_9 false true false false true true = true := by decide
example : branch_d7fa891ed120_9 false false true false true true = true := by decide
example : branch_d7fa891ed120_9 false false false true true true = true := by decide
example : branch_d7fa891ed120_9 false false false true false true = false := by decide
example : branch_d7fa891ed120_9 false false false true true false = false := by decide

end LocalLaw.«山西省».Rev9

namespace LocalLaw.«山西省».Rev10

/- 原文 · 登记版本节选
第十条　工会、共产主义青年团、妇女联合会……和计划生育协会等社会团体、企业事业单位、其他组织以及公民，应当协助……人民政府开展人口和计划生育工作……
-/
-- 列明组织或公民协助政府工作的义务
def branch_d7fa891ed120_10 (socialOrg enterpriseOrInstitution otherOrg citizen assistsGovt : Bool) : Bool :=
  (socialOrg || (enterpriseOrInstitution || (otherOrg || citizen))) && assistsGovt

theorem rule_d7fa891ed120_10 (socialOrg enterpriseOrInstitution otherOrg citizen assistsGovt : Bool) :
    branch_d7fa891ed120_10 socialOrg enterpriseOrInstitution otherOrg citizen assistsGovt = true ↔
      (socialOrg = true ∨ (enterpriseOrInstitution = true ∨ (otherOrg = true ∨ citizen = true))) ∧ assistsGovt = true := by
  simp [branch_d7fa891ed120_10]
example : branch_d7fa891ed120_10 true false false false true = true := by decide
example : branch_d7fa891ed120_10 false false false false true = false := by decide
example : branch_d7fa891ed120_10 false true false false true = true := by decide
example : branch_d7fa891ed120_10 false false true false true = true := by decide
example : branch_d7fa891ed120_10 false false false true true = true := by decide
example : branch_d7fa891ed120_10 false false false true false = false := by decide

end LocalLaw.«山西省».Rev10

namespace LocalLaw.«山西省».Rev11

/- 原文 · 登记版本节选
第十一条　提倡适龄婚育、优生优育。一对夫妻可以生育三个子女。夫妻现有三个子女，其中一个子女因意外原因或者患有非遗传性疾病，经鉴定为残疾的，可以再生育一个子女……再婚夫妻再婚前生育的子女，不合并计算……
-/
-- 已有三个子女，其中同一子女因规定原因被鉴定残疾的再生育一人分支
def branch_d7fa891ed120_11 (threeChildren accident nonHereditary assessedDisability : Bool) : Bool :=
  threeChildren && ((accident || nonHereditary) && assessedDisability)

theorem rule_d7fa891ed120_11 (threeChildren accident nonHereditary assessedDisability : Bool) :
    branch_d7fa891ed120_11 threeChildren accident nonHereditary assessedDisability = true ↔
      threeChildren = true ∧ ((accident = true ∨ nonHereditary = true) ∧ assessedDisability = true) := by
  simp [branch_d7fa891ed120_11]
example : branch_d7fa891ed120_11 true false true true = true := by decide
example : branch_d7fa891ed120_11 false false true true = false := by decide
example : branch_d7fa891ed120_11 true true false true = true := by decide
example : branch_d7fa891ed120_11 true false false true = false := by decide
example : branch_d7fa891ed120_11 true false true false = false := by decide

end LocalLaw.«山西省».Rev11

namespace LocalLaw.«山西省».Rev12

/- 原文 · 登记版本节选
第十二条　……子女的，应当到一方户籍所在地或者现居住地村（居）民委员会免费办理生育服务登记……提供真实、有效的证明材料……
-/
-- 一方户籍地或现居地村居办理及网上申请两种途径，材料另核
def branch_d7fa891ed120_12 (birth online localCommittee registeredPlace currentResidence : Bool) : Bool :=
  birth && (online || (localCommittee && (registeredPlace || currentResidence)))

theorem rule_d7fa891ed120_12 (birth online localCommittee registeredPlace currentResidence : Bool) :
    branch_d7fa891ed120_12 birth online localCommittee registeredPlace currentResidence = true ↔
      birth = true ∧ (online = true ∨ (localCommittee = true ∧ (registeredPlace = true ∨ currentResidence = true))) := by
  simp [branch_d7fa891ed120_12]
example : branch_d7fa891ed120_12 true false true false true = true := by decide
example : branch_d7fa891ed120_12 false false true false true = false := by decide
example : branch_d7fa891ed120_12 true true false false false = true := by decide
example : branch_d7fa891ed120_12 true false false false false = false := by decide
example : branch_d7fa891ed120_12 true false false false true = false := by decide
example : branch_d7fa891ed120_12 true false true true false = true := by decide
example : branch_d7fa891ed120_12 true false true false false = false := by decide

end LocalLaw.«山西省».Rev12

namespace LocalLaw.«山西省».Rev13

/- 原文 · 登记版本节选
第十三条　县级以上人民政府应当……提高生育服务……管理规范化、便利化水平……
-/
-- 县级以上政府提高登记管理规范化与便利化水平
def branch_d7fa891ed120_13 (countyOrHigher standardization convenience : Bool) : Bool :=
  countyOrHigher && (standardization && convenience)

theorem rule_d7fa891ed120_13 (countyOrHigher standardization convenience : Bool) :
    branch_d7fa891ed120_13 countyOrHigher standardization convenience = true ↔
      countyOrHigher = true ∧ (standardization = true ∧ convenience = true) := by
  simp [branch_d7fa891ed120_13]
example : branch_d7fa891ed120_13 true true true = true := by decide
example : branch_d7fa891ed120_13 false true true = false := by decide
example : branch_d7fa891ed120_13 true false true = false := by decide
example : branch_d7fa891ed120_13 true true false = false := by decide

end LocalLaw.«山西省».Rev13

namespace LocalLaw.«山西省».Rev14

/- 原文 · 登记版本节选
第十四条　各级人民政府应当……健全计划生育服务网络……推进各级妇幼保健机构标准化建设和规范化管理，加强……
-/
-- 各级政府健全服务网络并推进妇幼机构标准化和规范管理
def branch_d7fa891ed120_14 (government serviceNetwork standardizedFacilities normalizedManagement : Bool) : Bool :=
  government && (serviceNetwork && (standardizedFacilities && normalizedManagement))

theorem rule_d7fa891ed120_14 (government serviceNetwork standardizedFacilities normalizedManagement : Bool) :
    branch_d7fa891ed120_14 government serviceNetwork standardizedFacilities normalizedManagement = true ↔
      government = true ∧ (serviceNetwork = true ∧ (standardizedFacilities = true ∧ normalizedManagement = true)) := by
  simp [branch_d7fa891ed120_14]
example : branch_d7fa891ed120_14 true true true true = true := by decide
example : branch_d7fa891ed120_14 false true true true = false := by decide
example : branch_d7fa891ed120_14 true false true true = false := by decide
example : branch_d7fa891ed120_14 true true false true = false := by decide
example : branch_d7fa891ed120_14 true true true false = false := by decide

end LocalLaw.«山西省».Rev14

namespace LocalLaw.«山西省».Rev15

/- 原文 · 登记版本节选
第十五条　实行计划生育的育龄夫妻免费享受国家规定的基本项目的计划生育技术服务……
-/
-- 实行计划生育的育龄夫妻免费享受国家基本项目的条件
def branch_d7fa891ed120_15 (reproductiveAgeCouple practicingPolicy basicStateItem : Bool) : Bool :=
  reproductiveAgeCouple && (practicingPolicy && basicStateItem)

theorem rule_d7fa891ed120_15 (reproductiveAgeCouple practicingPolicy basicStateItem : Bool) :
    branch_d7fa891ed120_15 reproductiveAgeCouple practicingPolicy basicStateItem = true ↔
      reproductiveAgeCouple = true ∧ (practicingPolicy = true ∧ basicStateItem = true) := by
  simp [branch_d7fa891ed120_15]
example : branch_d7fa891ed120_15 true true true = true := by decide
example : branch_d7fa891ed120_15 false true true = false := by decide
example : branch_d7fa891ed120_15 true false true = false := by decide
example : branch_d7fa891ed120_15 true true false = false := by decide

end LocalLaw.«山西省».Rev15

namespace LocalLaw.«山西省».Rev16

/- 原文 · 登记版本节选
第十六条　医疗卫生机构施行计划生育手术……应当严格遵守与执业有关的法律、法规、规章、技术常规、职业道德规范和管理制度，保障受术者的……安全和健康。禁止个体行医者和未取得执业资格的人员施行计划生育手术……
-/
-- 医疗卫生机构开展本条服务的执业规范、职业道德和管理制度要求
def branch_d7fa891ed120_16 (provider coveredProcedure professionalRules ethics managementRules : Bool) : Bool :=
  provider && (coveredProcedure && (professionalRules && (ethics && managementRules)))

theorem rule_d7fa891ed120_16 (provider coveredProcedure professionalRules ethics managementRules : Bool) :
    branch_d7fa891ed120_16 provider coveredProcedure professionalRules ethics managementRules = true ↔
      provider = true ∧ (coveredProcedure = true ∧ (professionalRules = true ∧ (ethics = true ∧ managementRules = true))) := by
  simp [branch_d7fa891ed120_16]
example : branch_d7fa891ed120_16 true true true true true = true := by decide
example : branch_d7fa891ed120_16 false true true true true = false := by decide
example : branch_d7fa891ed120_16 true false true true true = false := by decide
example : branch_d7fa891ed120_16 true true false true true = false := by decide
example : branch_d7fa891ed120_16 true true true false true = false := by decide
example : branch_d7fa891ed120_16 true true true true false = false := by decide

end LocalLaw.«山西省».Rev16

namespace LocalLaw.«山西省».Rev17

/- 原文 · 登记版本节选
第十七条　各级人民政府应当采取措施，健全出生缺陷防治网络，落实三级预防措施，做好出生缺陷患儿基本医疗和康复救助工作……
-/
-- 各级政府落实防治网络、三级预防和医疗康复救助
def branch_d7fa891ed120_17 (government preventionNetwork threeLevels basicCare rehabilitationAid : Bool) : Bool :=
  government && (preventionNetwork && (threeLevels && (basicCare && rehabilitationAid)))

theorem rule_d7fa891ed120_17 (government preventionNetwork threeLevels basicCare rehabilitationAid : Bool) :
    branch_d7fa891ed120_17 government preventionNetwork threeLevels basicCare rehabilitationAid = true ↔
      government = true ∧ (preventionNetwork = true ∧ (threeLevels = true ∧ (basicCare = true ∧ rehabilitationAid = true))) := by
  simp [branch_d7fa891ed120_17]
example : branch_d7fa891ed120_17 true true true true true = true := by decide
example : branch_d7fa891ed120_17 false true true true true = false := by decide
example : branch_d7fa891ed120_17 true false true true true = false := by decide
example : branch_d7fa891ed120_17 true true false true true = false := by decide
example : branch_d7fa891ed120_17 true true true false true = false := by decide
example : branch_d7fa891ed120_17 true true true true false = false := by decide

end LocalLaw.«山西省».Rev17

namespace LocalLaw.«山西省».Rev18

/- 原文 · 登记版本节选
第十八条　医疗卫生机构及其……工作：（一）……普及避孕、节育、优生、优育和生殖保健知识……
-/
-- 医疗卫生机构或其人员承担第一项知识普及及咨询工作
def branch_d7fa891ed120_18 (provider staff education consultation : Bool) : Bool :=
  (provider || staff) && (education && consultation)

theorem rule_d7fa891ed120_18 (provider staff education consultation : Bool) :
    branch_d7fa891ed120_18 provider staff education consultation = true ↔
      (provider = true ∨ staff = true) ∧ (education = true ∧ consultation = true) := by
  simp [branch_d7fa891ed120_18]
example : branch_d7fa891ed120_18 true false true true = true := by decide
example : branch_d7fa891ed120_18 false false true true = false := by decide
example : branch_d7fa891ed120_18 false true true true = true := by decide
example : branch_d7fa891ed120_18 false true false true = false := by decide
example : branch_d7fa891ed120_18 false true true false = false := by decide

end LocalLaw.«山西省».Rev18

namespace LocalLaw.«山西省».Rev19
open LocalLaw.Branches

/- 原文 · 登记版本节选
第十九条　……已经怀孕的，应当告知其终止妊娠。……
-/
-- 仅核对节选中的分句条件义务。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_19 : Branch := ⟨.d, "已经怀孕的", "", "告知其终止妊娠", ""⟩
theorem rule_d7fa891ed120_19 (e) :
    evaluate check_d7fa891ed120_19 e = .opposed ↔ Violated check_d7fa891ed120_19 e :=
  conflict_iff _ _
example : tests check_d7fa891ed120_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.«山西省».Rev19

namespace LocalLaw.«山西省».Rev20

/- 原文 · 登记版本节选
第二十条　……国家实施一对夫妻可以生育三个子女政策之前……符合本条例规定……要求生育的，由受术者提出申请，经县（市、区）人民政府卫生……
-/
-- 三孩政策前的规定情形下，符合生育要求且由受术者本人申请。后续程序另核
def branch_d7fa891ed120_20 (beforePolicy previousProcedure eligible requestByRecipient : Bool) : Bool :=
  beforePolicy && (previousProcedure && (eligible && requestByRecipient))

theorem rule_d7fa891ed120_20 (beforePolicy previousProcedure eligible requestByRecipient : Bool) :
    branch_d7fa891ed120_20 beforePolicy previousProcedure eligible requestByRecipient = true ↔
      beforePolicy = true ∧ (previousProcedure = true ∧ (eligible = true ∧ requestByRecipient = true)) := by
  simp [branch_d7fa891ed120_20]
example : branch_d7fa891ed120_20 true true true true = true := by decide
example : branch_d7fa891ed120_20 false true true true = false := by decide
example : branch_d7fa891ed120_20 true false true true = false := by decide
example : branch_d7fa891ed120_20 true true false true = false := by decide
example : branch_d7fa891ed120_20 true true true false = false := by decide

end LocalLaw.«山西省».Rev20

namespace LocalLaw.«山西省».Rev21

/- 原文 · 登记版本节选
第二十一条　……经依法鉴定确因计划生育手术引起并发症的，给予免费治疗，治疗费用由……不能从事重体力劳动的，所在单位或者乡（镇）人民政府、街道办事处应当在工作和生活上予以照顾；丧失劳动能力、生活确有困难的，民政部门……
-/
-- 三孩政策前经法定鉴定符合所列因果关系时免费治疗并由县级政府负担
def branch_d7fa891ed120_21 (beforePolicy legallyAssessed causalComplication freeCare countyPays : Bool) : Bool :=
  beforePolicy && (legallyAssessed && (causalComplication && (freeCare && countyPays)))

theorem rule_d7fa891ed120_21 (beforePolicy legallyAssessed causalComplication freeCare countyPays : Bool) :
    branch_d7fa891ed120_21 beforePolicy legallyAssessed causalComplication freeCare countyPays = true ↔
      beforePolicy = true ∧ (legallyAssessed = true ∧ (causalComplication = true ∧ (freeCare = true ∧ countyPays = true))) := by
  simp [branch_d7fa891ed120_21]
example : branch_d7fa891ed120_21 true true true true true = true := by decide
example : branch_d7fa891ed120_21 false true true true true = false := by decide
example : branch_d7fa891ed120_21 true false true true true = false := by decide
example : branch_d7fa891ed120_21 true true false true true = false := by decide
example : branch_d7fa891ed120_21 true true true false true = false := by decide
example : branch_d7fa891ed120_21 true true true true false = false := by decide

end LocalLaw.«山西省».Rev21

namespace LocalLaw.«山西省».Rev22

/- 原文 · 登记版本节选
第二十二条　严禁利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定；严禁非医学需要的选择性别的人工终止妊娠……
-/
-- 两类禁止行为共同受非医学需要限定
def branch_d7fa891ed120_22 (nonMedical sexIdentification selectiveTermination : Bool) : Bool :=
  nonMedical && (sexIdentification || selectiveTermination)

theorem rule_d7fa891ed120_22 (nonMedical sexIdentification selectiveTermination : Bool) :
    branch_d7fa891ed120_22 nonMedical sexIdentification selectiveTermination = true ↔
      nonMedical = true ∧ (sexIdentification = true ∨ selectiveTermination = true) := by
  simp [branch_d7fa891ed120_22]
example : branch_d7fa891ed120_22 true false true = true := by decide
example : branch_d7fa891ed120_22 false false true = false := by decide
example : branch_d7fa891ed120_22 true true false = true := by decide
example : branch_d7fa891ed120_22 true false false = false := by decide

end LocalLaw.«山西省».Rev22

namespace LocalLaw.«山西省».Rev23

/- 原文 · 登记版本节选
第二十三条　县级以上人民政府卫生健康主管部门负责……避孕药具发放、供应的管理……
-/
-- 县级以上卫生健康部门管理国家免费药具的发放与供应
def branch_d7fa891ed120_23 (countyOrHigher healthAuthority stateFreeItems distributionManaged supplyManaged : Bool) : Bool :=
  countyOrHigher && (healthAuthority && (stateFreeItems && (distributionManaged && supplyManaged)))

theorem rule_d7fa891ed120_23 (countyOrHigher healthAuthority stateFreeItems distributionManaged supplyManaged : Bool) :
    branch_d7fa891ed120_23 countyOrHigher healthAuthority stateFreeItems distributionManaged supplyManaged = true ↔
      countyOrHigher = true ∧ (healthAuthority = true ∧ (stateFreeItems = true ∧ (distributionManaged = true ∧ supplyManaged = true))) := by
  simp [branch_d7fa891ed120_23]
example : branch_d7fa891ed120_23 true true true true true = true := by decide
example : branch_d7fa891ed120_23 false true true true true = false := by decide
example : branch_d7fa891ed120_23 true false true true true = false := by decide
example : branch_d7fa891ed120_23 true true false true true = false := by decide
example : branch_d7fa891ed120_23 true true true false true = false := by decide
example : branch_d7fa891ed120_23 true true true true false = false := by decide

end LocalLaw.«山西省».Rev23

namespace LocalLaw.«山西省».Rev24

/- 原文 · 登记版本节选
第二十四条　妇女怀孕、生育和哺乳期间，按照国家和本省有关规定享受特殊劳动保护并可以获得帮助和补偿……人民政府应当保障妇女就业合法权益，为因生育影响就业的妇女提供就业服务……
-/
-- 三个保护期间内用人单位实施列明降薪辞退或解约的禁止分支
def branch_d7fa891ed120_24 (pregnant childbirth nursing wageCut dismissal contractEnded : Bool) : Bool :=
  (pregnant || (childbirth || nursing)) && (wageCut || (dismissal || contractEnded))

theorem rule_d7fa891ed120_24 (pregnant childbirth nursing wageCut dismissal contractEnded : Bool) :
    branch_d7fa891ed120_24 pregnant childbirth nursing wageCut dismissal contractEnded = true ↔
      (pregnant = true ∨ (childbirth = true ∨ nursing = true)) ∧ (wageCut = true ∨ (dismissal = true ∨ contractEnded = true)) := by
  simp [branch_d7fa891ed120_24]
example : branch_d7fa891ed120_24 true false false false false true = true := by decide
example : branch_d7fa891ed120_24 false false false false false true = false := by decide
example : branch_d7fa891ed120_24 false true false false false true = true := by decide
example : branch_d7fa891ed120_24 false false true false false true = true := by decide
example : branch_d7fa891ed120_24 false false true true false false = true := by decide
example : branch_d7fa891ed120_24 false false true false false false = false := by decide
example : branch_d7fa891ed120_24 false false true false true false = true := by decide

end LocalLaw.«山西省».Rev24

namespace LocalLaw.«山西省».Rev26

/- 原文 · 登记版本节选
第二十六条　县级以上人民政府应当将婴幼儿照护服务纳入经济社会发展规划……完善土地、住房、财政、金融、人才等支持措施……鼓励和引导社会力量兴办托育机构，支持幼儿园和机关、企业事业单位、社区提供托育服务，支持……
-/
-- 县级以上政府将照护纳入发展规划并落实支持和多元供给
def branch_d7fa891ed120_26 (countyOrHigher childcareInPlan supportMeasures diverseProvision : Bool) : Bool :=
  countyOrHigher && (childcareInPlan && (supportMeasures && diverseProvision))

theorem rule_d7fa891ed120_26 (countyOrHigher childcareInPlan supportMeasures diverseProvision : Bool) :
    branch_d7fa891ed120_26 countyOrHigher childcareInPlan supportMeasures diverseProvision = true ↔
      countyOrHigher = true ∧ (childcareInPlan = true ∧ (supportMeasures = true ∧ diverseProvision = true)) := by
  simp [branch_d7fa891ed120_26]
example : branch_d7fa891ed120_26 true true true true = true := by decide
example : branch_d7fa891ed120_26 false true true true = false := by decide
example : branch_d7fa891ed120_26 true false true true = false := by decide
example : branch_d7fa891ed120_26 true true false true = false := by decide
example : branch_d7fa891ed120_26 true true true false = false := by decide

end LocalLaw.«山西省».Rev26

namespace LocalLaw.«山西省».Rev27

/- 原文 · 登记版本节选
第二十七条　托育机构的设置和服务应当符合托育服务相关标准和规范，并……县级以上人民政府应当加强对托育机构的监管，建立健全登记备案、信息公示、评估、应急处置等监管制度……
-/
-- 托育机构设置服务达标及向县级卫生健康部门依法备案
def branch_d7fa891ed120_27 (childcareProvider meetsStandards countyHealthFiling : Bool) : Bool :=
  childcareProvider && (meetsStandards && countyHealthFiling)

theorem rule_d7fa891ed120_27 (childcareProvider meetsStandards countyHealthFiling : Bool) :
    branch_d7fa891ed120_27 childcareProvider meetsStandards countyHealthFiling = true ↔
      childcareProvider = true ∧ (meetsStandards = true ∧ countyHealthFiling = true) := by
  simp [branch_d7fa891ed120_27]
example : branch_d7fa891ed120_27 true true true = true := by decide
example : branch_d7fa891ed120_27 false true true = false := by decide
example : branch_d7fa891ed120_27 true false true = false := by decide
example : branch_d7fa891ed120_27 true true false = false := by decide

end LocalLaw.«山西省».Rev27

namespace LocalLaw.«山西省».Rev28

/- 原文 · 登记版本节选
第二十八条　县级以上人民政府应当在城乡社区建设改造中……建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施。公共场所……应当按照规定配置母婴设施……
-/
-- 城乡社区建设改造时配套与常住人口相适应的活动场所和设施
def branch_d7fa891ed120_28 (countyOrHigher communityWorks capacityMatched activitySpace facilities : Bool) : Bool :=
  countyOrHigher && (communityWorks && (capacityMatched && (activitySpace && facilities)))

theorem rule_d7fa891ed120_28 (countyOrHigher communityWorks capacityMatched activitySpace facilities : Bool) :
    branch_d7fa891ed120_28 countyOrHigher communityWorks capacityMatched activitySpace facilities = true ↔
      countyOrHigher = true ∧ (communityWorks = true ∧ (capacityMatched = true ∧ (activitySpace = true ∧ facilities = true))) := by
  simp [branch_d7fa891ed120_28]
example : branch_d7fa891ed120_28 true true true true true = true := by decide
example : branch_d7fa891ed120_28 false true true true true = false := by decide
example : branch_d7fa891ed120_28 true false true true true = false := by decide
example : branch_d7fa891ed120_28 true true false true true = false := by decide
example : branch_d7fa891ed120_28 true true true false true = false := by decide
example : branch_d7fa891ed120_28 true true true true false = false := by decide

end LocalLaw.«山西省».Rev28

namespace LocalLaw.«山西省».Rev29

/- 原文 · 登记版本节选
第二十九条　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力。医疗卫生机构应当按照规定为婴幼儿家庭开展预防接种、疾病防控等服务，提供膳食营养、生长发育等……
-/
-- 县级以上政府向婴幼儿家庭提供支持和指导
def branch_d7fa891ed120_29 (countyOrHigher familySupport familyGuidance : Bool) : Bool :=
  countyOrHigher && (familySupport && familyGuidance)

theorem rule_d7fa891ed120_29 (countyOrHigher familySupport familyGuidance : Bool) :
    branch_d7fa891ed120_29 countyOrHigher familySupport familyGuidance = true ↔
      countyOrHigher = true ∧ (familySupport = true ∧ familyGuidance = true) := by
  simp [branch_d7fa891ed120_29]
example : branch_d7fa891ed120_29 true true true = true := by decide
example : branch_d7fa891ed120_29 false true true = false := by decide
example : branch_d7fa891ed120_29 true false true = false := by decide
example : branch_d7fa891ed120_29 true true false = false := by decide

end LocalLaw.«山西省».Rev29

namespace LocalLaw.«山西省».Rev30

/- 原文 · 登记版本节选
第三十条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育或者依法只收养一个子女的夫妻，领取《独生子女父母光荣证》的，享受下列奖励和优待……周岁止，非农业人口从领取《独生子女父母光荣证》起到独生子女……
-/
-- 独生子女政策期间符合终身生育或收养限定且领证的奖励优待范围
def branch_d7fa891ed120_30 (policyPeriod voluntaryOnlyBirth lawfulOnlyAdoption certificate : Bool) : Bool :=
  policyPeriod && ((voluntaryOnlyBirth || lawfulOnlyAdoption) && certificate)

theorem rule_d7fa891ed120_30 (policyPeriod voluntaryOnlyBirth lawfulOnlyAdoption certificate : Bool) :
    branch_d7fa891ed120_30 policyPeriod voluntaryOnlyBirth lawfulOnlyAdoption certificate = true ↔
      policyPeriod = true ∧ ((voluntaryOnlyBirth = true ∨ lawfulOnlyAdoption = true) ∧ certificate = true) := by
  simp [branch_d7fa891ed120_30]
example : branch_d7fa891ed120_30 true false true true = true := by decide
example : branch_d7fa891ed120_30 false false true true = false := by decide
example : branch_d7fa891ed120_30 true true false true = true := by decide
example : branch_d7fa891ed120_30 true false false true = false := by decide
example : branch_d7fa891ed120_30 true false true false = false := by decide

end LocalLaw.«山西省».Rev30

namespace LocalLaw.«山西省».Rev31

/- 原文 · 登记版本节选
第三十一条　……条规定享受奖励和优待的夫妻，一方或者双方为农业人口的，还享受下列优待……在项目、资金、技术等方面予以扶持……水利、科技、供销等部门在技术服务、提供信息、农业生产资料供应等方面予以优待；（三）在劳务输出或者招工时，同等条件下……
-/
-- 符合第三十条且至少一方属农业人口的项目、资金及技术优先扶持
def branch_d7fa891ed120_31 (articleThirty eitherRural projectPriority fundingPriority technicalPriority : Bool) : Bool :=
  articleThirty && (eitherRural && (projectPriority && (fundingPriority && technicalPriority)))

theorem rule_d7fa891ed120_31 (articleThirty eitherRural projectPriority fundingPriority technicalPriority : Bool) :
    branch_d7fa891ed120_31 articleThirty eitherRural projectPriority fundingPriority technicalPriority = true ↔
      articleThirty = true ∧ (eitherRural = true ∧ (projectPriority = true ∧ (fundingPriority = true ∧ technicalPriority = true))) := by
  simp [branch_d7fa891ed120_31]
example : branch_d7fa891ed120_31 true true true true true = true := by decide
example : branch_d7fa891ed120_31 false true true true true = false := by decide
example : branch_d7fa891ed120_31 true false true true true = false := by decide
example : branch_d7fa891ed120_31 true true false true true = false := by decide
example : branch_d7fa891ed120_31 true true true false true = false := by decide
example : branch_d7fa891ed120_31 true true true true false = false := by decide

end LocalLaw.«山西省».Rev31

namespace LocalLaw.«山西省».Rev32

/- 原文 · 登记版本节选
第三十二条　在国家提倡一对夫妻生育一个子女期间，夫妻符合规定可以生育第二个子女，但自愿终身只生育一个子女，领取《独生子女父母光荣证》且子女满……元的一次性奖励金；夫妻双方均为农业人口的……
-/
-- 政策期间可生二孩而自愿终身只育一孩、持证、子女满十周岁且双方均农业人口的特别奖励分支
def branch_d7fa891ed120_32 (policyPeriod allowedSecond voluntaryOnlyChild certificate ageTen bothRural : Bool) : Bool :=
  policyPeriod && (allowedSecond && (voluntaryOnlyChild && (certificate && (ageTen && bothRural))))

theorem rule_d7fa891ed120_32 (policyPeriod allowedSecond voluntaryOnlyChild certificate ageTen bothRural : Bool) :
    branch_d7fa891ed120_32 policyPeriod allowedSecond voluntaryOnlyChild certificate ageTen bothRural = true ↔
      policyPeriod = true ∧ (allowedSecond = true ∧ (voluntaryOnlyChild = true ∧ (certificate = true ∧ (ageTen = true ∧ bothRural = true)))) := by
  simp [branch_d7fa891ed120_32]
example : branch_d7fa891ed120_32 true true true true true true = true := by decide
example : branch_d7fa891ed120_32 false true true true true true = false := by decide
example : branch_d7fa891ed120_32 true false true true true true = false := by decide
example : branch_d7fa891ed120_32 true true false true true true = false := by decide
example : branch_d7fa891ed120_32 true true true false true true = false := by decide
example : branch_d7fa891ed120_32 true true true true false true = false := by decide
example : branch_d7fa891ed120_32 true true true true true false = false := by decide

end LocalLaw.«山西省».Rev32

namespace LocalLaw.«山西省».Rev33

/- 原文 · 登记版本节选
第三十三条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育或者依法只收养一个子女，且领取《独生子女父母光荣证》的夫妻，独生子女死亡或者被依法鉴定为二级以上残疾的，由人民政府按照……
-/
-- 已满足本条前段政策期间、生育收养与领证条件时，一次性补助的死亡或法定残疾等级条件
def branch_d7fa891ed120_33 (eligibleCertificate childDied gradeTwoOrAbove : Bool) : Bool :=
  eligibleCertificate && (childDied || gradeTwoOrAbove)

theorem rule_d7fa891ed120_33 (eligibleCertificate childDied gradeTwoOrAbove : Bool) :
    branch_d7fa891ed120_33 eligibleCertificate childDied gradeTwoOrAbove = true ↔
      eligibleCertificate = true ∧ (childDied = true ∨ gradeTwoOrAbove = true) := by
  simp [branch_d7fa891ed120_33]
example : branch_d7fa891ed120_33 true false true = true := by decide
example : branch_d7fa891ed120_33 false false true = false := by decide
example : branch_d7fa891ed120_33 true true false = true := by decide
example : branch_d7fa891ed120_33 true false false = false := by decide

end LocalLaw.«山西省».Rev33

namespace LocalLaw.«山西省».Rev34

/- 原文 · 登记版本节选
第三十四条　夫妻双方均为农业人口，在国家提倡一对夫妻生育两个子女之前，符合计划生育法律、法规和政策规定生育，在国家提倡一对夫妻生育两个子女之后没有生育或者收养子女且具有下列情形之一……
-/
-- 双方均农业人口，在二孩政策前依法生育、其后未再生育收养，年满六十且符合所列情形。国家另有规定时排除本分支
def branch_d7fa891ed120_34 (bothRural compliantBefore noBirthAfter noAdoptionAfter listedCase ageSixty otherStateRule : Bool) : Bool :=
  bothRural && (compliantBefore && (noBirthAfter && (noAdoptionAfter && (listedCase && (ageSixty && !otherStateRule)))))

theorem rule_d7fa891ed120_34 (bothRural compliantBefore noBirthAfter noAdoptionAfter listedCase ageSixty otherStateRule : Bool) :
    branch_d7fa891ed120_34 bothRural compliantBefore noBirthAfter noAdoptionAfter listedCase ageSixty otherStateRule = true ↔
      bothRural = true ∧ (compliantBefore = true ∧ (noBirthAfter = true ∧ (noAdoptionAfter = true ∧ (listedCase = true ∧ (ageSixty = true ∧ otherStateRule = false))))) := by
  simp [branch_d7fa891ed120_34]
example : branch_d7fa891ed120_34 true true true true true true false = true := by decide
example : branch_d7fa891ed120_34 false true true true true true false = false := by decide
example : branch_d7fa891ed120_34 true false true true true true false = false := by decide
example : branch_d7fa891ed120_34 true true false true true true false = false := by decide
example : branch_d7fa891ed120_34 true true true false true true false = false := by decide
example : branch_d7fa891ed120_34 true true true true false true false = false := by decide
example : branch_d7fa891ed120_34 true true true true true false false = false := by decide
example : branch_d7fa891ed120_34 true true true true true true true = false := by decide

end LocalLaw.«山西省».Rev34

namespace LocalLaw.«山西省».Rev35
open LocalLaw.Designations

/- 原文 · 登记版本节选
第三十五条　独生子女父母奖励费、一次性奖励金、特别扶助金以及奖励扶助金的具体发放办法由省人民政府制定。
-/
-- 仅核对节选中的制定编制主体。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_35 : Rule := ⟨"独生子女父母奖励费、一次性奖励金、特别扶助金以及奖励扶助金的具体发放办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d7fa891ed120_35 (e : Evidence) :
    review check_d7fa891ed120_35 e = .missing ↔ gap check_d7fa891ed120_35 e :=
  gap_iff check_d7fa891ed120_35 e
example : tests check_d7fa891ed120_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.«山西省».Rev35

namespace LocalLaw.«山西省».Rev36

/- 原文 · 登记版本节选
第三十六条　夫妻领取《独生子女父母光荣证》，享受各项优待和奖励后生育或者收养第二个子女的，收回证件，并从生育或者收养第二个子女之月起停止享受……
-/
-- 已领证并享受待遇后生育或收养第二个子女，收证并自当月停享
def branch_d7fa891ed120_36 (certified benefitsReceived secondBirth secondAdoption : Bool) : Bool :=
  certified && (benefitsReceived && (secondBirth || secondAdoption))

theorem rule_d7fa891ed120_36 (certified benefitsReceived secondBirth secondAdoption : Bool) :
    branch_d7fa891ed120_36 certified benefitsReceived secondBirth secondAdoption = true ↔
      certified = true ∧ (benefitsReceived = true ∧ (secondBirth = true ∨ secondAdoption = true)) := by
  simp [branch_d7fa891ed120_36]
example : branch_d7fa891ed120_36 true true false true = true := by decide
example : branch_d7fa891ed120_36 false true false true = false := by decide
example : branch_d7fa891ed120_36 true false false true = false := by decide
example : branch_d7fa891ed120_36 true true true false = true := by decide
example : branch_d7fa891ed120_36 true true false false = false := by decide

end LocalLaw.«山西省».Rev36

namespace LocalLaw.«山西省».Rev37

/- 原文 · 登记版本节选
第三十七条　完成人口和计划生育工作目标管理责任指标的人民政府及其主要负责人，以及在人口和计划生育工作中做出显著成绩的单位和个人，由上级人民政府……按照有关规定给予奖励……
-/
-- 上级政府奖励的达标政府及主要负责人、显著成绩单位或个人两类
def branch_d7fa891ed120_37 (government leadOfficer targetMet unitOrPerson outstanding : Bool) : Bool :=
  ((government || leadOfficer) && targetMet) || (unitOrPerson && outstanding)

theorem rule_d7fa891ed120_37 (government leadOfficer targetMet unitOrPerson outstanding : Bool) :
    branch_d7fa891ed120_37 government leadOfficer targetMet unitOrPerson outstanding = true ↔
      ((government = true ∨ leadOfficer = true) ∧ targetMet = true) ∨ (unitOrPerson = true ∧ outstanding = true) := by
  simp [branch_d7fa891ed120_37]
example : branch_d7fa891ed120_37 true false true false false = true := by decide
example : branch_d7fa891ed120_37 false false true false false = false := by decide
example : branch_d7fa891ed120_37 false true true false false = true := by decide
example : branch_d7fa891ed120_37 false true false false false = false := by decide
example : branch_d7fa891ed120_37 false false false true true = true := by decide
example : branch_d7fa891ed120_37 false false false false true = false := by decide
example : branch_d7fa891ed120_37 false false false true false = false := by decide

end LocalLaw.«山西省».Rev37

namespace LocalLaw.«山西省».Rev38
open LocalLaw.Conditional

/- 原文 · 登记版本节选
第三十八条　……县级以上人民政府及其部门制定与人口有关的规范性文件时，应当统筹考虑人口和计划生育工作。
-/
-- 仅核对节选中的阶段义务。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_38 : Clause := .duty "县级以上人民政府及其部门制定与人口有关的规范性文件时" "" "统筹考虑人口和计划生育工作"
theorem rule_d7fa891ed120_38 (f : Key → Fact) :
    evaluate check_d7fa891ed120_38 f = .opposed ↔ Opposed check_d7fa891ed120_38 f :=
  opposed_iff _ _
example : probes check_d7fa891ed120_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.«山西省».Rev38

namespace LocalLaw.«山西省».Rev39

/- 原文 · 登记版本节选
第三十九条　县级以上人民政府应当建立人口……信息资源共享制度……部门应当加强协作……
-/
-- 县级以上政府建立信息共享制度，列明部门加强协作
def branch_d7fa891ed120_39 (countyOrHigher sharingSystem namedAgencies cooperate : Bool) : Bool :=
  countyOrHigher && (sharingSystem && (namedAgencies && cooperate))

theorem rule_d7fa891ed120_39 (countyOrHigher sharingSystem namedAgencies cooperate : Bool) :
    branch_d7fa891ed120_39 countyOrHigher sharingSystem namedAgencies cooperate = true ↔
      countyOrHigher = true ∧ (sharingSystem = true ∧ (namedAgencies = true ∧ cooperate = true)) := by
  simp [branch_d7fa891ed120_39]
example : branch_d7fa891ed120_39 true true true true = true := by decide
example : branch_d7fa891ed120_39 false true true true = false := by decide
example : branch_d7fa891ed120_39 true false true true = false := by decide
example : branch_d7fa891ed120_39 true true false true = false := by decide
example : branch_d7fa891ed120_39 true true true false = false := by decide

end LocalLaw.«山西省».Rev39

namespace LocalLaw.«山西省».Rev40

/- 原文 · 登记版本节选
第四十条　乡（镇）人民政府、街道办事处应当……人口和计划生育工作专职人员，负责人口和计划生育的具体工作。城市建立属地管理、单位负责、居民自治、社区服务的人口和计划生育服务和管理机制……
-/
-- 乡镇或街道配备至少一名专职人员，人数和专职身份须对应
def branch_d7fa891ed120_40 (township streetOffice fullTime atLeastOne : Bool) : Bool :=
  (township || streetOffice) && (fullTime && atLeastOne)

theorem rule_d7fa891ed120_40 (township streetOffice fullTime atLeastOne : Bool) :
    branch_d7fa891ed120_40 township streetOffice fullTime atLeastOne = true ↔
      (township = true ∨ streetOffice = true) ∧ (fullTime = true ∧ atLeastOne = true) := by
  simp [branch_d7fa891ed120_40]
example : branch_d7fa891ed120_40 true false true true = true := by decide
example : branch_d7fa891ed120_40 false false true true = false := by decide
example : branch_d7fa891ed120_40 false true true true = true := by decide
example : branch_d7fa891ed120_40 false true false true = false := by decide
example : branch_d7fa891ed120_40 false true true false = false := by decide

end LocalLaw.«山西省».Rev40

namespace LocalLaw.«山西省».Rev41
open LocalLaw.Branches

/- 原文 · 登记版本节选
第四十一条　各级人民政府及其工作人员应当按照法律、法规规定的职责和程序开展人口和计划生育工作，不得侵犯公民的合法权益。……
-/
-- 仅核对节选中的义务与禁止。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_41 : Branch := ⟨.db, "", "各级人民政府及其工作人员", "按照法律、法规规定的职责和程序开展人口和计划生育工作", "侵犯公民的合法权益"⟩
theorem rule_d7fa891ed120_41 (e) :
    evaluate check_d7fa891ed120_41 e = .opposed ↔ Violated check_d7fa891ed120_41 e :=
  conflict_iff _ _
example : tests check_d7fa891ed120_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.«山西省».Rev41

namespace LocalLaw.«山西省».Rev42

/- 原文 · 登记版本节选
第四十二条　……律、法规，将人口和计划生育工作纳入村（居）民自治内容，教育和督促村（居）民履行计划生育义务……人口和计划生育服务员，承办人口和计划生育的具体工作。村民委员会人口和计划生育服务员的报酬应当不低于所在村民委员会的主要负责人报……
-/
-- 村居委会宣传、纳入自治和教育督促的并列职责
def branch_d7fa891ed120_42 (village urbanCommittee publicity selfGovernance education supervision : Bool) : Bool :=
  (village || urbanCommittee) && (publicity && (selfGovernance && (education && supervision)))

theorem rule_d7fa891ed120_42 (village urbanCommittee publicity selfGovernance education supervision : Bool) :
    branch_d7fa891ed120_42 village urbanCommittee publicity selfGovernance education supervision = true ↔
      (village = true ∨ urbanCommittee = true) ∧ (publicity = true ∧ (selfGovernance = true ∧ (education = true ∧ supervision = true))) := by
  simp [branch_d7fa891ed120_42]
example : branch_d7fa891ed120_42 true false true true true true = true := by decide
example : branch_d7fa891ed120_42 false false true true true true = false := by decide
example : branch_d7fa891ed120_42 false true true true true true = true := by decide
example : branch_d7fa891ed120_42 false true false true true true = false := by decide
example : branch_d7fa891ed120_42 false true true false true true = false := by decide
example : branch_d7fa891ed120_42 false true true true false true = false := by decide
example : branch_d7fa891ed120_42 false true true true true false = false := by decide

end LocalLaw.«山西省».Rev42

namespace LocalLaw.«山西省».Rev43
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 原文 · 登记版本节选
第四十三条　机关、社会团体、企业事业单位和其他组织的人口和计划生育工作，由其法定代表人或者主要负责人负责。……
-/
-- 仅核对节选中的明列事项的承办核对。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_43 : Rule :=
  ⟨"机关、社会团体、企业事业单位和其他组织的人口和计划生育工作", .matter, "其法定代表人或者主要负责人负责"⟩
theorem rule_d7fa891ed120_43 (e : Evidence) :
    review check_d7fa891ed120_43 e = .recorded ↔ e.scope check_d7fa891ed120_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d7fa891ed120_43 e = .yes ∧ e.office check_d7fa891ed120_43.handling = .yes ∧
      e.action check_d7fa891ed120_43.handling = .yes :=
  recorded_iff check_d7fa891ed120_43 e
example : tests check_d7fa891ed120_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.«山西省».Rev43

namespace LocalLaw.«山西省».Rev44
open LocalLaw.Reach

/- 原文 · 登记版本节选
第四十四条　……任何组织和个人不得虚报、瞒报、伪造、篡改人口和计划生育统计数据。
-/
-- 仅核对节选中的普遍禁止。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_44 : Rule := ⟨.publicActors, "任何组织和个人", "虚报、瞒报、伪造、篡改人口和计划生育统计数据", true⟩
theorem rule_d7fa891ed120_44 (xs : List Entry) :
    review check_d7fa891ed120_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7fa891ed120_44 x :=
  witness _ _
example : tests check_d7fa891ed120_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.«山西省».Rev44

namespace LocalLaw.«山西省».Rev45

/- 原文 · 登记版本节选
第四十五条　……有下列行为之一的，由县级以上人民政府卫生健康主管部门责令改正，给予警告，没收违法所得；违法所得一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不……
-/
-- 列明违法行为由县级以上卫生健康部门责改、警告并没收违法所得，金额分支另核
def branch_d7fa891ed120_45 (violation listedAct countyHealth correction warning confiscateProceeds : Bool) : Bool :=
  violation && (listedAct && (countyHealth && (correction && (warning && confiscateProceeds))))

theorem rule_d7fa891ed120_45 (violation listedAct countyHealth correction warning confiscateProceeds : Bool) :
    branch_d7fa891ed120_45 violation listedAct countyHealth correction warning confiscateProceeds = true ↔
      violation = true ∧ (listedAct = true ∧ (countyHealth = true ∧ (correction = true ∧ (warning = true ∧ confiscateProceeds = true)))) := by
  simp [branch_d7fa891ed120_45]
example : branch_d7fa891ed120_45 true true true true true true = true := by decide
example : branch_d7fa891ed120_45 false true true true true true = false := by decide
example : branch_d7fa891ed120_45 true false true true true true = false := by decide
example : branch_d7fa891ed120_45 true true false true true true = false := by decide
example : branch_d7fa891ed120_45 true true true false true true = false := by decide
example : branch_d7fa891ed120_45 true true true true false true = false := by decide
example : branch_d7fa891ed120_45 true true true true true false = false := by decide

end LocalLaw.«山西省».Rev45

namespace LocalLaw.«山西省».Rev46

/- 原文 · 登记版本节选
第四十六条　托育机构违反托育服务相关标准和规范的，由卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元……
-/
-- 违反托育标准且经责改拒改时的罚款前件，严重情节另核
def branch_d7fa891ed120_46 (childcareProvider breach correctionOrder refused : Bool) : Bool :=
  childcareProvider && (breach && (correctionOrder && refused))

theorem rule_d7fa891ed120_46 (childcareProvider breach correctionOrder refused : Bool) :
    branch_d7fa891ed120_46 childcareProvider breach correctionOrder refused = true ↔
      childcareProvider = true ∧ (breach = true ∧ (correctionOrder = true ∧ refused = true)) := by
  simp [branch_d7fa891ed120_46]
example : branch_d7fa891ed120_46 true true true true = true := by decide
example : branch_d7fa891ed120_46 false true true true = false := by decide
example : branch_d7fa891ed120_46 true false true true = false := by decide
example : branch_d7fa891ed120_46 true true false true = false := by decide
example : branch_d7fa891ed120_46 true true true false = false := by decide

end LocalLaw.«山西省».Rev46

namespace LocalLaw.«山西省».Rev47

/- 原文 · 登记版本节选
第四十七条　……不履行协助人口和计划生育管理义务的……由县级以上人民政府责令改正，并给予通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分……
-/
-- 不履行协助义务由县级以上政府责改并通报批评，人员责任另核
def branch_d7fa891ed120_47 (assistanceDue nonperformance countyGovt correction publicCriticism : Bool) : Bool :=
  assistanceDue && (nonperformance && (countyGovt && (correction && publicCriticism)))

theorem rule_d7fa891ed120_47 (assistanceDue nonperformance countyGovt correction publicCriticism : Bool) :
    branch_d7fa891ed120_47 assistanceDue nonperformance countyGovt correction publicCriticism = true ↔
      assistanceDue = true ∧ (nonperformance = true ∧ (countyGovt = true ∧ (correction = true ∧ publicCriticism = true))) := by
  simp [branch_d7fa891ed120_47]
example : branch_d7fa891ed120_47 true true true true true = true := by decide
example : branch_d7fa891ed120_47 false true true true true = false := by decide
example : branch_d7fa891ed120_47 true false true true true = false := by decide
example : branch_d7fa891ed120_47 true true false true true = false := by decide
example : branch_d7fa891ed120_47 true true true false true = false := by decide
example : branch_d7fa891ed120_47 true true true true false = false := by decide

end LocalLaw.«山西省».Rev47

namespace LocalLaw.«山西省».Rev48
open LocalLaw.Numeric

/- 原文 · 登记版本节选
第四十八条　本条例自公布之日起施行。
-/
-- 只比较所引起算日，公布事件由外部提供。起算日不代表修正时间或现行效力。
def check_d7fa891ed120_48 (published day : Nat) := reached published day
theorem rule_d7fa891ed120_48 (published d later : Nat) (h : check_d7fa891ed120_48 published d) (le : d ≤ later) :
    check_d7fa891ed120_48 published later := reached_later h le
example : ¬ check_d7fa891ed120_48 20240229 20240228 := by
  unfold check_d7fa891ed120_48 reached
  decide
example : check_d7fa891ed120_48 20240229 20240229 ∧ check_d7fa891ed120_48 20240229 20240301 := by
  unfold check_d7fa891ed120_48 reached
  decide

end LocalLaw.«山西省».Rev48
