import Std

/- 《青岛市畜禽屠宰管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市畜禽屠宰管理条例»

/- 原文
第七条　畜禽屠宰厂的选址，应当符合规划、土地、动物防疫、环境保护、食品卫生等有关法律、法规的规定。
-/

/- 选址的列举合规事项。将规划、土地、动物防疫、环境保护、食品卫生是否符合相关规范作为外部合规结论。 -/
def listedSitingRequirements (planning land animalHealth environment foodHygiene : Bool) :
    Bool :=
  planning && land && animalHealth && environment && foodHygiene

theorem planningComplianceRequired (land animalHealth environment foodHygiene : Bool) :
    listedSitingRequirements false land animalHealth environment foodHygiene = false := by
  simp [listedSitingRequirements]

example : listedSitingRequirements true true true true true = true := by decide
example : listedSitingRequirements true true true false true = false := by decide

/- 原文
第八条　畜禽屠宰厂应当符合下列动物防疫条件：
（一）场所的位置与居民生活区、生活饮用水源地、学校、医院等公共场所的距离符合国务院畜牧兽医主管部门规定的标准；
（二）生产区封闭隔离，工程设计和工艺流程符合动物防疫要求；
（三）有相应的污水、污物、病死动物、染疫动物产品的无害化处理设施设备和清洗消毒设施设备；
（四）有为其服务的动物防疫技术人员；
（五）有完善的动物防疫制度；
（六）具备国务院畜牧兽医主管部门规定的其他动物防疫条件。
-/

/- 人员、制度和其他主管部门条件。仅核对第四至六项中防疫人员、防疫制度与外部规定条件的状态。 -/
def modeledPreventionConditions (staff establishedSystem otherRequirementsMet : Bool) :
    Bool :=
  staff && establishedSystem && otherRequirementsMet

theorem staffRequiredForModeledConditions (system otherRequirementsMet : Bool) :
    modeledPreventionConditions false system otherRequirementsMet = false := by
  simp [modeledPreventionConditions]

example : modeledPreventionConditions true true true = true := by decide
example : modeledPreventionConditions true false true = false := by decide

/- 原文
第十二条　任何单位和个人不得屠宰染疫（含疑似染疫）、病死或者死因不明的畜禽，不得对畜禽以及畜禽产品注水或者注入其他物质，不得屠宰注水或者注入其他物质的畜禽。
-/

/- 屠宰禁令对病死或死因不明畜禽的适用。仅把病死或者死因不明作为独立的屠宰禁止情形。 -/
def barredForDeathStatus (diedFromIllness unknownCauseOfDeath : Bool) : Bool :=
  diedFromIllness || unknownCauseOfDeath

theorem unknownCauseIndependentlyBarsSlaughter (diedFromIllness : Bool) :
    barredForDeathStatus diedFromIllness true = true := by simp [barredForDeathStatus]

example : barredForDeathStatus true false = true := by decide
example : barredForDeathStatus false false = false := by decide

/- 原文
第十三条　畜禽屠宰应当遵守下列检疫规定:\
（一）屠宰的畜禽应当有产地动物卫生监督机构出具的检疫合格证明、运载工具消毒证明，屠宰的猪、牛、羊应当有免疫标识；
（二）畜禽屠宰前和屠宰后应当由动物卫生监督机构进行检疫，并对检疫结果负责；
（三）畜禽检疫必须与屠宰同步进行，对胴体、头、蹄、内脏进行统一编号，对照检查；
（四）经检疫合格的畜禽产品，由动物卫生监督机构出具检疫合格证明，并加盖或者加封检疫验讫标志；
（五）法律、法规的其他规定。
-/

/- 产地证明和运输证明。仅建模第一项列出的两类证明是否齐备。 -/
def listedCertificatesPresent (originCertificate transportDisinfectionCertificate : Bool) :
    Bool :=
  originCertificate && transportDisinfectionCertificate

theorem originCertificateRequired (transportCertificate : Bool) :
    listedCertificatesPresent false transportCertificate = false := rfl

example : listedCertificatesPresent true true = true := by decide
example : listedCertificatesPresent true false = false := by decide

/- 原文
第十六条　畜禽屠宰厂应当对屠宰的畜禽进行兽药残留和禁用药物等有毒有害物质抽样检测，出具检测报告，并对检测结果以及处理情况进行登记。
-/

/- 报告和登记义务。只核对厂方是否出具报告，并登记检测结果和处理情况。 -/
def reportingDutiesMet (reportIssued resultsRecorded handlingRecorded : Bool) : Bool :=
  reportIssued && resultsRecorded && handlingRecorded

theorem handlingRecordRequired (report results : Bool) :
    reportingDutiesMet report results false = false := by simp [reportingDutiesMet]

example : reportingDutiesMet true true true = true := by decide
example : reportingDutiesMet true true false = false := by decide

/- 原文
第十七条　未经检疫、检验、检测以及经检疫、检验、检测不合格的畜禽产品不得出厂销售。
对染疫、病死或者死因不明的畜禽，以及经检疫、检验、检测不合格的畜禽产品，应当在动物卫生监督机构或者商品流通行政主管部门的监督下，按照国家有关规定进行无害化处理。
-/

/- 出厂销售的合格条件。仅建模第一款，未完成或者未通过任一项检疫、检验、检测均触发出厂销售禁令。 -/
def factorySaleBarred (quarantine inspection testing : Option Bool) : Bool :=
  !(quarantine == some true && inspection == some true && testing == some true)

theorem missingTestBarsFactorySale (quarantine inspection : Option Bool) :
    factorySaleBarred quarantine inspection none = true := by
  simp [factorySaleBarred]

example : factorySaleBarred (some true) (some false) (some true) = true := by decide
example : factorySaleBarred (some true) (some true) (some true) = false := by decide

/- 原文
第二十三条　零售畜禽产品的,应当在销售场所明示屠宰厂名称和畜禽产品检疫合格证明、肉品品质检验合格证明（销售凭证）。
-/

/- 零售场所的明示事项。零售场所需要明示屠宰厂名称、检疫合格证明与肉品品质检验合格证明。 -/
def retailDisplaysComplete (plantName quarantineCertificate qualityCertificate : Bool) :
    Bool :=
  plantName && quarantineCertificate && qualityCertificate

theorem plantNameRequiredForDisplay (quarantine quality : Bool) :
    retailDisplaysComplete false quarantine quality = false := rfl

example : retailDisplaysComplete true true true = true := by decide
example : retailDisplaysComplete true false true = false := by decide

/- 原文
第二十五条　违反畜禽检疫有关规定的，由动物卫生监督机构按照动物防疫法律、法规的有关规定处理。
违反生猪定点屠宰、集中检疫有关规定的，按照国务院《生猪屠宰管理条例》的有关规定予以处罚。
-/

/- 违法处理的规范转介。分别表明检疫违法与生猪定点屠宰、集中检疫规定违法的规范转介。 -/
inductive Referral where
  | animalHealthLaw
  | nationalPigSlaughterRegulation
  deriving DecidableEq

def referral (ruleViolation : Bool) (referredRules : Referral) : Option Referral :=
  if ruleViolation then some referredRules else none

theorem pigRuleViolationTriggersReferral :
    referral true .nationalPigSlaughterRegulation = some .nationalPigSlaughterRegulation := rfl

example : referral true .animalHealthLaw = some .animalHealthLaw := by decide
example : referral false .nationalPigSlaughterRegulation = none := by decide

end LocalLaw.«山东省».«青岛市».«青岛市畜禽屠宰管理条例»
