import Std

/- 《武汉市公共场所治安管理规定》
武汉市人民代表大会常务委员会 · 索引公布日 2022-06-23，施行日 2022-06-23
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236b2b51265e
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市公共场所治安管理规定»

/- 原文
第一条　为了加强本市公共场所的治安管理，维护社会秩序和公共安全，促进社会主义物质文明和精神文明建设，保障文娱、体育、贸易等活动顺利进行，根据国家法律法规规定,结合本市实际，制定本规定。
-/

/- 立法目的中的活动。文娱、体育、贸易属于条文列举的活动。 -/
def isSupportedActivity (kind : Nat) : Bool := kind == 1 || kind == 2 || kind == 3
theorem isSupportedActivityRule : isSupportedActivity 2 = true := by rfl
example : isSupportedActivity 3 = true := by decide
example : isSupportedActivity 4 = false := by decide

/- 原文
第二条　本规定适用于本市行政区域内的下列公共场所：
（一）影剧院（含单位对外经营的礼堂等）、俱乐部、游乐场、舞厅（场）、音乐茶座、游艺室、录像放映室（点）、溜冰场、游泳池（场）、桌（台、保龄）球室、卡拉０Ｋ厅、经营性射击场；
（二）公园、动物园、风景名胜游览区（点）、文化宫（馆、室）、青少年宫、体育场（馆）；
（三）车站、码头、民用航空站；
（四）茶馆（社）、咖啡馆、酒吧（馆）、夜总会、美容美发（发廊）、浴室、按摩室；
（五）大型商场、农副产品市场、小商品市场，及其他经批准经营的集市场所；
（六）展览馆和举办大型订货会、展览（销）会、物资交流会的场所；
（七）其他供群众聚集，应进行治安管理的公共场所。
-/

/- 适用范围。以在市行政区域内且属于列明场所类别为适用条件。 -/
def coversListedVenue (inCity listedVenue : Bool) : Bool := inCity && listedVenue
theorem coversListedVenueRule : coversListedVenue true false = false := by rfl
example : coversListedVenue true true = true := by decide
example : coversListedVenue true false = false := by decide

/- 原文
第四条　人民群众有权协助维护公共场所的治安秩序，制止和揭发公共场所中的违法犯罪行为，并受法律保护。
-/

/- 群众协助活动。协助维护秩序、制止违法犯罪、揭发违法犯罪均属列明的受保护行为。 -/
def isProtectedPublicAssistance (activity : Nat) : Bool := activity == 1 || activity == 2 || activity == 3
theorem isProtectedPublicAssistanceRule : isProtectedPublicAssistance 3 = true := by rfl
example : isProtectedPublicAssistance 2 = true := by decide
example : isProtectedPublicAssistance 4 = false := by decide

/- 原文
第五条　公共场所应具备必要的安全条件：
（一）场地符合《中华人民共和国道路交通安全法》的规定，不妨碍车辆、行人通行；新建、改建、扩建的大中型公共场所，应按城市建设规划的要求，设有相应规模的停放车辆的场地；
（二）建筑物和各项设施牢固安全，出入道口畅通；
（三）消防设备符合防火规定；
（四）电器设备完好，符合安全用电规定，因故停电时有应急措施；
（五）按规定设置相应的安全技术防范设施；
（六）人员容量定额符合安全要求；
（七）有维护治安秩序的相应的治安保卫力量。
单间、包厢的设施应符合有关管理规定。
-/

/- 场地的交通条件。场地符合道路交通规定，且不妨碍车辆与行人通行。 -/
def trafficConditionMet (trafficLawCompliant unobstructed : Bool) : Bool := trafficLawCompliant && unobstructed
theorem trafficConditionMetRule : trafficConditionMet true false = false := by rfl
example : trafficConditionMet true true = true := by decide
example : trafficConditionMet true false = false := by decide

/- 原文
第六条　开办本规定第二条第一、四项规定的公共场所批准新建、扩建、改建的，其设计和施工应符合治安安全条件，竣工后报请区以上公安机关查验。消防设计和工程竣工验收，按消防法律、法规的规定执行。
-/

/- 竣工后提请查验。第二条第一、四项所列场所经批准改建等，竣工后提请区以上公安机关查验。 -/
def inspectionRequestDue (approvedCoveredProject finished : Bool) : Bool := approvedCoveredProject && finished
theorem inspectionRequestDueRule : inspectionRequestDue true false = false := by rfl
example : inspectionRequestDue true true = true := by decide
example : inspectionRequestDue true false = false := by decide

/- 原文
第八条　公共场所及其工作人员，必须严格遵守下列规定：
（一）不得设赌或为赌博提供条件；
（二）不得为卖淫嫖宿等行为提供条件；
（三）不得贩卖、出租、传播反动淫秽物品和贩卖毒品；
（四）使用音响器材，不得违反国家噪声管理规定，影响周围居民的工作和休息；
（五）风景游览区的渡假设施，接待旅游人员住宿的，应按旅店业管理规定进行住宿登记；
（六）不得允许进行恐怖、残忍、淫秽表演；
（七）不得允许从事封建迷信活动，扰乱社会秩序。
-/

/- 风景游览区住宿登记。风景游览区的度假设施接待游客住宿时触发住宿登记要求。 -/
def lodgingRegistrationDue (scenicAreaResort lodgesTourists : Bool) : Bool := scenicAreaResort && lodgesTourists
theorem lodgingRegistrationDueRule : lodgingRegistrationDue true false = false := by rfl
example : lodgingRegistrationDue true true = true := by decide
example : lodgingRegistrationDue true false = false := by decide

/- 原文
第九条　进入公共场所活动的人员，必须遵守国家法律、法规和公共场所的管理规则，维护公共规则，维护公共秩序。严禁非法携带枪支、弹药、管制刀具或携带易燃、易爆、剧毒等危险、违禁物品；严禁寻衅滋事、侮辱妇女、打架斗殴、哄抢财物；严禁赌博、传播淫秽物品，卖淫嫖宿和从事其他违法犯罪活动。
-/

/- 进入场所活动的一般义务。遵守国家法律法规并遵守场所管理规则。 -/
def visitorRuleCompliance (nationalLawCompliant venueRulesCompliant : Bool) : Bool := nationalLawCompliant && venueRulesCompliant
theorem visitorRuleComplianceRule : visitorRuleCompliance true false = false := by rfl
example : visitorRuleCompliance true true = true := by decide
example : visitorRuleCompliance true false = false := by decide

/- 原文
第十条　公共场所的主要负责人，举办大型活动或危险性较大活动的主办人，是该公共场所、大型活动或危险性较大活动的治安责任人，应负责做好下列治安工作：
（一）宣传贯彻国家有关治安管理的法律、法规和规章，组织完成各项治安安全工作，维护公共场所的治安秩序；
（二）建立治安保卫组织，配备专（兼）职治安保卫人员；组织对治安保卫人员的业务培训和管理教育，督促治安保卫人员尽职尽责完成任务；
（三）制定治安安全制度和岗位责任制，组织落实治安防范措施和奖惩措施，检查治安安全隐患并进行整改；
（四）向公安机关报告治安情况，协助公安机关查处刑事和治安案件、处理治安灾害事故。
-/

/- 活动主办者责任。大型活动或危险性较大活动的主办人成为责任人。 -/
def requiresOrganizerResponsibility (largeEvent highRiskEvent : Bool) : Bool := largeEvent || highRiskEvent
theorem requiresOrganizerResponsibilityRule : requiresOrganizerResponsibility false true = true := by rfl
example : requiresOrganizerResponsibility true false = true := by decide
example : requiresOrganizerResponsibility false false = false := by decide

/- 原文
第十一条　农副产品市场、小商品市场及其他集市场所的治安工作由主办单位负责，在公安机关指导下，维护市场治安秩序。
-/

/- 主办单位责任适用场所。农副产品市场、小商品市场及其他集市场所由主办单位负责。 -/
def isOrganizingUnitMarket (kind : Nat) : Bool := kind == 1 || kind == 2 || kind == 3
theorem isOrganizingUnitMarketRule : isOrganizingUnitMarket 3 = true := by rfl
example : isOrganizingUnitMarket 2 = true := by decide
example : isOrganizingUnitMarket 4 = false := by decide

/- 原文
第十二条　公共场所的治安责任人应切实履行治安保卫职责，依靠群众落实治安防范措施，防止治安灾害事故，维护治安秩序。发现打架斗殴、流氓滋事、盗窃、赌博、侮辱妇女等违法犯罪行为，应及时制止，并报告公安机关，或者将违法犯罪嫌疑人送交公安机关处理。
治安保卫人员必须经过培训，具有必要的业务知识和良好的作风，执行公务中，应严守纪律，依法办事。
-/

/- 工作人员培训与知识。应经过培训并具有必要的业务知识。 -/
def personnelQualificationMet (trained hasProfessionalKnowledge : Bool) : Bool := trained && hasProfessionalKnowledge
theorem personnelQualificationMetRule : personnelQualificationMet true false = false := by rfl
example : personnelQualificationMet true true = true := by decide
example : personnelQualificationMet true false = false := by decide

/- 原文
第十三条　公安机关对公共场所应负责做好下列治安管理工作：
（一）督促治安责任人落实治安保卫组织、人员，指导、帮助建立健全治安安全制度，落实治安防范措施；
（二）宣传治安管理法律、法规和规章，组织或指导治安保卫人员的业务培训，支持和监督治安责任人和治安保卫人员依法履行职责；
（三）检查治安安全情况，发现隐患和其他治安问题，及时提出整改建议，并督促整改；
（四）维护由其承担治安保卫任务的大型订货会、展览（销）会、物资交流会和大型文娱、体育活动场所的治安秩序，保证安全；
（五）查处刑事、治安案件，处理治安灾害事故，对公共场所及其周围突出的治安问题进行专项治理；
（六）对突发的治安事件、治安灾害事故采取紧急处置措施。
-/

/- 提出整改建议的情形。在履行检查职责时发现隐患或其他问题，应及时提出整改建议。 -/
def requiresRectificationAdvice (inspection problemFound : Bool) : Bool := inspection && problemFound
theorem requiresRectificationAdviceRule : requiresRectificationAdvice true false = false := by rfl
example : requiresRectificationAdvice true true = true := by decide
example : requiresRectificationAdvice true false = false := by decide

/- 原文
第十四条　人民警察在管理活动中，应遵守法纪，廉洁奉公，严格执法，热情服务。
严禁人民警察参与公共场所营利性的经营活动，或为非法活动充当保护人。
-/

/- 警察不得参与的经营。模型化人民警察参与公共场所营利性经营活动的禁止要求。 -/
def prohibitedCommercialParticipation (police participates : Bool) : Bool := police && participates
theorem prohibitedCommercialParticipationRule : prohibitedCommercialParticipation true false = false := by rfl
example : prohibitedCommercialParticipation true true = true := by decide
example : prohibitedCommercialParticipation false true = false := by decide

/- 原文
第十五条　认真执行本规定，符合下列条件之一的单位和个人，分别由所在单位、上级主管部门、公安机关或人民政府给予表彰、奖励：
（一）严格执行治安责任制，落实治安防范措施、治安工作成绩显著的；
（二）及时发现、制止违法犯罪行为，预防重大治安案件、刑事案件、治安灾害事故的发生，保卫国家、集体财产和人民生命财产安全有功的；
（三）检举揭发违法犯罪行为，勇于同犯罪分子作斗争，或协助公安机关查破案件，抓获犯罪分子有功的。
-/

/- 表彰、奖励的条件结构。认真执行规定且符合三类条件至少一类。 -/
def supportsRecognition (compliant effective preventive assists : Bool) : Bool := compliant && (effective || preventive || assists)
theorem supportsRecognitionRule : supportsRecognition true false false true = true := by rfl
example : supportsRecognition true false true false = true := by decide
example : supportsRecognition true false false false = false := by decide

/- 原文
第十七条　公共场所违反安全规定或不采取相应的安全措施，经公安机关通知后不加改正的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定，对治安责任人给予处罚；对重大安全隐患不予改正的，由公安机关会同有关主管部门责令部分或全部停业改正。
-/

/- 通知后不改正的处罚程序。违反安全规定或未采取相应措施，且经通知后未改正，进入处罚程序。 -/
def penaltyProcedureTriggered (violation noticed corrected : Bool) : Bool := violation && noticed && !corrected
theorem penaltyProcedureTriggeredRule : penaltyProcedureTriggered true true true = false := by rfl
example : penaltyProcedureTriggered true true false = true := by decide
example : penaltyProcedureTriggered true false false = false := by decide

/- 原文
第二十二条　本规定的具体应用问题由市公安局负责解释。
-/

/- 解释具体应用问题的机关。市公安局负责解释具体应用问题。 -/
def isApplicationInterpreter (body : Nat) : Bool := body == 1
theorem isApplicationInterpreterRule : isApplicationInterpreter 2 = false := by rfl
example : isApplicationInterpreter 1 = true := by decide
example : isApplicationInterpreter 2 = false := by decide

/- 原文
第二十三条　本规定自公布之日起施行。本市过去发布的有关规定与本规定不符的，按本规定执行。
-/

/- 施行日。按原文与档案所示起算日，用年月日整数比较。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasReachedCommencement (date : Nat) : Bool := 20220623 ≤ date
theorem hasReachedCommencementRule (d : Nat) : hasReachedCommencement d = decide (20220623 ≤ d) := by rfl
example : hasReachedCommencement 20220623 = true := by decide
example : hasReachedCommencement 20220622 = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市公共场所治安管理规定»
