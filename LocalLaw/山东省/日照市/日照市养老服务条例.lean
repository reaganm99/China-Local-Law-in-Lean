import Std

/- 《日照市养老服务条例》
日照市人民代表大会常务委员会 · 索引公布日 2022-01-21，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
-/

namespace LocalLaw.«山东省».«日照市».«日照市养老服务条例»

/- 原文
第三条　养老服务坚持政府主导、家庭尽责、社会参与、市场运作、保障基本的原则，建立居家社区机构相协调、医养康养相结合，城乡相统筹，旅居相适宜，具有现代化海滨城市特色的养老服务体系。
-/

/- 政府主导和家庭尽责。养老服务坚持政府主导、家庭尽责。 -/
def elderCareGovernanceApplies (governmentLed familyResponsible : Bool) : Bool :=
  governmentLed && familyResponsible

theorem elderCareGovernance (governmentLed familyResponsible : Bool) (h : elderCareGovernanceApplies governmentLed familyResponsible = true) : familyResponsible = true := by
  cases governmentLed <;> cases familyResponsible <;> simp_all [elderCareGovernanceApplies]

example : elderCareGovernanceApplies true true = true := by decide
example : elderCareGovernanceApplies true false = false := by decide

/- 原文
第五条　市、县（区）人民政府应当采取下列措施建立养老服务人员培养、使用、评价和激励机制，加大养老服务人员培养力度，逐步改善和提高养老服务人员的待遇：
（一）高等学校、职业学校、技工学校等设置养老服务相关专业的，按照规定给予奖励补助；
（二）对进入本市养老机构工作的普通高校、职业学校、技工学校毕业生，按照规定给予奖励或者入职补贴；
（三）定期举办养老护理职业技能竞赛，支持推荐优秀养老护理员参加各级各类评选表彰；
（四）从事养老服务工作的执业医师、护士、康复医师等专业技术人员，按照国家规定取得执业资格并在卫生健康部门进行了注册考核的，其职称评定、继续教育、职业培训、技能鉴定等方面与医疗卫生机构专业技术人员享受同等待遇；
（五）养老服务组织应当与养老服务从业人员签订劳动合同、缴纳社会保险费，加强劳动保护和职业防护，定期进行健康检查。
-/

/- 用工两项义务。养老服务组织须与从业人员签订劳动合同并缴纳社会保险费。 -/
def employmentComplianceApplies (contractSigned insurancePaid : Bool) : Bool :=
  contractSigned && insurancePaid

theorem employmentCompliance (contractSigned insurancePaid : Bool) (h : employmentComplianceApplies contractSigned insurancePaid = true) : insurancePaid = true := by
  cases contractSigned <;> cases insurancePaid <;> simp_all [employmentComplianceApplies]

example : employmentComplianceApplies true true = true := by decide
example : employmentComplianceApplies true false = false := by decide

/- 原文
第十一条　推进胶东经济圈养老服务一体化发展，建立健全政府间合作机制，落实异地就医结算，推动本市老年人异地享受本市养老服务补贴等待遇，方便老年人异地养老。
-/

/- 区域养老合作。推进政府间合作机制及本市老年人异地享受本市养老服务补贴待遇。 -/
def regionalCareMeasuresApplies (cooperationEstablished portableBenefitsPromoted : Bool) : Bool :=
  cooperationEstablished && portableBenefitsPromoted

theorem regionalCareMeasures (cooperationEstablished portableBenefitsPromoted : Bool) (h : regionalCareMeasuresApplies cooperationEstablished portableBenefitsPromoted = true) : portableBenefitsPromoted = true := by
  cases cooperationEstablished <;> cases portableBenefitsPromoted <;> simp_all [regionalCareMeasuresApplies]

example : regionalCareMeasuresApplies true true = true := by decide
example : regionalCareMeasuresApplies true false = false := by decide

/- 原文
第十二条　居家社区养老服务应当以家庭为基础，以社区为依托，以机构为补充，以社会保障制度为支撑，由政府提供基本公共服务，企业事业单位和社会组织提供专业化服务，基层群众自治性组织和志愿者公益服务共同组成，满足居家老年人养老服务需求。
居家社区养老服务主要包括生活照料、餐饮配送、医疗护理、健康管理、心理慰藉、关爱探访、家政服务、代缴代购、文化娱乐、紧急救援等。
-/

/- 居家社区养老服务提供。政府提供基本公共服务，企业事业单位和社会组织提供专业化服务。 -/
def communityServiceProvidersApplies (publicServicesProvided professionalServicesProvided : Bool) : Bool :=
  publicServicesProvided && professionalServicesProvided

theorem communityServiceProviders (publicServicesProvided professionalServicesProvided : Bool) (h : communityServiceProvidersApplies publicServicesProvided professionalServicesProvided = true) : professionalServicesProvided = true := by
  cases publicServicesProvided <;> cases professionalServicesProvided <;> simp_all [communityServiceProvidersApplies]

example : communityServiceProvidersApplies true true = true := by decide
example : communityServiceProvidersApplies true false = false := by decide

/- 原文
第十七条　乡镇、街道养老综合服务中心通过上门或者集中等形式为居家老年人提供社会化服务，主要包括下列内容：
（一）助餐、助医、助洁、助浴、助行、助急等生活服务；
（二）护理、康复、用药指导等康复护理服务；
（三）日间照料、临时托养、短期照护等服务；
（四）关怀探访、生活陪伴、心理咨询、情绪疏导等精神慰藉服务；
（五）家庭照护技能培训、康复辅助器具租赁等家庭支持服务；
（六）老年教育、文化娱乐、体育健身等有益于老年人身心健康的服务；
（七）法律咨询等其他服务。
社区养老服务中心、农村幸福院应当根据服务区域居家老年人的需求，针对性提供前款规定的居家养老服务，并根据实际情况为居家老年人提供上门服务或者个性化服务。
-/

/- 养老中心服务形式。乡镇、街道养老综合服务中心通过上门或集中等形式提供服务。 -/
def listedDeliveryModeApplies (homeVisit centralized : Bool) : Bool :=
  homeVisit || centralized

theorem listedDeliveryMode (centralized : Bool) : listedDeliveryModeApplies true centralized = true := by rfl

example : listedDeliveryModeApplies true false = true := by decide
example : listedDeliveryModeApplies false false = false := by decide

/- 原文
第十九条　卫生健康部门应当完善基层医疗卫生服务网络，指导并督促基层医疗卫生机构为居家老年人提供下列服务：
（一）建立个人健康档案，开展慢性病管理、健康咨询、疾病预防、心理健康等公共卫生服务，开展自救和自我保健等健康指导；
（二）开展家庭医生签约服务，为签约老年人提供慢性病连续处方服务，实施慢性病跟踪防治管理，为行动不便确有需要的老年人提供上门巡诊、家庭病床等服务；
（三）为老年人提供优先就诊和转诊服务；
（四）与有需要的居家养老服务机构签约合作，为老年人提供医疗服务；
（五）提高康复、护理床位占比。
卫生健康、医疗保障部门应当完善社区用药、医保报销政策，保障基层医疗卫生机构药物供应，为老年人在社区治疗常见病、慢性病用药、家庭病床配药、医疗费用结算提供便利。
-/

/- 基层医疗服务安排。卫生健康部门指导督促基层医疗卫生机构为老年人提供优先就诊及转诊服务。 -/
def priorityAndReferralApplies (priorityVisitsProvided referralsProvided : Bool) : Bool :=
  priorityVisitsProvided && referralsProvided

theorem priorityAndReferral (priorityVisitsProvided referralsProvided : Bool) (h : priorityAndReferralApplies priorityVisitsProvided referralsProvided = true) : referralsProvided = true := by
  cases priorityVisitsProvided <;> cases referralsProvided <;> simp_all [priorityAndReferralApplies]

example : priorityAndReferralApplies true true = true := by decide
example : priorityAndReferralApplies true false = false := by decide

/- 原文
第二十三条　市、县（区）人民政府民政部门应当建立智慧养老信息平台、养老服务网和老年人基本信息数据库，实现市、县（区）、乡镇、街道、社区四级联网，推进养老服务信息与户籍、医疗、社会保险、社会救助等信息资源对接，实现与城市大数据链接共享。
鼓励支持社会力量建设智慧养老服务平台，为老年人提供生活呼叫、健康管理、远程监（照）护、居家安防、应急救援、辅助出行、家政预约等智慧养老服务。
电力、燃气、通信、公共交通以及城市基础设施服务等公共企业事业单位和社会组织在老年人出行、就医、消费、文娱、办事等日常生活时，不得强制老年人使用智能手机、网络预约等智能技术，在各类老年人日常生活场景中保留老年人熟悉的传统服务方式。
-/

/- 老年人传统公共服务方式。公共企事业单位和社会组织不得强制老年人使用智能技术并应保留传统服务方式。 -/
def accessibleServiceApplies (smartTechnologyOptional traditionalServiceRetained : Bool) : Bool :=
  smartTechnologyOptional && traditionalServiceRetained

theorem accessibleService (smartTechnologyOptional traditionalServiceRetained : Bool) (h : accessibleServiceApplies smartTechnologyOptional traditionalServiceRetained = true) : traditionalServiceRetained = true := by
  cases smartTechnologyOptional <;> cases traditionalServiceRetained <;> simp_all [accessibleServiceApplies]

example : accessibleServiceApplies true true = true := by decide
example : accessibleServiceApplies true false = false := by decide

/- 原文
第三十八条　公安、金融管理、市场监管、民政等部门应当对养老服务领域非法集资、诈骗等违法行为进行监测、分析和风险提示，依法予以查处。
-/

/- 养老服务领域部门职责。相关部门对养老服务领域非法集资、诈骗等违法行为开展监测和风险提示。 -/
def careMarketOversightApplies (monitoringPerformed riskNoticeIssued : Bool) : Bool :=
  monitoringPerformed && riskNoticeIssued

theorem careMarketOversight (monitoringPerformed riskNoticeIssued : Bool) (h : careMarketOversightApplies monitoringPerformed riskNoticeIssued = true) : riskNoticeIssued = true := by
  cases monitoringPerformed <;> cases riskNoticeIssued <;> simp_all [careMarketOversightApplies]

example : careMarketOversightApplies true true = true := by decide
example : careMarketOversightApplies true false = false := by decide

end LocalLaw.«山东省».«日照市».«日照市养老服务条例»
