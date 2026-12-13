import Std

/- 《哈尔滨市养犬管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2018-12-27，施行日 2018-12-27
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市养犬管理条例»

/- 原文
第十一条　卫生行政管理部门负责人间狂犬病疫情监控、人间狂犬病防治知识宣传和人用狂犬疫苗预防接种的管理。
-/

/- 行政职责归属。卫生行政管理部门负责条文列明的监控、宣传及接种管理。 -/
inductive AdministrativeFunction where
  | monitoring | publicEducation | vaccinationAdministration

def responsibleDepartment : AdministrativeFunction → String
  | .monitoring | .publicEducation | .vaccinationAdministration => "卫生行政管理部门"

theorem listedFunctionsBelongToHealthAdministration (task : AdministrativeFunction) :
    responsibleDepartment task = "卫生行政管理部门" := by
  cases task <;> rfl

example : responsibleDepartment .publicEducation = "卫生行政管理部门" := rfl
example : responsibleDepartment .vaccinationAdministration ≠ "公安机关" := by decide

/- 原文
第十七条　养犬实行免疫、登记和年检制度。
逐步实现养犬的免疫、登记、年检在同一场所办理。
-/

/- 养犬行政制度。列明免疫、登记及年检三项制度，并提出逐步实现同一场所办理。 -/
inductive Procedure where
  | immunization | registration | annualInspection | other
  deriving DecidableEq

def coLocationGoal (procedure : Procedure) : Bool :=
  decide (procedure ∈ [Procedure.immunization, .registration, .annualInspection])

theorem allListedProceduresHaveCoLocationGoal :
    coLocationGoal .immunization = true ∧ coLocationGoal .registration = true ∧
    coLocationGoal .annualInspection = true := by decide

example : coLocationGoal .registration = true := by decide
example : coLocationGoal .other = false := by decide

/- 原文
第十八条　养犬人应当按期到动物疫病预防控制机构或者其委托的动物诊疗机构为犬只注射狂犬病疫苗，领取犬只免疫证明。
初生幼犬三月龄时进行狂犬病初次免疫，十二月龄时进行第二次免疫，以后每年免疫一次；其它疫病的免疫按照有关规定处理。
-/

/- 免疫证明行政事项。仅表达养犬人按本条办理后领取犬只免疫证明。 -/
def certificateToCollect (procedureCompleted : Bool) : Option String :=
  if procedureCompleted then some "犬只免疫证明" else none

theorem completedProcedureCallsForImmunizationCertificate :
    certificateToCollect true = some "犬只免疫证明" := rfl

example : certificateToCollect true ≠ some "养犬登记证书" := by decide
example : certificateToCollect false = none := rfl

/- 原文
第二十六条　养犬人应当于养犬登记证书期满前三十日内，携带犬只、养犬登记证书和犬只免疫证明到公安机关进行年度审验。
-/

/- 年度审验的办理期限和材料。在登记证期满前三十日内携带犬只、登记证书和免疫证明向公安机关办理。 -/
def annualInspectionSubmission (daysBeforeExpiry : Nat)
    (dog registration certificate : Bool) : Bool :=
  decide (0 < daysBeforeExpiry ∧ daysBeforeExpiry ≤ 30) && dog && registration && certificate

theorem dayThirtyAcceptedWithAllRequiredItems :
    annualInspectionSubmission 30 true true true = true := by decide

example : annualInspectionSubmission 31 true true true = false := by decide
example : annualInspectionSubmission 1 true true false = false := by decide

/- 原文
第三十五条　本条例第三十六条第（七）项、第三十七条不适用于饲养导盲犬的盲人和饲养扶助犬的肢体重残人。
-/

/- 导盲犬及扶助犬例外。盲人饲养导盲犬或肢体重残人饲养扶助犬时，列明两项规定不适用。 -/
inductive Provision where
  | article36Item7 | article37 | other
  deriving DecidableEq

def exempt (blind guideDog severePhysicalDisability assistanceDog : Bool)
    (provision : Provision) : Bool :=
  ((blind && guideDog) || (severePhysicalDisability && assistanceDog)) &&
    decide (provision ∈ [Provision.article36Item7, .article37])

theorem eitherQualifiedPairExemptsBothListedProvisions :
    exempt true true false false .article36Item7 = true ∧
    exempt false false true true .article37 = true := by decide

example : exempt true true false false .article37 = true := by decide
example : exempt true false false false .article37 = false := by decide

/- 原文
第四十二条　从事犬只销售、培训、展览、表演等经营活动，应当符合《中华人民共和国动物防疫法》、《黑龙江省动物防疫条例》规定的条件，依法办理相关许可、登记、证明，并向经营场所地的区、县（市）公安机关备案。
-/

/- 犬只经营活动手续。依法满足相关条件并办理相关许可、登记及证明，还须向经营场所所在地相应公安机关备案。 -/
def businessRequirementsMet
    (statutoryConditions requiredFormalities localPublicSecurityFiling : Bool) : Bool :=
  statutoryConditions && requiredFormalities && localPublicSecurityFiling

theorem qualifyingBusinessAlsoNeedsLocalFiling (filing : Bool) :
    businessRequirementsMet true true filing = filing := rfl

example : businessRequirementsMet true true true = true := rfl
example : businessRequirementsMet true true false = false := rfl

/- 原文
第四十八条　犬只伤害他人的，养犬人应当在二十四小时内将伤人犬只送到留检机构，由动物疫病预防控制机构进行传染病检验。
动物疫病预防控制机构应当将检验情况报送公安机关，由公安机关载入犬只登记电子档案。
-/

/- 伤人犬只移送与行政记录。伤害他人触发送留检机构的二十四小时期限，检测机构向公安机关报送结果并由公安机关载入登记电子档案。 -/
def transferTimely (injuredOther : Bool) (elapsedHours : Nat) : Bool :=
  injuredOther && decide (elapsedHours ≤ 24)

def resultRecordDuties (resultAvailable : Bool) : List String :=
  if resultAvailable then ["向公安机关报送", "载入犬只登记电子档案"] else []

theorem injuryTransferDeadlineIncludesHourTwentyFour :
    transferTimely true 24 = true := by decide

example : transferTimely true 25 = false := by decide
example : resultRecordDuties true = ["向公安机关报送", "载入犬只登记电子档案"] := rfl

/- 原文
第四十九条　任何单位和个人发现犬只患有或者疑似患有狂犬病、其他严重人畜共患传染性疫病的，应当及时向当地畜牧兽医行政管理部门、动物卫生监督机构报告。
发生狂犬病或者其他严重人畜共患传染性疫病时，畜牧兽医、卫生行政管理部门以及市、县（市）人民政府应当按照《[中华人民共和国动物防疫法](http://baike.baidu.com/view/84085.htm)》、《[中华人民共和国传染病防治法](http://baike.baidu.com/view/84083.htm)》、《[中华人民共和国突发事件应对法](http://baike.baidu.com/view/1177495.htm)》的有关规定，立即采取相关处理措施，控制疫情。
-/

/- 发现疫情时的行政报告。发现犬只确患或疑似患条文列明的疫病，须及时向本地两个主管机构报告。 -/
def reportRecipients (confirmed suspected : Bool) : List String :=
  if confirmed || suspected then ["当地畜牧兽医行政管理部门", "当地动物卫生监督机构"] else []

theorem suspectedListedDiseaseRequiresBothReports :
    reportRecipients false true = ["当地畜牧兽医行政管理部门", "当地动物卫生监督机构"] := rfl

example : reportRecipients true false = reportRecipients false true := rfl
example : reportRecipients false false = [] := rfl

/- 原文
第五十九条　违反本条例规定未将伤人犬只送到留检机构留检的，由公安机关责令改正，拒不改正的，由公安机关将伤人犬只送到留检机构，对养犬人处以一千元罚款。
-/

/- 违反伤人犬留检义务的处理。未送留检时公安机关责令改正，拒不改正才由公安机关送留检并对养犬人处一千元罚款。 -/
def enforcementMeasures (failedToTransfer refusedCorrection : Bool) : List String × Nat :=
  if failedToTransfer then
    if refusedCorrection then (["责令改正", "公安机关送留检"], 1000) else (["责令改正"], 0)
  else ([], 0)

theorem refusalTriggersTransferAndFine :
    enforcementMeasures true true = (["责令改正", "公安机关送留检"], 1000) := rfl

example : enforcementMeasures true false = (["责令改正"], 0) := rfl
example : (enforcementMeasures false false).2 = 0 := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市养犬管理条例»
