import Std

/- 《汉中市住宅小区物业服务监督条例》
汉中市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
-/

namespace LocalLaw.«陕西省».«汉中市».«汉中市住宅小区物业服务监督条例»

/- 原文
第四条　住宅小区物业服务监督遵循党建引领、政府主导、社会参与、尊重自治、协同治理、依法监管的原则。
-/

/- 物业服务监督原则。同时纳入党建引领、政府主导、社会参与、尊重自治、协同治理和依法监管 -/
def propertyOversightPrinciples (party government participation autonomy coordination lawful : Bool) : Bool :=
  party && government && participation && autonomy && coordination && lawful
theorem propertyOversightPrinciplesRejectsMissingLawful (party government participation autonomy coordination : Bool) :
    propertyOversightPrinciples party government participation autonomy coordination false = false := by
  simp [propertyOversightPrinciples]
example : propertyOversightPrinciples true true true true true true = true := by decide
example : propertyOversightPrinciples true true true true true false = false := by decide

/- 原文
第九条　市、县（区）人民政府有关部门应当按照各自职责，做好住宅小区物业服务区域内的相关监督管理工作：
（一）发展和改革部门会同住房和城乡建设部门、市场监督管理部门负责实行政府指导价的物业服务收费政策的制定；
（二）公安机关负责监督检查治安管理等相关工作；
（三）应急管理部门负责消防和其他应急救援工作，消防救援机构负责具体实施；
（四）卫生健康部门负责突发公共卫生事件的预防和应对处置；
（五）自然资源部门负责对违反规划建筑的认定；
（六）生态环境部门负责监督检查污染环境的行为，防治噪声污染、光污染等环境污染；
（七）城市管理综合执法部门负责依法查处违规搭建，损坏绿地，任意涂写刻画、贴挂广告等影响城市市容环境的行为；
（八）市场监督管理部门负责监督检查价格公示、违规收费、特种设备安全、市场计量等行为；
（九）国防动员部门负责查处破坏、侵占人民防空工程设施的行为，监督检查使用单位履行人民防空工程设施维护管理责任；
（十）水、电、气、暖、通信等公共服务监管部门负责做好相关监督检查工作；
（十一）其他有关部门按照各自职责，做好物业服务区域内的相关监督管理工作。
-/

/- 第一项政府指导价政策制定。发展改革部门会同住房城乡建设和市场监督管理部门制定政策 -/
def guidedChargePolicy (development housing market : Bool) : Bool :=
  development && housing && market
theorem guidedChargePolicyRejectsMissingMarket (development housing : Bool) :
    guidedChargePolicy development housing false = false := by
  simp [guidedChargePolicy]
example : guidedChargePolicy true true true = true := by decide
example : guidedChargePolicy true true false = false := by decide

/- 原文
第二十一条　物业服务人应当建立和保存与业主权益相关的下列物业服务档案和资料：
（一）小区共有部分经营管理档案；
（二）小区监控系统、电梯、水泵、消防设施等共有部分、共用设施设备档案及其管理、运行、维修、养护记录；
（三）水箱清洗记录及水箱水质检测报告；
（四）住宅装饰装修相关资料；
（五）业主名册及联系方式；
（六）签订的供水、供电、垃圾清运等书面协议；
（七）物业服务活动中形成的与业主权益相关的其他资料。
-/

/- 第三项水箱相关档案。物业服务人建立并保存水箱清洗记录及水质检测报告 -/
def waterTankRecords (cleaning qualityReport : Bool) : Bool :=
  cleaning && qualityReport
theorem waterTankRecordsRejectsMissingQualityreport (cleaning : Bool) :
    waterTankRecords cleaning false = false := by
  simp [waterTankRecords]
example : waterTankRecords true true = true := by decide
example : waterTankRecords true false = false := by decide

/- 原文
第二十九条　发生下列危及人身财产、房屋使用安全等紧急情况，需要立即对物业服务区域内共有部分、共用设施设备进行维修和更新、改造的，依照应急使用维修资金的有关规定办理。
（一）电梯故障；
（二）消防设施故障；
（三）屋顶、外墙渗漏；
（四）二次供水水泵运行中断；
（五）排水设施堵塞、爆裂；
（六）楼体外立面存在脱落危险；
（七）其他危及人身财产、房屋使用安全的紧急情况。
维修资金应急使用办法由市人民政府另行规定。
-/

/- 第三项紧急维修。共有屋顶或外墙渗漏且危及安全并须立即维修时依应急使用维修资金的规定办理 -/
def leakEmergencyFunding (commonRoofOrWallLeak safetyThreat immediateWork : Bool) : Bool :=
  commonRoofOrWallLeak && safetyThreat && immediateWork
theorem leakWithoutUrgency (commonRoofOrWallLeak safetyThreat : Bool) :
    leakEmergencyFunding commonRoofOrWallLeak safetyThreat false = false := by
  simp [leakEmergencyFunding]
example : leakEmergencyFunding true true true = true := by decide
example : leakEmergencyFunding true true false = false := by decide

/- 原文
第三十四条　物业管理区域内照明、景观、消防、安防、电梯等归属业主共有公共配套设施设备的用水、用电费用以及电梯维护保养和年检费用计入物业服务费成本，不得单独收取。
-/

/- 共有电梯保养及年检费。列入物业服务费成本且不得单独收取 -/
inductive ElevatorCharge34 where
  | maintenance | annualInspection | unrelated
def elevatorCostTreatment : ElevatorCharge34 → Option (Bool × Bool)
  | .maintenance | .annualInspection => some (true, false)
  | .unrelated => none
theorem maintenanceIncluded : elevatorCostTreatment .maintenance = some (true, false) := rfl
example : elevatorCostTreatment .annualInspection = some (true, false) := rfl
example : elevatorCostTreatment .unrelated = none := rfl

/- 原文
第三十六条　物业服务费根据房屋的建筑面积按月计收，物业服务合同对计收时间另有约定的除外。
（一）已办理不动产权属证书的房屋，按照权属证书记载的建筑面积计算；
（二）已出售但尚未取得不动产权属证书的房屋，按买卖合同记载的建筑面积计算。不动产权属证书办理后，次月起按照不动产权属证书记载的建筑面积计算。
纳入物业管理范围已竣工但尚未出售，或者因建设单位原因未按时交付给物业买受人的房屋，物业服务费由建设单位全额交纳。符合交付条件的房屋，物业服务费从交付次日起由业主按月交纳。
-/

/- 已出售房屋计费建筑面积。未取得证书按买卖合同记载面积，办理证书后次月起按证书记载面积 -/
def soldHomeBillingArea (contractArea : Nat) (certificate : Option (Nat × Nat))
    (billingMonth : Nat) : Nat :=
  match certificate with
  | none => contractArea
  | some (issuedMonth, recordedArea) =>
    if issuedMonth < billingMonth then recordedArea else contractArea
theorem certificateMonthUsesContract (contractArea recordedArea month : Nat) :
    soldHomeBillingArea contractArea (some (month, recordedArea)) month = contractArea := by
  simp [soldHomeBillingArea]
example : soldHomeBillingArea 96 (some (5, 94)) 6 = 94 := by decide
example : soldHomeBillingArea 96 (some (5, 94)) 5 = 96 := by decide

end LocalLaw.«陕西省».«汉中市».«汉中市住宅小区物业服务监督条例»
