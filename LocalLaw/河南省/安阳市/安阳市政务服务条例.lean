import Std

/- 《安阳市政务服务条例》
安阳市人民代表大会常务委员会 · 索引公布日 2021-10-25，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市政务服务条例»

/- 原文
第三十七条　政务服务有关部门办理政务服务事项，依法需要进行听证、招标、拍卖、检验、检测、检疫、鉴定、专家评审、现场勘验、技术审查的，应当及时安排，并将所需时间书面告知申请人。
-/

/- 法定特别程序的安排与书面告知。依法需要听证等所列程序时，应及时安排并向申请人书面告知所需时间。 -/
def specialProcedureRequirements (legallyRequired arrangedPromptly writtenDurationNotice : Bool) :
    Bool :=
  !legallyRequired || (arrangedPromptly && writtenDurationNotice)

theorem special_procedure_requires_written_notice (prompt : Bool) :
    specialProcedureRequirements true prompt false = false := by simp [specialProcedureRequirements]

example : specialProcedureRequirements true true true = true := by decide
example : specialProcedureRequirements true false true = false := by decide
example : specialProcedureRequirements false false false = true := by decide

/- 原文
第四十四条　政务服务有关部门、综合政务服务机构可以通过数据共享平台核验申请材料真实性的，不再要求申请人提交原件材料，依法需要申请人提交原件的，应当一次性告知。
-/

/- 共享核验与原件的一次性告知。可通过共享平台核验的材料原则上不再要求提交原件，依法需要原件的应一次性告知。 -/
def originalDocumentRequirements
    (verifiableBySharing legallyRequired originalRequested notifiedOnce : Bool) : Bool :=
  if legallyRequired then notifiedOnce
  else !verifiableBySharing || !originalRequested

theorem legally_required_original_needs_notice (shared requested : Bool) :
    originalDocumentRequirements shared true requested false = false := by rfl

example : originalDocumentRequirements true false false false = true := by decide
example : originalDocumentRequirements true false true true = false := by decide
example : originalDocumentRequirements true true true true = true := by decide

/- 原文
第四十九条　对单位和个人（以下称来电人）提出的政务服务热线事项，热线工作机构应当按照下列规定进行处理：
（一）能当场答复或者处理的，应当直接答复或者处理；
（二）不能当场答复或者处理的，应当按照职责、属地或者行业管理要求，及时将政务服务热线事项转至承办单位办理；
（三）不属于政务服务热线事项受理范围的，应当告知来电人解决途径，并做好解释工作。
-/

/- 热线事项分流。范围内能当场答复或处理的直接办理，其余范围内事项及时转办，范围外事项告知解决途径并解释。 -/
inductive HotlineAction where
  | directAnswerOrHandling | promptReferral | explainAndProvideRoute
  deriving DecidableEq

def hotlineAction (withinScope canHandleImmediately : Bool) : HotlineAction :=
  if withinScope then
    if canHandleImmediately then .directAnswerOrHandling else .promptReferral
  else .explainAndProvideRoute

theorem outside_scope_requires_explanation (immediate : Bool) :
    hotlineAction false immediate = .explainAndProvideRoute := by rfl

example : hotlineAction true true = .directAnswerOrHandling := by decide
example : hotlineAction true false = .promptReferral := by decide
example : hotlineAction false true ≠ .directAnswerOrHandling := by decide

end LocalLaw.«河南省».«安阳市».«安阳市政务服务条例»


/- 《安阳市政务服务条例》
安阳市人民代表大会常务委员会 · 索引公布日 2021-10-25，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市政务服务条例».Extra7

/- 原文
第七条　发展改革、工业和信息化、公安、民政、自然资源和规划、生态环境、交通运输、市场监督管理、卫生健康、商务、教育、农业农村、司法行政、住房城乡建设、人力资源社会保障等部门和公用企事业单位（以下统称政务服务有关部门），按照各自职责做好政务服务工作。
-/

/- 政务服务有关部门及其职责范围。列举部门、同类其他部门和公用企事业单位在各自职责内负有做好政务服务工作的义务。 -/
inductive ServiceEntity where
  | developmentReform | industryInformation | publicSecurity | civilAffairs
  | naturalResourcesPlanning | ecologyEnvironment | transport | marketRegulation
  | health | commerce | education | agricultureRural | judicialAdministration
  | housingUrbanRural | humanResourcesSocialSecurity | otherRelevantDepartment
  | publicUtility | other

def owesServicePerformance (entity : ServiceEntity) (withinOwnMandate : Bool) : Bool :=
  match entity with
  | .other => false
  | _ => withinOwnMandate

theorem publicUtilityWithinMandate :
    owesServicePerformance .publicUtility true = true := by rfl

example : owesServicePerformance .education true = true := by rfl
example : owesServicePerformance .education false = false := by rfl
example : owesServicePerformance .other true = false := by rfl

end LocalLaw.«河南省».«安阳市».«安阳市政务服务条例».Extra7
