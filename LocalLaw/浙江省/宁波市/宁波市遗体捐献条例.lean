import Std

/- 《宁波市遗体捐献条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-08-17，施行日 2020-08-17
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市遗体捐献条例»

/- 原文
第十一条　办理遗体捐献登记手续时应当填写遗体捐献登记表。遗体捐献登记表应当载明下列主要事项：
（一）捐献遗体全部或者角膜及其用途；
（二）遗体捐献执行人的姓名、联系方式及同意执行的意见；
（三）遗体捐献的接受单位；
（四）遗体利用后的火化及处理。
捐献人可以在遗体捐献登记表上注明遗体捐献保密的要求，登记机构应当履行保密义务。
登记机构应当告知捐献人和执行人有关遗体捐献的程序与事项，指导填写表格，发放捐献登记卡，捐献后颁发捐献纪念证书。
-/

/- 第二款保密义务。捐献人在登记表上注明保密要求时，登记机构应履行保密义务 -/
def RegistrationConfidentialitySatisfied
    (recordedRequest institutionKeptConfidential : Prop) : Prop :=
  recordedRequest → institutionKeptConfidential

theorem recordedRequestRequiresConfidentiality
    {recordedRequest institutionKeptConfidential : Prop}
    (request : recordedRequest)
    (h : RegistrationConfidentialitySatisfied recordedRequest institutionKeptConfidential) :
    institutionKeptConfidential :=
  h request

example : RegistrationConfidentialitySatisfied True True := by
  intro _
  trivial

example : ¬ RegistrationConfidentialitySatisfied True False := by
  intro h
  exact h trivial

/- 原文
第十二条　遗体捐献的执行人由捐献人的近亲属担任，没有近亲属或者近亲属不愿担任执行人的，也可以由在工作上、生活上有密切关系的其他自然人或者捐献人生前所在单位、居住地的居(村)民委员会、养老机构和其他有关单位担任执行人。
自然人生前未表示不同意捐献，该自然人死亡后，其配偶、成年子女、父母共同决定捐献遗体的，遗体捐献的执行人由其配偶、成年子女、父母担任。
-/

/- 第一款执行人备选资格。在没有近亲属或近亲属不愿担任时，符合关系或单位类别的备选人可以担任执行人 -/
def AlternativeExecutorEligible
    (hasRelative relativeDeclines closeNaturalPerson qualifyingOrganization : Bool) : Bool :=
  (!hasRelative || relativeDeclines) && (closeNaturalPerson || qualifyingOrganization)

theorem willingRelativeClosesFallback (closeNaturalPerson qualifyingOrganization : Bool) :
    AlternativeExecutorEligible true false closeNaturalPerson qualifyingOrganization = false :=
  rfl

example : AlternativeExecutorEligible false false true false = true := rfl
example : AlternativeExecutorEligible true true false true = true := rfl
example : AlternativeExecutorEligible false false false false = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市遗体捐献条例»


/- 《宁波市遗体捐献条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-08-17，施行日 2020-08-17
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市遗体捐献条例».Extra17

/- 原文
第十七条　从事遗体捐献登记、接受工作的人员应当具备有关法律知识和专业知识，遵守操作规程和职业道德，实行规范、文明服务。
-/

/- 捐献登记接收人员要求。从事登记和接受者须具备法律专业知识、遵守规程与职业道德并规范文明服务。 -/
def bodyDonationPersonnelCompliance (handlesDonationRegistrationOrAcceptance relevantLegalKnowledge professionalKnowledge followsProcedures professionalEthics standardCivilService : Bool) : Bool :=
  !(handlesDonationRegistrationOrAcceptance) || (relevantLegalKnowledge && professionalKnowledge && followsProcedures && professionalEthics && standardCivilService)
theorem bodyDonationPersonnelComplianceRequired (relevantLegalKnowledge professionalKnowledge followsProcedures professionalEthics standardCivilService : Bool) :
    bodyDonationPersonnelCompliance true relevantLegalKnowledge professionalKnowledge followsProcedures professionalEthics standardCivilService = true ↔ relevantLegalKnowledge = true ∧ professionalKnowledge = true ∧ followsProcedures = true ∧ professionalEthics = true ∧ standardCivilService = true := by
  simp [bodyDonationPersonnelCompliance, Bool.and_eq_true, and_assoc]
example : bodyDonationPersonnelCompliance true true true true true true = true := by decide
example : bodyDonationPersonnelCompliance true false true true true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市遗体捐献条例».Extra17
