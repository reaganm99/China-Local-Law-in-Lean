import Std

/- 《南宁市市政设施管理条例》
南宁市人民代表大会常务委员会 · 索引公布日 1996-05-30，施行日 1996-05-30
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市市政设施管理条例»

/- 原文
第三条　本条例所称市政设施包括：
（一）城市道路：城市街道和小街小巷以及公共广场、公共停车场等供车辆、行人通行的地方；
（二）城市桥梁：河道桥梁、立交桥、人行天桥、过街地下通道、高架道路、涵洞、隧道，以及河道桥梁安全保护区；
（三）城市排水设施：雨水管道、污水管道、暗渠、明渠、泵站、污水处理厂及其附属设施；
（四）城市道路照明设施：城市道路、桥梁和不售票的公共绿地等处的照明设施；
（五）以上市政设施的附属设施。
-/

/- 第三、四项举例。城市排水设施与所列公共地点的照明设施属于市政设施 -/
def municipalUtilities (urbanDrainage coveredPublicLighting : Bool) : Bool :=
  urbanDrainage || coveredPublicLighting

theorem municipalUtilitiesTest : municipalUtilities false true = true := by decide
example : municipalUtilities false true = true := by decide
example : municipalUtilities false false = false := by decide

/- 原文
第四条　本市市政设施实行统一管理和分级负责相结合的原则。
南宁市市政设施行政主管部门（以下简称市政主管部门），主管市政设施管理工作，负责实施本条例。市市政管理部门、城区城建部门按市人民政府规定的职责负责市政设施的养护、维修。
规划、公安、工商、供电、供水、通信等有关部门应当在各自的职责范围内协同市政主管部门，共同做好市政设施管理工作。
-/

/- 养护维修职责。市市政管理部门、城区城建部门按市政府划定职责承担养护维修 -/
def municipalMaintenance (cityManager districtConstruction assigned : Bool) : Bool :=
  (cityManager || districtConstruction) && assigned

theorem municipalMaintenanceTest : municipalMaintenance false true true = true := by decide
example : municipalMaintenance false true true = true := by decide
example : municipalMaintenance true false false = false := by decide

/- 原文
第十条　严格控制城市道路开挖。因特殊情况，确需开挖的，除按规定经市规划部门办理手续外，应当经公安交通管理部门同意，市政主管部门批准，并向市政主管部门缴纳城市道路挖掘修复费和挖掘押金，领取《挖掘许可证》后，方可按照规定挖掘。
紧急抢修工程需要开挖城市道路的，应在二十四小时内补办挖掘手续，并在限定时间内回填修复。
-/

/- 常规开挖程序。特殊情况确需开挖时须办规划手续、获两部门同意或批准、缴费及押金、领证 -/
def ordinaryRoadExcavation (necessary planning police municipal fee deposit permit : Bool) : Bool :=
  necessary && planning && police && municipal && fee && deposit && permit

theorem ordinaryRoadExcavationTest : ordinaryRoadExcavation true true true true true true true = true := by decide
example : ordinaryRoadExcavation true true true true true true true = true := by decide
example : ordinaryRoadExcavation true true true true true true false = false := by decide

/- 原文
第十三条　经批准开挖道路的单位和个人应遵守下列规定：
（一）临时封闭城市道路的，应当登报通告后方可施工；
（二）横向挖掘城市道路、铺设地下管线的，应顶管施工，不能顶管施工的，应当分段开挖，保障车辆通行；
（三）施工过程中与地下设施发生冲突时，应立即停工，并报告市政主管部门及有关部门处理；
（四）在交通繁忙路段施工应在夜间10时后至次日凌晨5时进行；
（五）回填砂石料应当密实，保证工程质量，不得回填泥土或混入垃圾及其杂料；
（六）施工现场应当悬挂挖掘许可证，设置安全标志和防护设施；
（七）及时清运施工作业留下的物料和垃圾，保持市容整洁；
（八）文明施工，确保车辆和行人的安全。
-/

/- 第一项。批准开挖且临时封路时施工前须登报 -/
def roadClosurePublication (approved temporaryClosure : Bool) : Bool :=
  approved && temporaryClosure

theorem roadClosurePublicationTest : roadClosurePublication true true = true := by decide
example : roadClosurePublication true true = true := by decide
example : roadClosurePublication true false = false := by decide

/- 原文
第十四条　占用城市道路所缴纳的押金，待终止占用后，经市政主管部门验收合格，即予退还；开挖城市道路所缴纳的押金，待竣工验收满一年后，经复验，如无沉陷，予以退还，如发现沉陷，押金扣除修复费后退还，如不足抵扣，由挖掘单位补足。
-/

/- 开挖押金扣款。复验发现沉陷时以押金抵扣修复费，剩余部分退回 -/
def excavationDepositRefund (deposit repairCost : Nat) : Nat :=
  deposit - repairCost

theorem excavationDepositRefundTest : excavationDepositRefund 1000 300 = 700 := by decide
example : excavationDepositRefund 1000 300 = 700 := by decide
example : excavationDepositRefund 300 1000 = 0 := by decide

/- 原文
第十六条　履带车、铁轮车、超重车需要通过城市道路的，应事先报市政主管部门和公安交通部门批准，采取必要的保护措施，按指定的路线和规定的时间通过。
-/

/- 特殊车辆通行。所列车辆须经两部门批准并采取保护措施、遵守路线和时间 -/
def specialVehiclePassage (municipal police protection route time : Bool) : Bool :=
  municipal && police && protection && route && time

theorem specialVehiclePassageTest : specialVehiclePassage true true true true true = true := by decide
example : specialVehiclePassage true true true true true = true := by decide
example : specialVehiclePassage true false true true true = false := by decide

/- 原文
第十七条　城市道路两侧的水塘蓄水位应低于路面中心线以下五十厘米。水塘水不得外溢淹浸城市道路，因雨水满盈，水塘的使用单位或个人要无条件排水，确保城市道路不被淹浸损害。
-/

/- 水塘维护。道路两侧水塘须满足比路面中心线低五十厘米的水位限制，且不得淹浸道路 -/
def roadsidePondCompliance (levelCompliant noRoadFlooding : Bool) : Bool :=
  levelCompliant && noRoadFlooding

theorem roadsidePondComplianceTest : roadsidePondCompliance true true = true := by decide
example : roadsidePondCompliance true true = true := by decide
example : roadsidePondCompliance true false = false := by decide

/- 原文
第十八条　城市桥梁管理，包括河道桥梁安全保护区的管理。
邕江的桥梁安全保护区，是指大桥主体垂直投影面两侧各一百米范围内的陆域和水域，引桥垂直投影面两侧各三十米范围内的陆域；
邕江各支流（含湖泊）的桥梁安全保护区，系指大桥主体垂直投影面两侧各三十米范围的陆域和水域，引桥垂直投影面两侧各二十米范围的陆域。
-/

/- 所列保护区空间界限。主体横向范围邕江一百米、支流三十米，引桥陆域横向范围分别三十米、二十米 -/
def bridgeProtectionRange (mainRiver mainSpan : Bool) : Nat :=
  if mainSpan then (if mainRiver then 100 else 30) else (if mainRiver then 30 else 20)

theorem bridgeProtectionRangeTest : bridgeProtectionRange true true = 100 := by decide
example : bridgeProtectionRange true true = 100 := by decide
example : bridgeProtectionRange false false = 20 := by decide

/- 原文
第二十一条　车辆过桥应按照桥梁交通标志、标线所示的车道、限载、限速规定行驶。超载车辆确需通过桥梁时，应当经市政主管部门和公安交通管理部门批准，采取安全防范措施后方可通行。
-/

/- 超载过桥例外。确需过桥的超载车辆须获两部门批准并采取安全防范措施 -/
def overloadedBridgePassage (necessary municipal police protective : Bool) : Bool :=
  necessary && municipal && police && protective

theorem overloadedBridgePassageTest : overloadedBridgePassage true true true true = true := by decide
example : overloadedBridgePassage true true true true = true := by decide
example : overloadedBridgePassage true true false true = false := by decide

/- 原文
第二十三条　机动车辆通过经自治区人民政府批准的收费桥梁，应按规定缴纳通行费，服从管理人员的指挥和管理。
-/

/- 收费桥梁机动车通行。机动车经过自治区人民政府批准的收费桥梁须缴费并服从管理 -/
def tollBridgeObligations (motorVehicle approvedTollBridge paid complied : Bool) : Bool :=
  !(motorVehicle && approvedTollBridge) || (paid && complied)

theorem tollBridgeObligationsTest : tollBridgeObligations true true true true = true := by decide
example : tollBridgeObligations true true true true = true := by decide
example : tollBridgeObligations true true true false = false := by decide

/- 原文
第二十五条　凡向城市排水管道、沟渠排入污水的机关、企事业单位、私营企业、个体工商户，应按规定向市政主管部门缴纳排水设施使用费。
-/

/- 排水设施使用费。列举主体向城市排水管道或沟渠排入污水须缴费 -/
def drainageUserFee (coveredEntity dischargesSewage publicDrain : Bool) : Bool :=
  coveredEntity && dischargesSewage && publicDrain

theorem drainageUserFeeTest : drainageUserFee true true true = true := by decide
example : drainageUserFee true true true = true := by decide
example : drainageUserFee false true true = false := by decide

/- 原文
第二十六条　凡新建、扩建、改建工程需要接通使用城市排水管渠的单位和个人，应向市政主管部门申请并提供有关设计文件、施工图纸、排入的水量、水质、废水治理资料。经审查同意，缴纳增流费后方可组织施工，工程经市政主管部门验收合格发排放许可证后，方可排放。
-/

/- 接通工程排放许可。接通工程验收合格并取得排放许可证后方可排放 -/
def drainageConnectionRelease (accepted permitted : Bool) : Bool :=
  accepted && permitted

theorem drainageConnectionReleaseTest : drainageConnectionRelease true true = true := by decide
example : drainageConnectionRelease true true = true := by decide
example : drainageConnectionRelease true false = false := by decide

/- 原文
第二十八条　凡与城市排水管渠相通的湖、塘、溪、沟渠的水位，应兼顾城市排水的需要，不能堵水造成倒灌、淹没出水口。
-/

/- 相通水体水位要求。与排水管渠相通的水体不得堵水导致倒灌或淹没出口 -/
def connectedWaterCompliance (connected backflow outletSubmerged : Bool) : Bool :=
  !connected || (!backflow && !outletSubmerged)

theorem connectedWaterComplianceTest : connectedWaterCompliance true false false = true := by decide
example : connectedWaterCompliance true false false = true := by decide
example : connectedWaterCompliance true false true = false := by decide

/- 原文
第三十条　新设的地下管线与既有排水设施平面相交时，不允许破截排水管渠。
-/

/- 地下管线相交。新设地下管线与既有排水设施平面相交时不得破截排水管渠 -/
def drainageCrossingCompliance (newLine intersects cutsDrain : Bool) : Bool :=
  !(newLine && intersects && cutsDrain)

theorem drainageCrossingComplianceTest : drainageCrossingCompliance true true false = true := by decide
example : drainageCrossingCompliance true true false = true := by decide
example : drainageCrossingCompliance true true true = false := by decide

/- 原文
第三十四条　社会单位自行投资、集资建设的原有道路照明设施，符合城市道路照明安装质量标准，需要移交市政照明设施管理部门维护和管理的，应提供有关设计图纸、文件、技术资料和必要的维修条件，经市政主管部门验收后，方可办理移交手续。
-/

/- 照明移交手续。符合质量标准的照明设施移交须提供资料和维修条件并通过验收 -/
def lightingTransfer (quality docs repairConditions accepted : Bool) : Bool :=
  quality && docs && repairConditions && accepted

theorem lightingTransferTest : lightingTransfer true true true true = true := by decide
example : lightingTransfer true true true true = true := by decide
example : lightingTransfer true true true false = false := by decide

/- 原文
第三十五条　道路照明设施附近的树木距带电物体的安全距离不得小于1米，因自然生长而不符合安全距离标准、影响照明效果或妨碍道路照明设施维修的树木，园林绿化管理部门应当及时组织修剪；因不可抗力致使树木严重危及道路照明设施安全运行的，市政照明设施管理部门应采取紧急措施进行无偿修剪，并同时通知城市园林绿化管理部门，处理善后事宜。
-/

/- 日常修剪责任。树木因自然生长而不符合安全距离、影响照明或妨碍维修时由园林绿化部门修剪 -/
def ordinaryTreeTrimming (naturalGrowth unsafeDistance affectsLighting impedesMaintenance : Bool) : Bool :=
  naturalGrowth && (unsafeDistance || affectsLighting || impedesMaintenance)

theorem ordinaryTreeTrimmingTest : ordinaryTreeTrimming true false true false = true := by decide
example : ordinaryTreeTrimming true false true false = true := by decide
example : ordinaryTreeTrimming true false false false = false := by decide

/- 原文
第四十条　越权审批占用、挖掘市政设施的，其批文无效；对审批单位的主管人员和有关责任人员，由其所在单位或者上级主管部门给予行政处分或者经济处罚。
-/

/- 越权审批。占用或开挖市政设施的越权批文无效 -/
def municipalApprovalInvalid (occupation excavation beyondAuthority : Bool) : Bool :=
  (occupation || excavation) && beyondAuthority

theorem municipalApprovalInvalidTest : municipalApprovalInvalid false true true = true := by decide
example : municipalApprovalInvalid false true true = true := by decide
example : municipalApprovalInvalid false true false = false := by decide

/- 原文
第四十一条　逾期不缴纳市政设施占用费，道路挖掘修复费，损害排水设施补偿费，增流费的，每超过一天加收千分之五的滞纳金；到期不缴纳罚款的，每日按罚款数额的百分之三加处罚款。
-/

/- 逐日加收比率。列举费用滞纳金每日千分之五，罚款加处罚款每日百分之三，返回千分率乘逾期日数 -/
def municipalSurchargePerMille (isFine : Bool) (days : Nat) : Nat :=
  (if isFine then 30 else 5) * days

theorem municipalSurchargePerMilleTest : municipalSurchargePerMille true 3 = 90 := by decide
example : municipalSurchargePerMille true 3 = 90 := by decide
example : municipalSurchargePerMille false 3 = 15 := by decide

/- 原文
第四十五条　市政主管部门和管理部门工作人员不履行职责、玩忽职守造成损失的，滥用职权、徇私舞弊、贪污受贿的，由其所在机关单位或上级行政机关依照有关法律、法规的规定给予行政处分；情节严重构成犯罪的，依法追究刑事责任。
-/

/- 处分的失职与职务违法情形。不履职或玩忽职守造成损失，或有滥权、徇私、贪污受贿时依法给予行政处分 -/
def municipalStaffDiscipline (omission negligence loss abuse favoritism corruption : Bool) : Bool :=
  ((omission || negligence) && loss) || abuse || favoritism || corruption

theorem municipalStaffDisciplineTest : municipalStaffDiscipline true false true false false false = true := by decide
example : municipalStaffDiscipline true false true false false false = true := by decide
example : municipalStaffDiscipline true false false false false false = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市市政设施管理条例»
