import Std

/- 《定西市红色资源保护传承条例》
定西市人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
-/

namespace LocalLaw.«甘肃省».«定西市».«定西市红色资源保护传承条例»

/- 原文
第三条　本条例所称红色资源，是指中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设时期、中国特色社会主义新时代所形成的具有纪念意义、教育意义、历史价值的下列物质资源和精神资源：
（一）遗址、旧址、纪念设施或者场所等；
（二）档案、手稿、文献、声像资料和实物等；
（三）具有代表性的其他资源。
-/

/- 红色资源认定的共同条件。形成背景、所处时期、纪念教育意义、历史价值及资源类型均作为认定条件。 -/
def redResourceCriteriaRule (underLeadership coveredPeriod commemorative educational historic coveredType : Bool) : Bool :=
  underLeadership && coveredPeriod && commemorative && educational && historic && coveredType

theorem redResourceCriteria : redResourceCriteriaRule true true true true true true = true := by decide

example : redResourceCriteriaRule true true true true true true = true := by decide
example : redResourceCriteriaRule true true true true false true = false := by decide

/- 原文
第九条　市、县（区）成立由相关领域专业人员组成的红色资源保护传承专家委员会，为红色资源的保护传承工作提供咨询、论证、评审等服务。
-/

/- 专家委员会的组成和服务。市和县区所设专家委员会由相关领域专业人员组成，并提供咨询、论证、评审服务。 -/
def expertCommitteeServicesRule (professionals consultation evaluation review : Bool) : Bool :=
  professionals && consultation && evaluation && review

theorem expertCommitteeServices : expertCommitteeServicesRule true true true true = true := by decide

example : expertCommitteeServicesRule true true true true = true := by decide
example : expertCommitteeServicesRule true true true false = false := by decide

/- 原文
第十三条　红色资源的认定由县（区）红色资源行政主管部门在充分征求宣传、文物、教育、民政、退役军人事务、党史方志等方面的意见，并组织红色资源保护传承专家委员会论证的基础上，报请县（区）人民政府批准公布。
涉及到两个以上县级行政区域或者县（区）人民政府认为可以认定为市级的，由县（区）人民政府报市红色资源行政主管部门审核后，报请市人民政府批准公布。
-/

/- 市级认定程序的启动和审批。跨两个以上县级行政区域或县级政府认为可认定为市级时，由市主管部门审核后报市政府批准公布。 -/
def municipalRecognitionRouteRule (multipleCounties countyRecommends reviewed approvedAndPublished : Bool) : Bool :=
  (multipleCounties || countyRecommends) && reviewed && approvedAndPublished

theorem municipalRecognitionRoute : municipalRecognitionRouteRule true false true true = true := by decide

example : municipalRecognitionRouteRule true false true true = true := by decide
example : municipalRecognitionRouteRule true false false true = false := by decide

/- 原文
第十四条　对符合本条例第三条规定且县（区）人民政府没有申报认定为红色资源的，在确有必要时，市红色资源行政主管部门可以直接组织市级红色资源保护传承专家委员会进行论证，并征求宣传、文物、教育、民政、退役军人事务、党史方志等方面的意见，提出认定意见，报市人民政府批准公布。
-/

/- 市级主管部门直接组织论证的门槛。资源符合定义、县区政府未申报且确有必要时，市主管部门可以直接组织专家论证。 -/
def directExpertEvaluationRule (qualifies countyFiled necessary : Bool) : Bool :=
  qualifies && !countyFiled && necessary

theorem directExpertEvaluation : directExpertEvaluationRule true false true = true := by decide

example : directExpertEvaluationRule true false true = true := by decide
example : directExpertEvaluationRule true true true = false := by decide

/- 原文
第二十三条　市、县（区）人民政府应当建立红色资源保护管理安全机制，制定应急预案，定期开展安全检查，及时发现和消除安全隐患。
4.  传承弘扬
-/

/- 应急预案和定期检查职责。市和县区政府应制定应急预案并定期进行安全检查。 -/
def resourceProtectionPlanningRule (plan regularInspection : Bool) : Bool :=
  plan && regularInspection

theorem resourceProtectionPlanning : resourceProtectionPlanningRule true true = true := by decide

example : resourceProtectionPlanningRule true true = true := by decide
example : resourceProtectionPlanningRule true false = false := by decide

end LocalLaw.«甘肃省».«定西市».«定西市红色资源保护传承条例»
