import Std

/- 《淄博市院前医疗急救管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2021-05-31，施行日 2021-05-31
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市院前医疗急救管理条例»

/- 原文
第四条　 **院前医疗急救应当遵循统一受理、统一指挥调度和快速救治的原则。
-/

/- 统一受理和调度原则。院前医疗急救遵循统一受理和统一指挥调度的行政组织原则。 -/
def followsUnifiedEmergencyCoordination (unifiedIntake unifiedDispatch : Bool) : Bool := unifiedIntake && unifiedDispatch
theorem followsUnifiedEmergencyCoordinationConditions (unifiedIntake unifiedDispatch : Bool) :
    followsUnifiedEmergencyCoordination unifiedIntake unifiedDispatch = (unifiedIntake && unifiedDispatch) := rfl
example : followsUnifiedEmergencyCoordination true true = true := by decide
example : followsUnifiedEmergencyCoordination false true = false := by decide

/- 原文
第九条　本市院前医疗急救网络，由市医疗急救指挥机构和"120"急救医院组成。
-/

/- 急救网络的组织构成。本市院前医疗急救网络由市医疗急救指挥机构和120急救医院组成。 -/
def hasEmergencyNetworkComponents (municipalCommandBody emergencyHospitals : Bool) : Bool := municipalCommandBody && emergencyHospitals
theorem hasEmergencyNetworkComponentsConditions (municipalCommandBody emergencyHospitals : Bool) :
    hasEmergencyNetworkComponents municipalCommandBody emergencyHospitals = (municipalCommandBody && emergencyHospitals) := rfl
example : hasEmergencyNetworkComponents true true = true := by decide
example : hasEmergencyNetworkComponents true false = false := by decide

/- 原文
第十三条　在医疗急救资源短缺区域，市卫生健康主管部门应当根据实际需要，指定镇卫生院或者中心卫生院为"120"急救医院，承担院前医疗急救任务，并向社会公布。
市、区县人民政府应当采取措施，加强对指定的"120"急救医院院前医疗急救能力建设，使其具备承担院前医疗急救任务的能力和条件。
-/

/- 急救医院指定和公布。在急救资源短缺区域，市卫生健康主管部门应根据实际需要指定镇卫生院或中心卫生院并公布。 -/
def mustDesignateAndPublishEmergencyHospital (resourceShortageArea designationNeeded : Bool) : Bool := resourceShortageArea && designationNeeded
theorem mustDesignateAndPublishEmergencyHospitalConditions (resourceShortageArea designationNeeded : Bool) :
    mustDesignateAndPublishEmergencyHospital resourceShortageArea designationNeeded = (resourceShortageArea && designationNeeded) := rfl
example : mustDesignateAndPublishEmergencyHospital true true = true := by decide
example : mustDesignateAndPublishEmergencyHospital true false = false := by decide

/- 原文
第十八条　 "120"急救车辆应当按照规定喷涂统一的急救标志，安装、使用统一的警示灯具、警报器，安装卫星定位、无线通讯、车载音视频监控和急救信息传输等系统。
"120"急救车辆标志的图案和位置以及"120"急救医院的急救标志，由市卫生健康主管部门统一规定。
-/

/- 主管部门统一规定急救标志。市卫生健康主管部门统一规定120车辆标志图案和位置以及120急救医院的急救标志。 -/
def cityHealthAuthoritySetsMark (municipalHealthAuthority coveredEmergencyMark : Bool) : Bool := municipalHealthAuthority && coveredEmergencyMark
theorem cityHealthAuthoritySetsMarkConditions (municipalHealthAuthority coveredEmergencyMark : Bool) :
    cityHealthAuthoritySetsMark municipalHealthAuthority coveredEmergencyMark = (municipalHealthAuthority && coveredEmergencyMark) := rfl
example : cityHealthAuthoritySetsMark true true = true := by decide
example : cityHealthAuthoritySetsMark true false = false := by decide

/- 原文
第十九条　"120"急救医院应当定期对急救车辆及其医疗急救器械、设备进行维护、保养、清洁和消毒，保持车况良好。"120"急救车辆使用年限超过八年或者行驶里程超过四十万公里的，应当及时更新。
"120"急救医院应当设立"120"急救车辆专用通道和停车位，除"120"急救车辆以外禁止停车。
-/

/- 车辆及时更新阈值。120急救车辆使用年限超过八年或者行驶里程超过四十万公里的，应当及时更新。 -/
def ambulanceReplacementRequired (years kilometers : Nat) : Bool :=
  decide (8 < years ∨ 400000 < kilometers)
theorem ambulanceReplacementThreshold (years kilometers : Nat) :
    ambulanceReplacementRequired years kilometers = true ↔
      8 < years ∨ 400000 < kilometers := by simp [ambulanceReplacementRequired]
example : ambulanceReplacementRequired 9 400000 = true := by decide
example : ambulanceReplacementRequired 8 400001 = true := by decide
example : ambulanceReplacementRequired 8 400000 = false := by decide

/- 原文
第二十条　本市探索建立陆、空立体化院前医疗急救网络。
鼓励有条件的"120"急救医院，探索实施陆、空一体化救援。
-/

/- 有条件医院的救援网络探索。鼓励有条件的120急救医院探索陆空一体化救援。 -/
def encouragedLandAirCoordination (isEmergencyHospital hasCapacity : Bool) : Bool := isEmergencyHospital && hasCapacity
theorem encouragedLandAirCoordinationConditions (isEmergencyHospital hasCapacity : Bool) :
    encouragedLandAirCoordination isEmergencyHospital hasCapacity = (isEmergencyHospital && hasCapacity) := rfl
example : encouragedLandAirCoordination true true = true := by decide
example : encouragedLandAirCoordination true false = false := by decide

/- 原文
第二十一条　 本市行政区域内院前医疗急救专用呼叫号码为"120"。
市医疗急救指挥机构应当根据日常呼救业务量，设置足够数量的"120"呼救线路、应急通信终端、受理席位和指挥调度人员，保障及时接听公众的呼救电话。
-/

/- 院前医疗急救专用号码。本市行政区域内的院前医疗急救专用呼叫号码为120。 -/
def isDesignatedEmergencyNumber (insideCity : Bool) (number : Nat) : Bool :=
  insideCity && (number == 120)
theorem designatedEmergencyNumber (number : Nat) :
    isDesignatedEmergencyNumber true number = true ↔ number = 120 := by
  simp [isDesignatedEmergencyNumber]
example : isDesignatedEmergencyNumber true 120 = true := by decide
example : isDesignatedEmergencyNumber true 119 = false := by decide

/- 原文
第二十四条　 **"120"急救医院应当在接到调度指令后四分钟内派出急救车辆,不得以任何理由推诿、拖延。"120"急救车辆因特殊情况无法到达施救地点的，应当立即向市医疗急救指挥机构报告，市医疗急救指挥机构应当采取补救措施。
急救人员执行任务时应当统一着装，佩戴急救标志，携带相应的药品、设备和个人防护用品。
-/

/- 接令后派车的行政调度时限。120急救医院接到调度指令后应在四分钟内派出车辆。 -/
def dispatchTimely (receivedOrder : Bool) (elapsedMinutes : Nat) : Bool :=
  receivedOrder && decide (elapsedMinutes ≤ 4)
theorem dispatchWithinFourMinutes (elapsedMinutes : Nat) :
    dispatchTimely true elapsedMinutes = true ↔ elapsedMinutes ≤ 4 := by
  simp [dispatchTimely]
example : dispatchTimely true 4 = true := by decide
example : dispatchTimely true 5 = false := by decide

/- 原文
第二十六条　 **急救人员到达现场后，应当按照医疗急救操作规范立即对急危重症患者进行救治，并及时、准确地填写电子病历。
急救人员认为患者需要送至医疗机构救治的，应当在征得患者或者其近亲属、监护人同意后，及时将其送往派出"120"急救车辆的医疗机构救治，并通知医疗机构做好收治和院内抢救的准备。派出"120"急救车辆的首诊医疗机构不具备相应救治能力的，急救人员应当立即将急危重症患者就近送往具备救治能力的医疗机构，并立即向市医疗急救指挥机构报告。
-/

/- 电子病历填写义务。急救人员到达现场后，应及时准确填写电子病历。 -/
def mustCompleteElectronicRecord (isEmergencyPersonnel arrivedAtScene : Bool) : Bool := isEmergencyPersonnel && arrivedAtScene
theorem mustCompleteElectronicRecordConditions (isEmergencyPersonnel arrivedAtScene : Bool) :
    mustCompleteElectronicRecord isEmergencyPersonnel arrivedAtScene = (isEmergencyPersonnel && arrivedAtScene) := rfl
example : mustCompleteElectronicRecord true true = true := by decide
example : mustCompleteElectronicRecord true false = false := by decide

/- 原文
第二十九条　"120"急救医院应当按照医疗机构病历管理相关规定，做好现场抢救、监护运送、途中救治和医疗机构接收等记录以及资料保管工作。
-/

/- 急救医院记录和资料保管。120急救医院应按规定记录现场抢救、监护运送、途中救治和接收，并保管资料。 -/
def meetsEmergencyRecordDuties (sceneRecord transportRecord transitCareRecord receptionRecord filesRetained : Bool) : Bool := sceneRecord && transportRecord && transitCareRecord && receptionRecord && filesRetained
theorem meetsEmergencyRecordDutiesConditions (sceneRecord transportRecord transitCareRecord receptionRecord filesRetained : Bool) :
    meetsEmergencyRecordDuties sceneRecord transportRecord transitCareRecord receptionRecord filesRetained = (sceneRecord && transportRecord && transitCareRecord && receptionRecord && filesRetained) := rfl
example : meetsEmergencyRecordDuties true true true true true = true := by decide
example : meetsEmergencyRecordDuties true true true false true = false := by decide

/- 原文
第三十一条　身份不明或者身份明确但无力支付费用的人员发生急危重症的，接收的"120"急救医院应当给予救治，不得拒绝、推诿或者延误救治。
对于身份不明的急危重症患者，接收的"120"急救医院应当通知公安机关、民政部门及时甄别其身份。
属于身份不明或者身份明确但无力支付费用的急危重症患者，"120"急救医院可以依据国家疾病应急救助基金管理的有关规定申请补助。
-/

/- 疾病应急救助基金的补助申请。对身份不明或身份明确但无力支付费用的急危重症患者，120急救医院可以依基金规定申请补助。 -/
def mayApplyForEmergencySubsidy (coveredHospital criticalCondition identityUnknown unableToPay : Bool) : Bool := coveredHospital && criticalCondition && (identityUnknown || unableToPay)
theorem mayApplyForEmergencySubsidyConditions (coveredHospital criticalCondition identityUnknown unableToPay : Bool) :
    mayApplyForEmergencySubsidy coveredHospital criticalCondition identityUnknown unableToPay = (coveredHospital && criticalCondition && (identityUnknown || unableToPay)) := rfl
example : mayApplyForEmergencySubsidy true true true false = true := by decide
example : mayApplyForEmergencySubsidy true true false false = false := by decide

/- 原文
第三十三条　 **禁止下列扰乱院前医疗急救秩序的行为：
（一）冒用市医疗急救指挥机构、"120"急救医院或者"120"的名称以及"120"急救车辆的标志图案；
（二）设置"120"以外的急救服务电话；
（三）假冒"120"急救车辆开展院前医疗急救活动；
（四）恶意拨打"120"急救服务电话；
（五）阻碍"120"急救车辆通行；
（六）损毁"120"急救车辆及急救器械、设备；
（七）侮辱、殴打急救人员；
（八）阻碍急救人员施救；
（九）扰乱院前医疗急救秩序的其他行为。
有本条第一款第五项至第八项情形之一的，急救人员可以向"110"求助，公安机关接到求助后应当及时派出警力到达现场处置。
-/

/- 急救服务电话的设置限制。设置120以外的急救服务电话属于本条所列禁止行为。 -/
def prohibitedAlternativeEmergencyNumber (setsEmergencyServiceNumber numberOtherThan120 : Bool) : Bool := setsEmergencyServiceNumber && numberOtherThan120
theorem prohibitedAlternativeEmergencyNumberConditions (setsEmergencyServiceNumber numberOtherThan120 : Bool) :
    prohibitedAlternativeEmergencyNumber setsEmergencyServiceNumber numberOtherThan120 = (setsEmergencyServiceNumber && numberOtherThan120) := rfl
example : prohibitedAlternativeEmergencyNumber true true = true := by decide
example : prohibitedAlternativeEmergencyNumber true false = false := by decide

/- 原文
第四十二条　 **"120"急救车辆可以依法使用警报器、标志灯具，在禁停区域或者路段临时停放，使用消防通道、应急车道。
"120"急救车辆在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制，车辆和行人应当主动让行。
对车辆或者行人因让行执行急救任务的"120"急救车辆而导致的违反交通法规的行为，公安机关交通管理部门应当免予行政处罚；对不依法让行的，"120"急救医院可以将其阻碍"120"急救车辆通行的情形通过视频记录固定证据并转交公安机关，公安机关应当依法处罚。
"120"急救车辆非执行院前医疗急救任务时，不享有本条第一款、第二款规定的道路优先通行权。
-/

/- 让行引起交通违法的免予处罚。车辆或行人因让行执行急救任务的120急救车辆而违反交通法规的，应免予行政处罚。 -/
def mustWaiveTrafficPenalty (ambulancePerformingEmergencyTask violationCausedByYielding : Bool) : Bool := ambulancePerformingEmergencyTask && violationCausedByYielding
theorem mustWaiveTrafficPenaltyConditions (ambulancePerformingEmergencyTask violationCausedByYielding : Bool) :
    mustWaiveTrafficPenalty ambulancePerformingEmergencyTask violationCausedByYielding = (ambulancePerformingEmergencyTask && violationCausedByYielding) := rfl
example : mustWaiveTrafficPenalty true true = true := by decide
example : mustWaiveTrafficPenalty true false = false := by decide

/- 原文
第四十三条　 **市人民政府可以在市医疗急救指挥机构设立公益性岗位，用于协助指挥调度、开展急救知识宣传工作。
5.  法律责任
-/

/- 公益性岗位设置主体和地点。市人民政府可以在市医疗急救指挥机构设立公益性岗位。 -/
def mayEstablishEmergencyPublicServicePosts (municipalGovernment municipalEmergencyCommandBody : Bool) : Bool := municipalGovernment && municipalEmergencyCommandBody
theorem mayEstablishEmergencyPublicServicePostsConditions (municipalGovernment municipalEmergencyCommandBody : Bool) :
    mayEstablishEmergencyPublicServicePosts municipalGovernment municipalEmergencyCommandBody = (municipalGovernment && municipalEmergencyCommandBody) := rfl
example : mayEstablishEmergencyPublicServicePosts true true = true := by decide
example : mayEstablishEmergencyPublicServicePosts true false = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市院前医疗急救管理条例»
