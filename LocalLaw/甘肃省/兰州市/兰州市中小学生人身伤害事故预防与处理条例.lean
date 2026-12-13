import Std

/- 《兰州市中小学生人身伤害事故预防与处理条例》
兰州市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2021-12-02
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市中小学生人身伤害事故预防与处理条例»

/- 原文
第一条　为了预防和处理中小学生人身伤害事故，保护学生和学校的合法权益，维护正常的教育教学秩序，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》、《中华人民共和国侵权责任法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。保护学生与学校合法权益，维护正常教育教学秩序。 -/
def protectivePurposeApplies (studentRights schoolRights teachingOrder : Bool) : Bool :=
  studentRights && schoolRights && teachingOrder
theorem protectivePurposeTrigger (studentRights schoolRights teachingOrder : Bool) :
    protectivePurposeApplies studentRights schoolRights teachingOrder = true ↔ (studentRights = true) ∧ (schoolRights = true) ∧ (teachingOrder = true) := by
  cases studentRights <;> cases schoolRights <;> cases teachingOrder <;> decide
example : protectivePurposeApplies true true true = true := by decide
example : protectivePurposeApplies true false true = false := by decide

/- 原文
第二条　在本市行政区域内中小学校（以下简称学校）教育教学活动期间，在校学生人身伤害事故（以下简称事故）的预防与处理适用本条例。
-/

/- 条例适用范围。本市中小学校在校学生于教育教学期间发生人身伤害事故时，适用事故预防与处理规定。 -/
def ordinanceScopeApplies (localSchool enrolledStudent teachingPeriod injury : Bool) : Bool :=
  localSchool && enrolledStudent && teachingPeriod && injury
theorem ordinanceScopeTrigger (localSchool enrolledStudent teachingPeriod injury : Bool) :
    ordinanceScopeApplies localSchool enrolledStudent teachingPeriod injury = true ↔ (localSchool = true) ∧ (enrolledStudent = true) ∧ (teachingPeriod = true) ∧ (injury = true) := by
  cases localSchool <;> cases enrolledStudent <;> cases teachingPeriod <;> cases injury <;> decide
example : ordinanceScopeApplies true true true true = true := by decide
example : ordinanceScopeApplies true true false true = false := by decide

/- 原文
第四条　保障学生人身安全、预防事故的发生是各级人民政府及其有关部门、学校举办者、学校、学生及其监护人和社会的共同责任。
-/

/- 共同责任主体。政府及相关部门、举办者、学校、学生、监护人及社会均为责任主体。 -/
def sharedDutyApplies (government schoolSponsor school student guardian society : Bool) : Bool :=
  government || schoolSponsor || school || student || guardian || society
theorem sharedDutyTrigger (government schoolSponsor school student guardian society : Bool) :
    sharedDutyApplies government schoolSponsor school student guardian society = true ↔ (government = true) ∨ (schoolSponsor = true) ∨ (school = true) ∨ (student = true) ∨ (guardian = true) ∨ (society = true) := by
  cases government <;> cases schoolSponsor <;> cases school <;> cases student <;> cases guardian <;> cases society <;> decide
example : sharedDutyApplies false false false false true false = true := by decide
example : sharedDutyApplies false false false false false false = false := by decide

/- 原文
第十二条　生态环境行政主管部门应当加强对学校及其周边环境的监督管理，防止废气、废水、废渣、粉尘、放射性物质以及噪声、振动和电磁波辐射等污染源对学校、学生造成污染。依法监督学校处置实验室过期、废弃危险化学品。
-/

/- 第一句污染源监管。本校或周边的污染源纳入生态环境行政主管部门的防污染监督管理。 -/
def environmentalOversightApplies (schoolArea pollutionSource : Bool) : Bool :=
  schoolArea && pollutionSource
theorem environmentalOversightTrigger (schoolArea pollutionSource : Bool) :
    environmentalOversightApplies schoolArea pollutionSource = true ↔ (schoolArea = true) ∧ (pollutionSource = true) := by
  cases schoolArea <;> cases pollutionSource <;> decide
example : environmentalOversightApplies true true = true := by decide
example : environmentalOversightApplies false true = false := by decide

/- 原文
第十三条　应急管理、住房和城乡建设、文化旅游、交通、水务、自然资源、城市管理、市场监管等行政主管部门，应当依照法定职责，加强对学校及其周边地区建设和生产经营活动的监督管理，及时制止并依法查处下列影响学生人身安全的行为：
（一）进行易燃、易爆、有毒危险品项目建设或者建设、生产、经营有毒、有害物质等危及学校和学生安全的；
（二）对学校消防安全责任制度落实不到位，未按规定配备消防安全设施、器材，存在火灾隐患的；
（三）违法依傍学校围墙搭建建（构）筑物或临近校园高空抛物的；
（四）在校园周边二百米范围内设立歌舞厅、电子游戏室以及提供互联网上网服务的营业性场所，或者经营危害未成年人身心健康的图书、报刊、音像制品、电子出版物行为的；
（五）在校门前及其两侧五十米范围内堆放杂物、摆摊设点、设置垃圾转运站的，在一百米范围内设置经营性占道棚亭等不符合学生安全通行条件的；
（六）学校及其周边存在地质灾害、洪涝灾害等影响学校安全的隐患，不采取工程治理或者搬迁避让等措施的；
（七）法律、法规规定的其他危及学校和学生安全的行为。
-/

/- 第五项校门摆摊。学校校门前及两侧五十米范围内摆摊，主管部门应及时制止并依法查处。 -/
def stallEnforcementApplies (schoolGate withinFifty streetStall : Bool) : Bool :=
  schoolGate && withinFifty && streetStall
theorem stallEnforcementTrigger (schoolGate withinFifty streetStall : Bool) :
    stallEnforcementApplies schoolGate withinFifty streetStall = true ↔ (schoolGate = true) ∧ (withinFifty = true) ∧ (streetStall = true) := by
  cases schoolGate <;> cases withinFifty <;> cases streetStall <;> decide
example : stallEnforcementApplies true true true = true := by decide
example : stallEnforcementApplies true false true = false := by decide

/- 原文
第十四条　校园周边的水域管理者，应当按照规定做好水域安全防护设施的建设和管理，危险区域应当在边界设置明显警示标识。
-/

/- 危险水域标识。校周边水域的危险区域应在边界设置明显警示标识。 -/
def waterWarningApplies (nearCampus dangerousArea : Bool) : Bool :=
  nearCampus && dangerousArea
theorem waterWarningTrigger (nearCampus dangerousArea : Bool) :
    waterWarningApplies nearCampus dangerousArea = true ↔ (nearCampus = true) ∧ (dangerousArea = true) := by
  cases nearCampus <;> cases dangerousArea <;> decide
example : waterWarningApplies true true = true := by decide
example : waterWarningApplies true false = false := by decide

/- 原文
第十五条　学校应当建立健全下列安全管理制度：
（一）建立以校长为第一责任人的学生安全管理责任制，明确专门机构和人员具体负责安全管理工作；
（二）建立门卫管理、校园巡查等内部安全保卫制度，安排专人担任门卫和其他保卫工作，加强进入学校区域来访人员和车辆的登记和管理，负责校园内安全值勤，防范和制止校园欺凌、校园暴力等违法行为；
（三）建立校内安全隐患排查、治理和报告制度，发现安全隐患及时进行处理。完善校内校舍排查、水电气设备安全管理、安全事项报告、校园周边隐患排查治理和上报制度；
（四）落实消防安全制度和消防工作责任制，加强消防设施和器材的日常维护，设置消防安全标志，保障疏散通道、安全出口和消防车通道畅通；
（五）建立学校卫生防疫和学生食堂安全管理制度，健全饮用水定期检测、学校食堂物资索证、登记制度以及饭菜留验制度，保证食品安全；
（六）建立实验室安全管理制度，加强实验室易燃易爆、有毒有害等危险物品的购买、保管、使用、登记、注销等环节的管理，规范实验操作流程，定期对实验室的安全防范措施进行检查，定期对过期、废弃危险化学品进行清理，依法规范销毁；
（七）建立学生大型活动、综合实践安全管理制度和学生请销假制度，对学生请销假进行登记；
（八）建立住宿学生安全管理制度和安全保护措施，设专人负责管理住宿学生的生活和安全保护工作，对违反校规擅自在校外住宿的学生，应当告知其监护人；
（九）制定突发事件应急预案，发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时，及时启动应急预案，采取防护、抢险、救助等措施，保护学生的人身安全；
（十）建立安全工作台账，完善学校安全档案管理制度。
-/

/- 第八项住宿告知。住宿学生违反校规擅自在校外住宿的，学校应告知监护人。 -/
def guardianLodgingNoticeApplies (boardingStudent unauthorizedOffCampus : Bool) : Bool :=
  boardingStudent && unauthorizedOffCampus
theorem guardianLodgingNoticeTrigger (boardingStudent unauthorizedOffCampus : Bool) :
    guardianLodgingNoticeApplies boardingStudent unauthorizedOffCampus = true ↔ (boardingStudent = true) ∧ (unauthorizedOffCampus = true) := by
  cases boardingStudent <;> cases unauthorizedOffCampus <;> decide
example : guardianLodgingNoticeApplies true true = true := by decide
example : guardianLodgingNoticeApplies true false = false := by decide

/- 原文
第十六条　学校应当将学生安全纳入日常管理和教育教学活动，根据不同年龄学生的认知能力、心理和生理特点，开展下列安全教育：
（一）开设安全教育课程，开展有关法律、法规的宣传教育，增强学生安全防范和依法维权的意识；
（二）开展交通安全教育，帮助学生掌握基本的交通规则和行为规范；
（三）开展消防安全教育，帮助学生掌握基本的消防安全知识，增强防火意识和逃生自救能力；
（四）开展防溺水教育，帮助学生掌握防溺水安全知识；
（五）开展心理、生理健康知识，传染病预防知识，防性侵、防拐卖知识和毒品危害知识教育，帮助学生提高心理素质，掌握卫生保健知识，提高自我保护能力；
（六）开展网络安全教育，增强学生抵制网络不良信息诱惑的能力；
（七）开展食品安全教育，普及食品安全知识，增强学生食品安全意识和自我保护能力；
（八）开展地震等自然灾害突发事件的应急演练，提高学生避险、逃生、自救和互救能力。
-/

/- 第二项交通安全教育。学校对学生开展交通安全教育，帮助掌握基本规则和行为规范。 -/
def trafficEducationApplies (school pupils : Bool) : Bool :=
  school && pupils
theorem trafficEducationTrigger (school pupils : Bool) :
    trafficEducationApplies school pupils = true ↔ (school = true) ∧ (pupils = true) := by
  cases school <;> cases pupils <;> decide
example : trafficEducationApplies true true = true := by decide
example : trafficEducationApplies false true = false := by decide

/- 原文
第十七条　学校在教育教学期间，应当落实以下安全管理和事故预防措施：
（一）提供符合国家和本省规定的安全、卫生标准的校舍、场地以及其他教育教学和生活设施设备。保证使用中的教育教学和生活设施符合安全标准；
（二）配备消防设施设备，保持安全通道的畅通；
（三）对校园内存在的易燃易爆及有毒物品和实验室危险化学药品依法管理；
（四）组织学生参加与其生理、心理特点相适应的劳动、实习、考察、社会实践和其他集体活动，应当采取必要的安全措施；
（五）对已知患有不适宜从事教育教学及辅助工作疾病的教职员工，不得安排其担任相应的工作；
（六）对已知有特异体质或者疾病不适宜参加某种教育教学活动的学生，给予必要的照顾，对在校期间突发疾病的学生及时组织实施救助；
（七）发现或者知道学生有未到校、擅自离校等与学生人身安全直接相关的情形时，及时告知其监护人，并采取相应措施；
（八）在教学楼进行教学活动时，应当合理安排学生疏散时间和楼道上下顺序，同时安排人员巡查，防止拥挤踩踏；在易发生拥挤的通道、场所，应当采取必要的防护措施，并设置明显的警示标志。
-/

/- 第七项告知。教育教学期间，学校发现或知道学生未到校或擅自离校的，应及时通知其监护人。 -/
def absenceNoticeApplies (duringTeaching knownToSchool absent unauthorizedDeparture : Bool) : Bool :=
  duringTeaching && knownToSchool && (absent || unauthorizedDeparture)
theorem absenceNoticeTrigger (duringTeaching knownToSchool absent unauthorizedDeparture : Bool) :
    absenceNoticeApplies duringTeaching knownToSchool absent unauthorizedDeparture = true ↔ (duringTeaching = true) ∧ (knownToSchool = true) ∧ ((absent = true) ∨ (unauthorizedDeparture = true)) := by
  cases duringTeaching <;> cases knownToSchool <;> cases absent <;> cases unauthorizedDeparture <;> decide
example : absenceNoticeApplies true true false true = true := by decide
example : absenceNoticeApplies true false false true = false := by decide

/- 原文
第二十条　学生应当遵守法律法规、规章和学校的管理制度，服从学校的安全教育和管理，不得进行赌博、吸毒、酗酒、寻衅滋事、打架斗殴、相互欺凌、抢夺同学财物、污辱诽谤同学、故意伤害同学身体、携带危险物品进入校园等可能危及自身或者他人安全的活动。
-/

/- 前句校规遵守。学生须遵守学校的管理制度。 -/
def schoolRulesDutyApplies (student schoolManagementRule : Bool) : Bool :=
  student && schoolManagementRule
theorem schoolRulesDutyTrigger (student schoolManagementRule : Bool) :
    schoolRulesDutyApplies student schoolManagementRule = true ↔ (student = true) ∧ (schoolManagementRule = true) := by
  cases student <;> cases schoolManagementRule <;> decide
example : schoolRulesDutyApplies true true = true := by decide
example : schoolRulesDutyApplies true false = false := by decide

/- 原文
第三十一条　公安机关对事故处理中的下列行为应当依法予以查处：
（一）寻衅滋事、侮辱、威胁、恐吓、故意伤害当事人、教职工、学生或者非法限制教职工、学生人身自由的；
（二）毁灭证据、破坏现场、隐瞒真相、阻扰事故调查处理的；
（三）围堵学校或者进入学校拉条幅、设灵堂、焚香烧纸、摆花圈、散发传单、喧闹、张贴大字报等聚众闹事的；
（四）侵占、破坏学校房屋、设施、设备的；
（五）携带易燃易爆危险物品和管制器具进入学校的；
（六）制造谣言或者散布网络谣言等其他扰乱学校正常秩序的；
（七）其他干扰学校正常教育教学工作的。
-/

/- 第二项证据或真相。事故处理中的毁灭证据或隐瞒真相行为，应由公安机关依法查处。 -/
def obstructionEnforcementApplies (incidentHandling evidenceDestroyed truthConcealed : Bool) : Bool :=
  incidentHandling && (evidenceDestroyed || truthConcealed)
theorem obstructionEnforcementTrigger (incidentHandling evidenceDestroyed truthConcealed : Bool) :
    obstructionEnforcementApplies incidentHandling evidenceDestroyed truthConcealed = true ↔ (incidentHandling = true) ∧ ((evidenceDestroyed = true) ∨ (truthConcealed = true)) := by
  cases incidentHandling <;> cases evidenceDestroyed <;> cases truthConcealed <;> decide
example : obstructionEnforcementApplies true false true = true := by decide
example : obstructionEnforcementApplies false true true = false := by decide

/- 原文
第三十三条　因下列情形之一造成的事故，学校应当依法承担相应的责任：
（一）学校的校舍、场地、其他公共设施，以及学校提供给学生使用的学具、教育教学和生活设施、设备不符合国家规定的标准或者安全要求的；
（二）学校的安全保卫、消防、设施设备管理等安全管理制度有明显疏漏，或者管理混乱，存在安全隐患，而未及时采取措施的；
（三）学校向学生提供的食品、饮用水、药品等不符合国家或者行业的有关标准、要求的；
（四）学校组织学生参加教育教学活动或者校外活动，未对学生进行相应的安全教育，未采取必要的安全措施的；
（五）学校知道教师或者其他工作人员患有不适宜担任教育教学工作的疾病，但未采取必要措施的；
（六）学校违反有关规定，组织或者安排未成年学生从事不适宜未成年人参加的劳动、体育运动或者其他活动的；
（七）学生有特异体质或者特定疾病，不宜参加某种教育教学活动，学校知道但未予以必要的注意的；
（八）学生在校期间突发疾病或者受到伤害，学校发现但未根据实际情况及时采取相应措施，导致不良后果加重的；
（九）学校教师或者其他工作人员体罚或者变相体罚学生，或者在履行职责过程中违反工作要求、操作规程、职业道德或者其他有关规定的；
（十）学校教师或者其他工作人员在负有组织、管理学生的职责期间，发现学生行为具有危险性，但未进行必要的管理、告诫或者制止的；
（十一）对学生擅自离校等与学生人身安全直接相关的信息，学校发现或者知道，但未及时告知学生的监护人，导致学生因脱离监护人的保护而发生伤害的；
（十二）学校有未依法履行职责的其他情形的。
-/

/- 第一项设施责任。学校设施不符合规定标准或安全要求且造成事故的，学校依法承担相应责任。 -/
def facilityLiabilityApplies (schoolFacilities noncompliant causedInjury : Bool) : Bool :=
  schoolFacilities && noncompliant && causedInjury
theorem facilityLiabilityTrigger (schoolFacilities noncompliant causedInjury : Bool) :
    facilityLiabilityApplies schoolFacilities noncompliant causedInjury = true ↔ (schoolFacilities = true) ∧ (noncompliant = true) ∧ (causedInjury = true) := by
  cases schoolFacilities <;> cases noncompliant <;> cases causedInjury <;> decide
example : facilityLiabilityApplies true true true = true := by decide
example : facilityLiabilityApplies true true false = false := by decide

/- 原文
第三十四条　因下列情形之一造成的事故，学校已履行了教育和管理职责，行为并无不当的，不承担法律责任：
（一）地震、雷击、洪水等不可抗力的自然因素造成的；
（二）来自学校外部的突发性、偶发性侵害造成的；
（三）学生有特异体质、特定疾病或者异常心理状态，学校不知道或者难以知道的；
（四）非因学校教职工职务行为过错导致学生自杀、自伤的；
（五）法律、法规规定学校不应当承担责任的其他情形。
-/

/- 第一项不可抗力。不可抗力造成事故且学校已履行教育管理职责、行为无不当的，学校不承担法律责任。 -/
def forceMajeureExemptionApplies (forceMajeure causedIncident dutiesFulfilled properConduct : Bool) : Bool :=
  forceMajeure && causedIncident && dutiesFulfilled && properConduct
theorem forceMajeureExemptionTrigger (forceMajeure causedIncident dutiesFulfilled properConduct : Bool) :
    forceMajeureExemptionApplies forceMajeure causedIncident dutiesFulfilled properConduct = true ↔ (forceMajeure = true) ∧ (causedIncident = true) ∧ (dutiesFulfilled = true) ∧ (properConduct = true) := by
  cases forceMajeure <;> cases causedIncident <;> cases dutiesFulfilled <;> cases properConduct <;> decide
example : forceMajeureExemptionApplies true true true true = true := by decide
example : forceMajeureExemptionApplies true true false true = false := by decide

/- 原文
第三十五条　下列情形下发生的事故，学校已履行了教育和管理职责，行为并无不当的，不承担事故责任；事故责任应当按有关法律法规或者其他有关规定认定：
（一）在学生自行上学、放学、返校、离校途中发生的；
（二）在学生自行外出或者擅自离校期间发生的；
（三）在放学后、节假日或者假期等学校工作时间以外，学生自行滞留学校或者自行到校发生的；
（四）其他在学校管理职责范围外发生的。
-/

/- 第一项自行往返。学生自行往返途中发生事故，学校已经尽责且行为无不当的，学校不承担事故责任。 -/
def commuteExemptionApplies (incident independentCommute dutiesFulfilled properConduct : Bool) : Bool :=
  incident && independentCommute && dutiesFulfilled && properConduct
theorem commuteExemptionTrigger (incident independentCommute dutiesFulfilled properConduct : Bool) :
    commuteExemptionApplies incident independentCommute dutiesFulfilled properConduct = true ↔ (incident = true) ∧ (independentCommute = true) ∧ (dutiesFulfilled = true) ∧ (properConduct = true) := by
  cases incident <;> cases independentCommute <;> cases dutiesFulfilled <;> cases properConduct <;> decide
example : commuteExemptionApplies true true true true = true := by decide
example : commuteExemptionApplies true true true false = false := by decide

/- 原文
第三十六条　因学校教师或者其他工作人员与其职务无关的个人行为，或者因学生、教师及其他个人故意实施的违法犯罪行为，造成学生人身伤害的，由致害人依法承担相应的责任。
-/

/- 与职务无关个人行为。学校工作人员与职务无关的个人行为造成学生人身伤害，由致害人依法承担相应责任。 -/
def individualLiabilityApplies (schoolStaff personalConduct unrelatedToDuties causedStudentInjury : Bool) : Bool :=
  schoolStaff && personalConduct && unrelatedToDuties && causedStudentInjury
theorem individualLiabilityTrigger (schoolStaff personalConduct unrelatedToDuties causedStudentInjury : Bool) :
    individualLiabilityApplies schoolStaff personalConduct unrelatedToDuties causedStudentInjury = true ↔ (schoolStaff = true) ∧ (personalConduct = true) ∧ (unrelatedToDuties = true) ∧ (causedStudentInjury = true) := by
  cases schoolStaff <;> cases personalConduct <;> cases unrelatedToDuties <;> cases causedStudentInjury <;> decide
example : individualLiabilityApplies true true true true = true := by decide
example : individualLiabilityApplies true true false true = false := by decide

/- 原文
第三十九条　对受伤害学生的伤残程度存在争议的，学校或者学生监护人可以委托具有相应鉴定资格的鉴定机构或其他有权鉴定的机构，依据国家规定的人体伤残标准进行鉴定。
-/

/- 委托主体和机构资格。对伤残程度有争议时，学校或监护人可委托有权鉴定机构进行鉴定。 -/
def assessmentCommissionApplies (degreeDisputed schoolOrGuardian qualifiedBody : Bool) : Bool :=
  degreeDisputed && schoolOrGuardian && qualifiedBody
theorem assessmentCommissionTrigger (degreeDisputed schoolOrGuardian qualifiedBody : Bool) :
    assessmentCommissionApplies degreeDisputed schoolOrGuardian qualifiedBody = true ↔ (degreeDisputed = true) ∧ (schoolOrGuardian = true) ∧ (qualifiedBody = true) := by
  cases degreeDisputed <;> cases schoolOrGuardian <;> cases qualifiedBody <;> decide
example : assessmentCommissionApplies true true true = true := by decide
example : assessmentCommissionApplies true true false = false := by decide

/- 原文
第四十条　学校对事故负有责任的，根据责任大小，按照法定标准予以经济赔偿。
-/

/- 经济赔偿条件。学校对事故负有责任时，依责任大小按法定标准经济赔偿。 -/
def economicCompensationApplies (school accidentLiability : Bool) : Bool :=
  school && accidentLiability
theorem economicCompensationTrigger (school accidentLiability : Bool) :
    economicCompensationApplies school accidentLiability = true ↔ (school = true) ∧ (accidentLiability = true) := by
  cases school <;> cases accidentLiability <;> decide
example : economicCompensationApplies true true = true := by decide
example : economicCompensationApplies true false = false := by decide

/- 原文
第四十三条　根据双方达成的协议、调解协议或者人民法院生效判决，应当由学校负担的赔偿金，学校应当承担，积极履行赔偿义务。
-/

/- 赔偿履行。协议、调解协议或生效裁判确定应由学校承担的赔偿金，由学校履行。 -/
def awardPerformanceApplies (agreement mediationAgreement effectiveJudgment schoolOwes : Bool) : Bool :=
  (agreement || mediationAgreement || effectiveJudgment) && schoolOwes
theorem awardPerformanceTrigger (agreement mediationAgreement effectiveJudgment schoolOwes : Bool) :
    awardPerformanceApplies agreement mediationAgreement effectiveJudgment schoolOwes = true ↔ ((agreement = true) ∨ (mediationAgreement = true) ∨ (effectiveJudgment = true)) ∧ (schoolOwes = true) := by
  cases agreement <;> cases mediationAgreement <;> cases effectiveJudgment <;> cases schoolOwes <;> decide
example : awardPerformanceApplies false false true true = true := by decide
example : awardPerformanceApplies false false true false = false := by decide

/- 原文
第四十六条　学生相互之间的行为导致发生事故且学生对事故负有责任的，学校可以按照学籍管理的规定给予处分；情节严重的，移交有关司法部门依法处理。
-/

/- 校纪处分。学生相互之间的行为引发事故且学生负有责任，学校可依学籍管理规定处分。 -/
def studentDisciplineApplies (interstudentConduct causedIncident studentLiable : Bool) : Bool :=
  interstudentConduct && causedIncident && studentLiable
theorem studentDisciplineTrigger (interstudentConduct causedIncident studentLiable : Bool) :
    studentDisciplineApplies interstudentConduct causedIncident studentLiable = true ↔ (interstudentConduct = true) ∧ (causedIncident = true) ∧ (studentLiable = true) := by
  cases interstudentConduct <;> cases causedIncident <;> cases studentLiable <;> decide
example : studentDisciplineApplies true true true = true := by decide
example : studentDisciplineApplies true true false = false := by decide

/- 原文
第四十九条　本条例下列用语的含义为:
（一）人身伤害，指死亡或者肢体残疾、组织器官功能障碍及其他影响人身健康的损伤；
（二）教育教学活动期间，是指在校内教育教学活动期间和寄宿制学校学生住宿期间，以及学校组织安排的社会实践、校外活动期间；
（三）中小学校，是指本市行政区域内经依法批准设立的公办和民办全日制小学、初级中学、普通高级中学、各类中等职业学校;
（四）重大事故，是指发生学生死亡一人以上，或者重伤两人以上，以及三人以上集体性受伤害事件。
-/

/- 第二项期间定义。校内教学、寄宿学生住宿及学校安排的社会实践和校外活动期间均计入。 -/
def teachingPeriodDefinitionApplies (onCampusTeaching boardingStay arrangedOffCampus : Bool) : Bool :=
  onCampusTeaching || boardingStay || arrangedOffCampus
theorem teachingPeriodDefinitionTrigger (onCampusTeaching boardingStay arrangedOffCampus : Bool) :
    teachingPeriodDefinitionApplies onCampusTeaching boardingStay arrangedOffCampus = true ↔ (onCampusTeaching = true) ∨ (boardingStay = true) ∨ (arrangedOffCampus = true) := by
  cases onCampusTeaching <;> cases boardingStay <;> cases arrangedOffCampus <;> decide
example : teachingPeriodDefinitionApplies false true false = true := by decide
example : teachingPeriodDefinitionApplies false false false = false := by decide

/- 原文
第五十条　幼儿园的幼儿、其他校外教育机构中的中小学生人身伤害事故预防与处理，参照本条例执行。
-/

/- 参照执行。幼儿园幼儿或其他校外教育机构的中小学生的人身伤害事故预防与处理参照本条例。 -/
def analogousApplicationApplies (kindergartenChild externalPrimarySecondaryStudent injuryIncident : Bool) : Bool :=
  (kindergartenChild || externalPrimarySecondaryStudent) && injuryIncident
theorem analogousApplicationTrigger (kindergartenChild externalPrimarySecondaryStudent injuryIncident : Bool) :
    analogousApplicationApplies kindergartenChild externalPrimarySecondaryStudent injuryIncident = true ↔ ((kindergartenChild = true) ∨ (externalPrimarySecondaryStudent = true)) ∧ (injuryIncident = true) := by
  cases kindergartenChild <;> cases externalPrimarySecondaryStudent <;> cases injuryIncident <;> decide
example : analogousApplicationApplies true false true = true := by decide
example : analogousApplicationApplies false false true = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市中小学生人身伤害事故预防与处理条例»
