import Std

/- 《东莞市气象灾害防御条例》
东莞市人民代表大会常务委员会 · 索引公布日 2022-06-14，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市气象灾害防御条例»

/- 原文
第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》《中华人民共和国突发事件应对法》《气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 防灾及保护目的。条例旨在加强气象灾害防御、减轻灾害损失并保障人民生命财产安全。 -/
inductive WeatherPurpose where
  | strengthenPrevention | reduceLoss | protectLifeAndProperty | setUtilityPrices

def weatherDisasterPurposeDuty : WeatherPurpose → Bool
  | .strengthenPrevention => true
  | .reduceLoss => true
  | .protectLifeAndProperty => true
  | _ => false
theorem weatherDisasterPurpose : weatherDisasterPurposeDuty .strengthenPrevention = true := by decide
example : weatherDisasterPurposeDuty .setUtilityPrices = false := by decide
example : weatherDisasterPurposeDuty .protectLifeAndProperty = true := by decide

/- 原文
第四条　市气象部门负责灾害性天气的监测、预报、预警以及气候可行性论证、气象灾害风险评估、人工影响天气等气象灾害防御的管理、服务和监督工作，指导有关部门和镇人民政府（街道办事处）做好气象次生、衍生灾害的监测、预报、预警和减灾等工作。
市应急管理部门负责统一组织、统一指挥、统一协调气象灾害突发事件应急救援，统筹综合防灾减灾救灾工作。
发展改革、教育、工业和信息化、公安、民政、财政、自然资源、住房城乡建设、交通运输、水务、农业农村、文化广电旅游体育、卫生健康、林业、城市管理综合执法、轨道交通、海事、供水、供电、通信等其他有关部门和单位应当按照各自职责共同做好气象灾害防御工作。
-/

/- 市气象部门灾害性天气业务。市气象部门负责灾害性天气监测、预报和预警。 -/
inductive MeteorologicalTask where
  | monitor | forecast | warn | coordinateEmergencyRescue

def meteorologicalAgencyTasksDuty : MeteorologicalTask → Bool
  | .monitor => true
  | .forecast => true
  | .warn => true
  | _ => false
theorem meteorologicalAgencyTasks : meteorologicalAgencyTasksDuty .monitor = true := by decide
example : meteorologicalAgencyTasksDuty .coordinateEmergencyRescue = false := by decide
example : meteorologicalAgencyTasksDuty .warn = true := by decide

/- 原文
第十三条　下列部门应当根据预防暴雨气象灾害的需要，在各自职责内，开展相关防御工作：
（一）城市管理综合执法部门应当巡查易涝点、垃圾填埋场等重点防御区域，及时清理雨水篦子等排水设施，确保排水顺畅；
（二）住房城乡建设、交通运输、水务等部门应当督促建设单位和施工单位对在建工地的简易工棚、地下空间、边坡、挡土墙等场所开展安全检查；
（三）交通运输部门应当组织开展对灾害易发区、危险区内的主要道路及附属设施的监督检查；
（四）轨道交通部门应当组织开展对地势低洼车站、通风口、过渡段、长大区间等重点区域排水设备设施的监督检查。
水务部门应当会同城市管理综合执法、公安机关交通管理等部门成立联合应急小组，在气象部门发布暴雨黄色及以上预警信号后，在严重易涝点现场开展值守。
-/

/- 第二款联合应急小组值守。气象部门发布暴雨黄色及以上预警后，联合应急小组在严重易涝点现场值守。 -/
inductive RainWarning where
  | none | blue | yellow | orange | red

def severeSiteDuty (atSevereSite : Bool) (warning : RainWarning) : Bool :=
  atSevereSite && (match warning with
    | .yellow | .orange | .red => true
    | _ => false)
theorem yellowWarningBoundary : severeSiteDuty true .yellow = true := by decide
example : severeSiteDuty true .blue = false := by decide
example : severeSiteDuty false .red = false := by decide

/- 原文
第十四条　地铁、地下商城、地下车库、地下通道、地下实验室等低洼易涝地点经营管理单位，应当做好排涝设施的完善和维护，配备沙袋、挡水板、排水泵等应急物资和设备，对低洼地段室外供用电设施做好安全防护，设置警示标志，并根据暴雨等级采取相应措施疏散群众。
-/

/- 警示标志。低洼易涝地点的经营管理单位应设置警示标志。 -/
def warningSignDutyRule (operator lowLyingFloodProne : Bool) : Bool := operator && lowLyingFloodProne
theorem warningSignDuty : warningSignDutyRule true true = true := by decide
example : warningSignDutyRule true false = false := by decide
example : warningSignDutyRule true true = true := by decide

/- 原文
第十五条　雷电防护装置所有权人、管理人或者使用人应当做好雷电防护装置的日常维护。
镇人民政府（街道办事处）应当对建筑物、构筑物雷电防护装置的安装和维护开展安全检查，督促建筑物、构筑物所有权人、管理人或者使用人及时安装符合国家标准的雷电防护装置并进行维护。
-/

/- 第一款日常维护主体。雷电防护装置的所有权人、管理人或者使用人承担日常维护职责。 -/
inductive LightningDeviceRole where
  | owner | manager | user | visitor

def lightningMaintenanceDuty : LightningDeviceRole → Bool
  | .owner => true
  | .manager => true
  | .user => true
  | _ => false
theorem lightningMaintenance : lightningMaintenanceDuty .owner = true := by decide
example : lightningMaintenanceDuty .visitor = false := by decide
example : lightningMaintenanceDuty .user = true := by decide

/- 原文
第二十二条　市人民政府应当根据气象灾害的危害程度和应急预案，宣布采取停工、停产、停运、停业等一项或者多项应急处置措施，下列部门应当根据职责做好抢险救灾和保障社会基本运行相关工作：
（一）应急管理部门应当启用应急救援物资储备，调用救灾设备和设施，组织协调开展人员转移和受灾群众救助工作，向受灾群众提供避难场所和生活必需品；
（二）公安机关交通管理部门应当划定警戒区，标明和封闭危险区域，实行交通管制；
（三）卫生健康部门应当及时救治受灾人员，对受灾人员提供医疗救护和卫生防疫等保障措施；
（四）发展改革部门应当做好粮食和救灾物资的储备管理工作，依法报请省人民政府实施临时价格干预措施；
（五）水务部门组织临时加固堤防和堵截缺口，及时采取河道分洪、开闸泄洪等紧急排水调度措施；
（六）交通运输部门根据预警信息和有关指令，及时调度在港作业船舶至安全区域避险，督促港口码头等运输企业增设挡水设施等防御措施；
（七）通信运营单位应当及时启用应急通信系统，保障抢险救灾工作通信畅通；
（八）供水、供电企业应当优先保障应急指挥、抢险、救治、通信、庇护等单位和场所的用水用电需求。
-/

/- 第四项发展改革部门工作。发展改革部门负责粮食及救灾物资储备管理，并依法报请省政府实施临时价格干预措施。 -/
inductive DevelopmentReformTask where
  | manageReserves | requestPriceIntervention | dispatchPortVessels

def developmentReformTasksDuty : DevelopmentReformTask → Bool
  | .manageReserves => true
  | .requestPriceIntervention => true
  | _ => false
theorem developmentReformTasks : developmentReformTasksDuty .manageReserves = true := by decide
example : developmentReformTasksDuty .dispatchPortVessels = false := by decide
example : developmentReformTasksDuty .requestPriceIntervention = true := by decide

/- 原文
第二十五条　台风预警信号生效期间，农业农村部门应当协助当地政府做好渔业防台风避险工作，督促指导海上渔船、设施和人员撤离避险；商船应当按照海事部门的指令，避开受影响海域，驶离危险区域或者在指定的港区、锚地、停泊区避风;其他船舶应当执行主管部门的防御指令，及时采取驶离危险水域、回港避风、转港避风等避险措施。
-/

/- 商船执行指令。台风预警信号生效期间，商船应按照海事部门指令避险。 -/
def merchantVesselDutyRule (warningActive merchantVessel : Bool) : Bool := warningActive && merchantVessel
theorem merchantVesselDuty : merchantVesselDutyRule true true = true := by decide
example : merchantVesselDutyRule false true = false := by decide
example : merchantVesselDutyRule true true = true := by decide

/- 原文
第二十八条　有下列行为之一的，由市气象、住房城乡建设、交通运输、水务等部门按照权限责令改正，并依照国家、省有关法律、法规和规章规定给予行政处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
(一)按照有关防雷国家标准应当安装雷电防护装置而拒不安装的；
(二)使用不符合有关防雷国家标准的雷电防护装置或者产品的；
(三)违反本条例第十六条第一款的规定，未对雷电防护装置进行检测或者经检测不合格又拒不整改的。
-/

/- 第三项未检测或拒不整改。属规定检测义务范围内，未检测或经检测不合格后拒不整改，触发本条行政处理。 -/
def lightningTestEnforcement (covered tested failed refused : Bool) : Bool :=
  covered && (!tested || (failed && refused))
theorem failedTestRefusal : lightningTestEnforcement true true true true = true := by decide
example : lightningTestEnforcement true true true false = false := by decide
example : lightningTestEnforcement true false false false = true := by decide

end LocalLaw.«广东省».«东莞市».«东莞市气象灾害防御条例»
