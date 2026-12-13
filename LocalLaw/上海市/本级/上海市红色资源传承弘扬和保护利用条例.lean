import Std

/- 《上海市红色资源传承弘扬和保护利用条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-05-21，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
-/

namespace LocalLaw.«上海市».«本级».«上海市红色资源传承弘扬和保护利用条例»

/- 原文
第九条　本市成立由相关领域专业人士组成的红色资源保护利用专家委员会，对红色资源认定和保护管理等事项提供咨询、论证、评审等意见。
-/

/- 全文。市专家委员会由专业人士组成，为认定及保护管理提供咨询论证评审意见。 -/
def heritageExpertAdvice9 (municipalExpertCommittee qualifiedProfessionals recognition protectionManagement : Bool) : Bool := municipalExpertCommittee && qualifiedProfessionals && (recognition || protectionManagement)
theorem heritageExpertAdvice9Positive : heritageExpertAdvice9 true true false true = true := rfl
example : heritageExpertAdvice9 true true false true = true := rfl
example : heritageExpertAdvice9 true false false true = false := rfl

/- 原文
第十八条　本市贯彻"人民城市人民建、人民城市为人民"重要理念，弘扬海纳百川、追求卓越、开明睿智、大气谦和的城市精神和开放、创新、包容的城市品格，把红色资源作为坚定理想信念、加强党性修养的生动教材，开展党史、新中国史、改革开放史和社会主义发展史学习教育，实施党的诞生地发掘宣传工程、红色文化传承弘扬工程和上海市革命文物保护利用工程，深入发掘建党精神和新时代红色资源，发挥红色资源凝心聚力、铸魂育人、推动发展的社会功能，打响上海红色文化品牌。
-/

/- 教育和工程范围。利用红色资源开展党史等教育及三项传承保护宣传工程。 -/
def heritageEducationProjects18 (redResources historicalEducation birthplaceProject culturalTransmission artifactProtection : Bool) : Bool := redResources && (historicalEducation || birthplaceProject || culturalTransmission || artifactProtection)
theorem heritageEducationProjects18Positive : heritageEducationProjects18 true false false false true = true := rfl
example : heritageEducationProjects18 true false false false true = true := rfl
example : heritageEducationProjects18 false false false false true = false := rfl

/- 原文
第四十条　本市推动长三角区域红色资源传承弘扬和保护利用的协同发展，开展红色资源理论研究、馆际交流、文艺创作、红色旅游等活动，加强红色资源共享共用，提升长三角区域发扬红色传统、传承红色基因的整体水平。
-/

/- 全文。长三角开展所列红色资源协作和共享。 -/
def regionalHeritageCollaboration40 (yangtzeDelta research museumExchange artisticCreation heritageTourism sharing : Bool) : Bool := yangtzeDelta && (research || museumExchange || artisticCreation || heritageTourism) && sharing
theorem regionalHeritageCollaboration40Positive : regionalHeritageCollaboration40 true false true false false true = true := rfl
example : regionalHeritageCollaboration40 true false true false false true = true := rfl
example : regionalHeritageCollaboration40 false false true false false true = false := rfl

/- 原文
第四十四条　本市以长三角旅游推广联盟等平台为依托，推动长三角区域红色旅游合作，丰富旅游产品和线路，打造以点带线、以线联面、点面结合的长三角区域红色旅游圈。
-/

/- 全文。依托联盟等平台推进长三角红色旅游产品线路合作。 -/
def regionalHeritageTourism44 (regionalPromotionPlatform yangtzeDeltaCooperation tourismProduct itinerary : Bool) : Bool := regionalPromotionPlatform && yangtzeDeltaCooperation && (tourismProduct || itinerary)
theorem regionalHeritageTourism44Positive : regionalHeritageTourism44 true true false true = true := rfl
example : regionalHeritageTourism44 true true false true = true := rfl
example : regionalHeritageTourism44 true false false true = false := rfl

/- 原文
第五十条　本市将红色资源传承弘扬和保护利用情况作为精神文明创建活动内容，纳入精神文明创建考核评价体系。
-/

/- 全文。将红色资源传承、保护利用纳入精神文明创建考核评价。 -/
def civilizationAssessment50 (heritageTransmission heritageProtectionUse civilizationAssessment : Bool) : Bool := heritageTransmission && heritageProtectionUse && civilizationAssessment
theorem civilizationAssessment50Positive : civilizationAssessment50 true true true = true := rfl
example : civilizationAssessment50 true true true = true := rfl
example : civilizationAssessment50 true true false = false := rfl

/- 原文
第五十六条　违反本条例规定的行为，除依法追究相应法律责任外，相关部门还应当按照规定，将有关单位和个人的信息向本市公共信用信息平台归集，并依法采取惩戒措施。
-/

/- 全文。违规信息由有关部门依法归集本市公共信用平台并采取惩戒。 -/
def heritageCreditMeasures56 (ordinanceViolation competentDepartment properCreditCollection lawfulDiscipline : Bool) : Bool := ordinanceViolation && competentDepartment && properCreditCollection && lawfulDiscipline
theorem heritageCreditMeasures56Positive : heritageCreditMeasures56 true true true true = true := rfl
example : heritageCreditMeasures56 true true true true = true := rfl
example : heritageCreditMeasures56 true true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市红色资源传承弘扬和保护利用条例»
