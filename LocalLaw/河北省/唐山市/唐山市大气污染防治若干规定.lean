import Std

/- 《唐山市大气污染防治若干规定》
唐山市人民代表大会常务委员会 · 索引公布日 2021-04-06，施行日 2021-04-06
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市大气污染防治若干规定»

/- 原文
第七条　在本市注册登记或者本市区域外转入登记的机动车，应当符合机动车大气污染物排放标准。对不属于国家规定排放污染免检范围的新购置机动车，办理注册登记前，应当进行排放检验，排放检验不合格的，公安机关交通管理部门不予办理登记手续。
对本市新注册登记或者转入的重型柴油车、重型燃气车应当按照规定安装远程排放管理车载终端，并与市生态环境主管部门联网。未按照规定安装远程排放管理车载终端并联网的，由生态环境主管部门责令改正，并处每辆车五千元罚款。
任何单位和个人不得擅自干扰远程排放管理车载终端的功能或者删除、修改远程排放管理车载终端中存储、处理、传输的数据，违反本规定的，由生态环境主管部门责令改正，并处每辆车五千元罚款。
-/

/- 第一款新购机动车首次登记的排放检验。本市办理注册登记前，非国家免检范围的新购机动车须排放检验，不合格的不得办理登记。 -/
def preRegistrationTestRequired (newlyPurchased nationallyExempt : Bool) : Bool :=
  newlyPurchased && !nationallyExempt

def refuseForFailedTest (newlyPurchased nationallyExempt failedTest : Bool) : Bool :=
  preRegistrationTestRequired newlyPurchased nationallyExempt && failedTest

theorem exemptionChangesInspectionRefusal :
    refuseForFailedTest true false true = true ∧ refuseForFailedTest true true true = false := by
  decide

example : refuseForFailedTest true false false = false := by decide
example : preRegistrationTestRequired true false = true := by decide

/- 原文
第十八条　生态环境主管部门在依法查处违法行为过程中，发现违法事实涉及的金额、违法事实的情节、违法事实造成的后果等，符合刑法及相关司法解释规定的刑事立案追诉标准，依法需要追究相关人员刑事责任的，应当向公安机关移送，不得以行政处罚代替移送。
在向公安机关移送涉嫌犯罪案件前已经作出的警告、罚款、责令停产停业，暂扣或者吊销许可证、营业执照等行政处罚决定的，不停止执行。
-/

/- 第二款移送前行政处罚决定的继续执行。在移送涉嫌犯罪案件前已经作出的本款所列行政处罚决定，不因案件移送停止执行。 -/
def continuesUnderReferralRule (referred issuedBeforeReferral listedSanction : Bool) : Bool :=
  referred && issuedBeforeReferral && listedSanction

theorem referralPreservesPriorListedSanction :
    continuesUnderReferralRule true true true = true ∧
    continuesUnderReferralRule true false true = false := by
  decide

example : continuesUnderReferralRule true true false = false := by decide
example : continuesUnderReferralRule false true true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市大气污染防治若干规定»


/- 《唐山市大气污染防治若干规定》
唐山市人民代表大会常务委员会 · 索引公布日 2021-04-06，施行日 2021-04-06
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市大气污染防治若干规定».Extra17

/- 原文
第十七条　各县（市、区）、开发区（管理区）生态环境分局依据法律、法规、规章的规定，对本行政区域内生态环境违法行为实施行政处罚。
-/

/- 生态环境分局行政处罚权限。县市区及开发区管理区生态环境分局对辖区生态环境违法行为依法处罚 -/
def localEnvironmentalPenaltyCompetence (coveredEnvironmentalBranch withinTerritory environmentalViolation legalBasisForPenalty : Bool) : Bool :=
  coveredEnvironmentalBranch && withinTerritory && environmentalViolation && legalBasisForPenalty

theorem localEnvironmentalPenaltyCompetenceBoundary :
    localEnvironmentalPenaltyCompetence true true true true = true ∧ localEnvironmentalPenaltyCompetence true true true false = false := by decide

example : localEnvironmentalPenaltyCompetence true true true true = true := by decide
example : localEnvironmentalPenaltyCompetence true true true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市大气污染防治若干规定».Extra17
