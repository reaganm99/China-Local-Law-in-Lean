# 抚州市地方性法规

[返回江西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 9 件**　共归档 9 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 310 / 310 个可计条号，其中 301 条涉及具体规则，另有 9 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [抚州市住宅区物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746)

索引公布日 2024-06-14，施行日 2024-06-14。

> 第四条　市、县（区）人民政府住房和城乡建设主管部门是本辖区物业管理主管部门，负责本辖区物业管理活动的监督管理工作。
> 市、县（区）人民政府城市管理、自然资源、发展改革、公安、国防动员、民政、生态环境、市场监督管理、消防救援等部门和机构，以及供水、供电、供气、通信、有线电视等公用事业经营单位应当按照各自职责，依法做好物业管理的相关管理和服务工作。

[第 4 条 · 第一款物业管理监督职责 · 查看 Lean 形式化](抚州市住宅区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款物业管理监督职责。市、县（区）政府住房和城乡建设主管部门负责本辖区物业管理活动的监督管理 -/
def hasLocalSupervisionDuty (isHousingDepartment isPropertyManagement inJurisdiction : Bool) : Bool :=
  isHousingDepartment && isPropertyManagement && inJurisdiction

theorem outsideJurisdictionExcludesLocalDuty (isHousingDepartment isPropertyManagement : Bool) :
    hasLocalSupervisionDuty isHousingDepartment isPropertyManagement false = false := by
  simp [hasLocalSupervisionDuty]

example : hasLocalSupervisionDuty true true true = true := by decide
example : hasLocalSupervisionDuty false true true = false := by decide
```

</details>

> 第十八条　临时管理规约或者业主大会议事规则可以约定，经依法通知仍逾期未参加投票的业主，视为已参与表决，其投票权数计入已投票的多数方。
> 临时管理规约或者业主大会议事规则约定前款表决规则的，建设单位应当在售房时向物业买受人提示该表决规则，业主大会筹备组或者业主委员会应当在业主大会会议召开前向业主提示该表决规则，如实记录业主参加投票情况，并公示因逾期未参加投票而计入已表决多数方的业主名单。

[第 18 条 · 第一款逾期未投票的归票 · 查看 Lean 形式化](抚州市住宅区物业管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款逾期未投票的归票。规则有约定且业主经依法通知仍逾期未参加投票时，视为已参与表决并将其投票权数计入已投票的多数方 -/
def deemedVoteForMajority (ruleAdopted lawfullyNotified deadlinePassed voted : Bool) : Bool :=
  ruleAdopted && lawfullyNotified && deadlinePassed && !voted

theorem lawfulNoticeRequiredForDeemedVote (ruleAdopted deadlinePassed voted : Bool) :
    deemedVoteForMajority ruleAdopted false deadlinePassed voted = false := by
  simp [deemedVoteForMajority]

example : deemedVoteForMajority true true true false = true := by decide
example : deemedVoteForMajority true true true true = false := by decide
```

</details>

> 第二十五条　物业服务企业应当提供下列基本服务项目：
> （一）电梯、消防设施、人防工程、防雷装置、视频监控图像信息系统等特殊设施设备的安全运行、校验检修、维护保养，公共照明等其他共用部位和共用设施设备的使用管理、维修养护；
> （二）公共绿地、草木及绿化设施的养护、管理；
> （三）环境卫生清扫保洁；
> （四）疏散通道和消防车通道管理、车辆行驶和停放秩序管理；
> （五）住宅区进出人员和车辆管理，保卫值班及定期巡逻，监控视频实时监视并留存图像信息十五日以上；
> （六）对物业装修的管理，对物业使用中违反禁止规定的行为进行告知、劝阻、报告，对物业使用纠纷进行调解；
> （七）物业维修、改造费用的账务管理；
> （八）物业档案和物业服务、财务档案的保管与查询服务；
> （九）治安和消防等安全防范、公共秩序维护等事项的协助管理服务。

[第 25 条 · 仅第（二）、（三）、（六）至（八）项 · 查看 Lean 形式化](抚州市住宅区物业管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅第（二）、（三）、（六）至（八）项。物业服务企业提供绿化养护管理、清扫保洁、装修和使用管理、维修改造费用账务管理及档案保管查询。 -/
structure BasicServices where
  greeneryCareAndManagement : Bool
  sanitationCleaning : Bool
  renovationManagement : Bool
  notifyDiscourageAndReportProhibitedUse : Bool
  mediateUseDisputes : Bool
  repairAndAlterationAccounting : Bool
  keepPropertyServiceAndFinancialArchives : Bool
  offerArchiveAccess : Bool

def requirementsMet (s : BasicServices) : Bool :=
  s.greeneryCareAndManagement && s.sanitationCleaning && s.renovationManagement &&
  s.notifyDiscourageAndReportProhibitedUse && s.mediateUseDisputes &&
  s.repairAndAlterationAccounting && s.keepPropertyServiceAndFinancialArchives &&
  s.offerArchiveAccess

theorem archive_access_required (s : BasicServices) (h : s.offerArchiveAccess = false) :
    requirementsMet s = false := by
  simp [requirementsMet, h]

example : requirementsMet ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : requirementsMet ⟨true, true, true, true, true, true, true, false⟩ = false := rfl
```

</details>

### [抚州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede)

索引公布日 2022-04-18，施行日 2022-05-01。

> 第十条　本市按照重点管理区和一般管理区实行分区域养犬管理。
> 重点管理区是指市、县（区）城市建成区，以及市、县（区）人民政府划定并向社会公布的其他区域。
> 一般管理区是指重点管理区以外的区域。

[第 10 条 · 第二、三款管理区分类 · 查看 Lean 形式化](抚州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款管理区分类。城市建成区或者由市、县（区）政府划定并公布的其他区域属于重点管理区 -/
def isPriorityArea (builtUp designated published : Bool) : Bool :=
  builtUp || (designated && published)

theorem designatedAreaNeedsPublication (published : Bool) :
    isPriorityArea false true published = published := by
  rfl

example : isPriorityArea true false false = true := by decide
example : isPriorityArea false true false = false := by decide
```

</details>

> 第十四条　本市实行犬只定期免疫接种狂犬病疫苗制度。
> 犬只出生满三个月的，养犬人应当定期为犬只免疫接种狂犬病疫苗。免疫有效期届满前三十日内，养犬人应当重新对犬只免疫接种狂犬病疫苗。免疫接种费用由养犬人承担。

[第 14 条 · 仅第二款末句 · 查看 Lean 形式化](抚州市养犬管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅第二款末句。免疫接种费用由养犬人承担。 -/
inductive CostBearer where
  | keeper | serviceProvider
  deriving DecidableEq

def costAllocatedAsRequired (bearer : CostBearer) : Bool :=
  match bearer with
  | .keeper => true
  | .serviceProvider => false

theorem keeper_bears_cost (bearer : CostBearer) :
    costAllocatedAsRequired bearer = true ↔ bearer = .keeper := by
  cases bearer <;> decide

example : costAllocatedAsRequired .keeper = true := rfl
example : costAllocatedAsRequired .serviceProvider = false := rfl
```

</details>

> 第二十四条　任何单位和个人发现走失犬、流浪犬、弃养犬、无主犬，可以将其送交犬只收留救助机构或者场所，或者报告所在地公安机关处理。

[第 24 条 · 发现犬只后的送交和报告 · 查看 Lean 形式化](抚州市养犬管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现犬只后的送交和报告。发现走失犬、流浪犬、弃养犬、无主犬可以送交收留救助机构或场所，或者向所在地公安机关报告 -/
def followsListedHandling (foundListedDog deliveredToShelter reportedToLocalPolice : Bool) : Bool :=
  foundListedDog && (deliveredToShelter || reportedToLocalPolice)

theorem localReportWhenNotDelivered (reportedToLocalPolice : Bool) :
    followsListedHandling true false reportedToLocalPolice = reportedToLocalPolice := by
  rfl

example : followsListedHandling true true false = true := by decide
example : followsListedHandling true false false = false := by decide
```

</details>

> 第二十六条　犬只收留救助机构或者场所应当建立犬只健康检查、防疫、绝育、领养以及病死犬只无害化处理等管理制度，对收留的犬只采取必要的免疫、绝育、治疗等措施，及时将相关信息录入养犬管理服务信息系统。

[第 26 条 · 仅相关信息录入义务 · 查看 Lean 形式化](抚州市养犬管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅相关信息录入义务。犬只收留救助机构或者场所须及时将相关信息录入养犬管理服务信息系统。 -/
def informationDutyMet (entered timely : Bool) : Bool := entered && timely

theorem late_entry_insufficient (entered : Bool) :
    informationDutyMet entered false = false := by cases entered <;> rfl

example : informationDutyMet true true = true := rfl
example : informationDutyMet true false = false := rfl
```

</details>

### [抚州市城市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7)

索引公布日 2024-06-14，施行日 2024-09-01。

> 第十一条　地下管线工程施工前，除依法免予施工许可的外，建设单位应当依法申请办理施工许可证；与主体工程同步建设的地下管线工程，应当依法与主体工程一并办理施工许可证。
> 地下管线工程施工需要临时占用或者挖掘城市道路的，建设单位应当依法申请办理城市道路临时占用、挖掘审批手续。新建、改建、扩建的城市道路交付使用后五年内，大修的城市道路竣工后三年内，不得挖掘；因特殊情况需要挖掘的，应当经市、县（区）人民政府批准。
> 地下管线发生故障需要挖掘道路紧急抢修的，可以先行破路抢修，并同时通知城市管理部门和公安机关交通管理部门，在二十四小时内按照规定补办批准手续。
> 地下管线工程施工可能影响交通安全、环境保护、文物保护、绿化、消防、军事、人民防空、测量标志、航道、河道、城市地表及地下水系、公路等设施的，应当征求相关管理部门意见或者依法办理审批手续。

[第 11 条 · 第一款施工许可申请 · 查看 Lean 形式化](抚州市城市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款施工许可申请。地下管线工程除依法免予施工许可外应在施工前申请许可，与主体工程同步建设的应一并办理 -/
inductive PermitApplication where
  | exempt
  | separate
  | joint
  deriving DecidableEq

def applicationBeforeConstruction (lawfullyExempt simultaneous : Bool) : PermitApplication :=
  if lawfullyExempt then .exempt else if simultaneous then .joint else .separate

theorem lawfulExemptionRemovesApplication (simultaneous : Bool) :
    applicationBeforeConstruction true simultaneous = .exempt := by
  rfl

example : applicationBeforeConstruction false true = .joint := by decide
example : applicationBeforeConstruction false false ≠ .joint := by decide
```

</details>

> 第二十二条　地下管线权属单位应当负责所属地下管线的运行安全，履行下列责任：
> （一）按照有关标准和要求设置安全技术防范设施，定期评估地下管线运行状态，严格执行安全技术规程；
> （二）建立地下管线监测预警机制，重点监测监控输送有毒有害、易燃易爆等物质以及其他可能产生危险情形的地下管线及其所涉区域；
> （三）建立地下管线隐患排查制度，定期排查、及时整治消除安全隐患；
> （四）建立地下管线巡护制度，开展日常巡查和定期维护并做好记录，及时修复破损管线、更换老化管线、补充缺失管线，保持地下管线完好、安全；
> （五）制定地下管线应急预案和现场处置方案，配备应急物资，定期开展应急演练；
> （六）建立地下管线信息档案制度，配合做好地下管线普查工作；
> （七）法律、法规规定的其他责任。

[第 22 条 · 第六项信息档案与普查 · 查看 Lean 形式化](抚州市城市地下管线管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项信息档案与普查。权属单位应就所属地下管线建立信息档案制度并配合地下管线普查 -/
def meetsRecordAndSurveyDuty (recordsEstablished surveyCooperation : Bool) : Bool :=
  recordsEstablished && surveyCooperation

theorem archivingStillRequiresSurveyCooperation (surveyCooperation : Bool) :
    meetsRecordAndSurveyDuty true surveyCooperation = surveyCooperation := by
  rfl

example : meetsRecordAndSurveyDuty true true = true := by decide
example : meetsRecordAndSurveyDuty true false = false := by decide
```

</details>

### [抚州市电动自行车通行管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c)

索引公布日 2020-10-28，施行日 2021-01-01。

> 第八条　禁止拼装、非法改装、非法加装电动自行车。禁止对出厂后的电动自行车实施下列行为：
> （一）加装、改装电动机和蓄电池等动力装置；
> （二）拆除或者改动限速装置；
> （三）加装车篷、车厢、挂架或者加装、改装座位（儿童安全座椅除外）等装置，改变电动自行车外形结构影响通行安全；
> （四）安装高分贝喇叭、音响等设备；
> （五）加装、改装车灯影响通行安全；
> （六）其他影响电动自行车通行安全的改装、加装行为。
> 禁止销售拼装、非法改装、非法加装的电动自行车。禁止驾驶拼装、非法改装、非法加装的电动自行车上道路行驶。

[第 8 条 · 第三款的销售禁令 · 查看 Lean 形式化](抚州市电动自行车通行管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的销售禁令。拼装、非法改装或非法加装的电动自行车禁止销售。 -/
def saleProhibited (assembled illegallyModified illegallyAdded : Bool) : Bool :=
  assembled || illegallyModified || illegallyAdded

theorem illegalAdditionBarsSale (assembled illegallyModified : Bool) :
    saleProhibited assembled illegallyModified true = true := by
  cases assembled <;> cases illegallyModified <;> decide

example : saleProhibited false true false = true := by decide
example : saleProhibited false false false = false := by decide
```

</details>

> 第十条　电动自行车所有人应当向居住地公安机关交通管理部门申请办理电动自行车登记，现场交验车辆并提交下列材料：
> (一)车辆所有人身份证明；
> (二)购车发票等车辆来历证明；
> (三)车辆出厂合格证明。
> 电动自行车所有人委托代理人申请车辆登记的，还应当提供委托书和委托代理人身份证明。
> 不符合电动自行车强制性国家标准或者未获得电动自行车强制性产品认证的，不予登记。

[第 10 条 · 登记材料及现场交验 · 查看 Lean 形式化](抚州市电动自行车通行管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记材料及现场交验。向居住地部门申请并现场交验，提交身份证明、来历证明及合格证明。委托代理时还须提交委托书和代理人身份证明。 -/
def registrationSubmissionComplete
    (localOffice vehiclePresented ownerId provenance certificate viaProxy letter proxyId : Bool) :
    Bool :=
  localOffice && vehiclePresented && ownerId && provenance && certificate &&
    (!viaProxy || (letter && proxyId))

theorem missingProxyLetterFails (proxyId : Bool) :
    registrationSubmissionComplete true true true true true true false proxyId = false := by
  cases proxyId <;> decide

example : registrationSubmissionComplete true true true true true true true true = true :=
  by decide
example : registrationSubmissionComplete true false true true true false false false = false :=
  by decide
```

</details>

> 第二十三条　违反本条例规定驾驶电动自行车的，由公安机关交通管理部门按照下列规定处理：
> （一）违反本条例第十四条第一款第三项规定，通过有交通信号灯控制的交叉路口，遇有停止信号时，未按要求停在指定区域的，处二十元罚款；
> （二）违反本条例第十四条第一款第四项规定，驾驶制动器或者喇叭失效或者车灯损坏的电动自行车上道路行驶，夜间驾驶未开启灯光或者无反光装置的电动自行车上道路行驶的，处二十元罚款；
> （三）违反本条例第十四条第一款第五项规定，未避让行人的，处二十元罚款；
> （四）违反本条例第十四条第一款第六项规定，变更车道、靠边停车时，未减速慢行，未提前开启转向灯或者鸣喇叭的，处二十元罚款；
> （五）违反本条例第十四条第一款第七项规定，超车时妨碍被超越的车辆行驶的，处二十元罚款；
> （六）违反本条例第十四条第二款规定，驾乘人员未佩戴安全头盔的，处警告或者二十元罚款；
> （七）违反本条例第十五条第四项规定，拨打接听手持电话、观看视频等妨碍安全驾驶的，处二十元罚款。

[第 23 条 · 第三项的未避让行人罚款 · 查看 Lean 形式化](抚州市电动自行车通行管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项的未避让行人罚款。违反第十四条第一款第五项未避让行人的，由公安机关交通管理部门处二十元罚款。 -/
def pedestrianYieldFine (riding failingToYield : Bool) : Option Nat :=
  if riding && failingToYield then some 20 else none

theorem failureToYieldFine :
    pedestrianYieldFine true true = some 20 := by decide

example : pedestrianYieldFine true true = some 20 := by decide
example : pedestrianYieldFine true false = none := by decide
```

</details>

> 第二十四条　违反本条例第十六条第一款规定，在道路上违法停放电动自行车的，由公安机关交通管理部门责令改正，处十元罚款；违法停放在住宅区内，妨碍行人和其他车辆正常通行的，由城市管理部门依照《抚州市住宅区物业管理条例》规定处理。
> 违反本条例第十六条第二款规定，占用消防车通道、疏散通道、安全出口、楼梯间停放电动自行车或者给电动自行车充电的，由消防救援机构、城市管理部门、公安派出所按照各自职责依照《中华人民共和国消防法》《江西省消防条例》等有关法律、法规规定处理。
> 消防安全重点单位未按照本条例第十六条第三款规定履行电动自行车消防安全管理责任的，由消防救援机构、城市管理部门、公安派出所按照各自职责依照《中华人民共和国消防法》《江西省消防条例》等有关法律、法规规定处理。

[第 24 条 · 第一款的道路违法停放 · 查看 Lean 形式化](抚州市电动自行车通行管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的道路违法停放。在道路上违法停放电动自行车时，公安机关交通管理部门责令改正并处十元罚款。 -/
def roadParkingMeasures (onRoad illegallyParked : Bool) : Bool × Option Nat :=
  if onRoad && illegallyParked then (true, some 10) else (false, none)

theorem roadParkingRequiresCorrectionAndFine :
    roadParkingMeasures true true = (true, some 10) := by decide

example : roadParkingMeasures false true = (false, none) := by decide
example : roadParkingMeasures true true = (true, some 10) := by decide
```

</details>

> 第二十六条　公安机关交通管理部门依照本条例扣留车辆的，应当当场出具凭证，告知当事人在规定期限内接受处理。当事人逾期未接受处理且经公告三个月仍未接受处理的，由公安机关交通管理部门对扣留车辆依法处理。

[第 26 条 · 扣留车辆的告知与逾期处理 · 查看 Lean 形式化](抚州市电动自行车通行管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扣留车辆的告知与逾期处理。依条例扣留车辆时须当场出具凭证并告知接受处理的期限。逾期且公告满三个月仍未接受处理时，依法处理扣留车辆。 -/
def detentionNoticeComplete (receiptOnSite deadlineCommunicated : Bool) : Bool :=
  receiptOnSite && deadlineCommunicated

def detainedVehicleDispositionReady
    (deadlineMissed : Bool) (announcementMonths : Nat) (stillUnhandled : Bool) : Bool :=
  deadlineMissed && decide (3 ≤ announcementMonths) && stillUnhandled

theorem twoMonthsDoNotSuffice (stillUnhandled : Bool) :
    detainedVehicleDispositionReady true 2 stillUnhandled = false := by
  cases stillUnhandled <;> decide

example : detainedVehicleDispositionReady true 3 true = true := by decide
example : detainedVehicleDispositionReady true 3 false = false := by decide
```

</details>

> 第二十八条　本条例自2021年1月1日起施行。
> - 2 -
> — 9 —

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](抚州市电动自行车通行管理条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。施行日是二〇二一年一月一日，以年月日顺序编码校验该起点及其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fromCommencement (calendarDate : Nat) : Bool :=
  decide (20210101 ≤ calendarDate)

theorem commencementBoundary :
    fromCommencement 20210101 = true ∧ fromCommencement 20201231 = false := by decide

example : fromCommencement 20210101 = true := by decide
example : fromCommencement 20201231 = false := by decide
```

</details>

### [抚州市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d)

索引公布日 2017-03-31，施行日 2017-03-31。

> 第六条　除本条例第五条规定的外，下列事项由市人民代表大会常务委员会制定地方性法规：
> （一）本市城乡建设与管理、环境保护、历史文化保护等方面需要作出具体规定的事项；
> （二）法律规定由设区的市人民代表大会常务委员会制定法规的事项；
> （三）市人民代表大会依法授权常务委员会制定法规的事项。
> 在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。

[第 6 条 · 第二款部分补充和修改 · 查看 Lean 形式化](抚州市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款部分补充和修改。市人民代表大会闭会期间，常委会可对该大会制定的地方性法规作部分补充和修改，但不得抵触基本原则 -/
def partialAmendmentAllowed (inRecess enactedByAssembly isPartial conflictsWithBasicPrinciples : Bool) : Bool :=
  inRecess && enactedByAssembly && isPartial && !conflictsWithBasicPrinciples

theorem conflictPrecludesPartialAmendment (inRecess enactedByAssembly isPartial : Bool) :
    partialAmendmentAllowed inRecess enactedByAssembly isPartial true = false := by
  simp [partialAmendmentAllowed]

example : partialAmendmentAllowed true true true false = true := by decide
example : partialAmendmentAllowed false true true false = false := by decide
```

</details>

> 第四十二条　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，由主任会议向常务委员会报告，对该法规案的审议即行终止。

[第 42 条 · 重大分歧搁置或暂不付表决后的终止 · 查看 Lean 形式化](抚州市立法条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大分歧搁置或暂不付表决后的终止。已列入常委会会议审议的法规案，重大分歧导致搁置满两年，或者暂不付表决满两年且未再次列入审议的，由主任会议报告并终止审议 -/
def terminationRequired (listed majorDisagreement deferredVote relisted : Bool)
    (shelvedYears deferredYears : Nat) : Prop :=
  listed = true ∧
    ((majorDisagreement = true ∧ 2 ≤ shelvedYears) ∨
     (deferredVote = true ∧ 2 ≤ deferredYears ∧ relisted = false))

theorem relistingLeavesDisagreementGround (majorDisagreement deferredVote : Bool)
    (shelvedYears deferredYears : Nat) :
    terminationRequired true majorDisagreement deferredVote true shelvedYears deferredYears ↔
      majorDisagreement = true ∧ 2 ≤ shelvedYears := by
  simp [terminationRequired]

example : terminationRequired true false true false 0 2 := by
  unfold terminationRequired
  decide
example : ¬ terminationRequired true false true true 0 2 := by
  unfold terminationRequired
  decide
```

</details>

> 第五十六条　交付市人民代表大会全体会议表决未获得通过，或者虽然获得市人民代表大会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入市人民代表大会会议议程。
> 交付市人民代表大会常务委员会会议表决未获得通过，或者虽然获得市人民代表大会常务委员会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会常务委员会提出，由主任会议决定是否列入市人民代表大会常务委员会会议议程。

[第 56 条 · 两款全文 · 查看 Lean 形式化](抚州市立法条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款全文。原机关未通过或省人大常委会不予批准时，提案人认为必须制定且遵照规定程序的，可以向原机关重提。市人大会议议程由主席团决定，市人大常委会会议议程由主任会议决定。 -/
inductive LegislativeBody where
  | congress | standingCommittee

inductive ReviewOutcome where
  | failedLocalVote | deniedProvincialApproval | approved

inductive AgendaAuthority where
  | presidium | councilOfChairpersons

def resubmission (body : LegislativeBody) (outcome : ReviewOutcome)
    (proposerConsidersNecessary followsPrescribedProcedure : Bool) :
    Option (LegislativeBody × AgendaAuthority) :=
  match outcome with
  | .approved => none
  | .failedLocalVote | .deniedProvincialApproval =>
    if proposerConsidersNecessary && followsPrescribedProcedure then
      match body with
      | .congress => some (.congress, .presidium)
      | .standingCommittee => some (.standingCommittee, .councilOfChairpersons)
    else none

theorem standing_committee_resubmission :
    resubmission .standingCommittee .deniedProvincialApproval true true =
      some (.standingCommittee, .councilOfChairpersons) := rfl

example : resubmission .congress .failedLocalVote true true =
    some (.congress, .presidium) := rfl
example : resubmission .congress .deniedProvincialApproval true false = none := rfl
example : resubmission .standingCommittee .approved true true = none := rfl
```

</details>

### [抚州市门前三包管理规定](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264)

索引公布日 2021-08-18，施行日 2021-10-01。

> 第三条　本规定所称门前三包，是指责任人依照本规定维护责任区内的市容秩序、环境卫生和绿化。

[第 3 条 · 责任区内的门前三包 · 查看 Lean 形式化](抚州市门前三包管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任区内的门前三包。市容秩序、环境卫生和绿化均由责任人维护。 -/
def fulfillsThreeDuties (order sanitation greenery : Bool) : Bool :=
  order && sanitation && greenery

theorem missingGreeneryFails (order sanitation : Bool) :
    fulfillsThreeDuties order sanitation false = false := by
  cases order <;> cases sanitation <;> decide

example : fulfillsThreeDuties true true true = true := by decide
example : fulfillsThreeDuties true true false = false := by decide
```

</details>

### [抚州市住宅电梯安全管理若干规定](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f)

索引公布日 2025-10-10。

> 第二十二条　本规定自2026年1月1日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [抚州市住宅区物业管理条例](原文/抚州市住宅区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L12) · [4](抚州市住宅区物业管理条例.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 工作日数余量](条文补录001.lean#L14) · [第 7 条 · 周期办理](条文补录1201.lean#L13) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 15 条 · 日数余量](条文补录001.lean#L29) · [第 16 条 · 义务](行为规范001.lean#L24) · [第 17 条 · 公示公开要求](条文补录2401.lean#L11) · [18](抚州市住宅区物业管理条例.lean#L27) · [第 19 条 · 分项义务](条文补录301.lean#L14) · [第 20 条 · 任一情形](条文补录001.lean#L43) · [第 21 条 · 列举情形之一](条文补录301.lean#L34) · [第 22 条 · 期限余量](数值规则.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L28) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L12) · [25](抚州市住宅区物业管理条例.lean#L53) · [第 26 条 · 日数余量](条文补录001.lean#L60) · [第 27 条 · 日数余量](条文补录001.lean#L76) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 30 条 · 禁止行为](条文补录001.lean#L89) · [第 31 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 32 条 · 义务与禁止](条文补录601.lean#L14) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 34 条 · 条件义务](条文补录401.lean#L28) · [第 35 条 · 条件义务](条文补录401.lean#L41) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 37 条 · 配合职责核对](条文补录2801.lean#L13) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 39 条 · 义务](行为规范001.lean#L32) · [第 40 条 · 可选办理方式](条文补录3101.lean#L12) · [第 41 条 · 明示应办分句的履行与缺失](条文补录31001.lean#L9) · [第 42 条 · 条件义务](条文补录401.lean#L54) · [第 43 条 · 禁止行为](条文补录001.lean#L113) · [第 44 条 · 阶段义务](条文补录501.lean#L28) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 46 条 · 罚款区间](条文补录001.lean#L137) · [第 47 条 · 罚款区间](条文补录001.lean#L150) · [第 48 条 · 罚款区间](条文补录001.lean#L164) · [第 49 条 · 罚款区间](条文补录001.lean#L177) · [第 50 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 51 条 · 何时开始施行](条文补录14201.lean#L14) |
| [抚州市养犬管理条例](原文/抚州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede) | 36 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14202.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 4 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L61) · [第 6 条 · 义务](行为规范001.lean#L65) · [第 7 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L27) · [10](抚州市养犬管理条例.lean#L11) · [第 11 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 13 条 · 及时办理](条文补录1201.lean#L39) · [14](抚州市养犬管理条例.lean#L53) · [第 15 条 · 工作日数余量](条文补录001.lean#L229) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 19 条 · 分项义务](条文补录301.lean#L104) · [第 20 条 · 分项义务](条文补录301.lean#L129) · [第 21 条 · 并列义务](条文补录401.lean#L106) · [第 22 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [24](抚州市养犬管理条例.lean#L28) · [第 25 条 · 期限余量](数值规则.lean#L25) · [26](抚州市养犬管理条例.lean#L75) · [第 27 条 · 鼓励事项](条文补录1501.lean#L26) · [第 28 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L11) · [第 29 条 · 罚款区间](条文补录001.lean#L245) · [第 30 条 · 罚款区间](条文补录001.lean#L258) · [第 31 条 · 罚款区间](条文补录001.lean#L271) · [第 32 条 · 罚款区间](条文补录001.lean#L286) · [第 33 条 · 罚款区间](条文补录001.lean#L300) · [第 34 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 35 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 36 条 · 何时开始施行](条文补录001.lean#L316) |
| [抚州市城市地下管线管理条例](原文/抚州市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L72) · [第 7 条 · 条件义务](条文补录401.lean#L119) · [第 8 条 · 条件禁止](条文补录401.lean#L132) · [第 9 条 · 阶段义务](条文补录501.lean#L41) · [第 10 条 · 工作日数余量](条文补录001.lean#L329) · [11](抚州市城市地下管线管理条例.lean#L11) · [第 12 条 · 配合职责核对](条文补录2801.lean#L26) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 14 条 · 条件义务](条文补录401.lean#L145) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 分项义务](条文补录301.lean#L150) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 19 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L76) · [第 21 条 · 日数余量](条文补录001.lean#L345) · [22](抚州市城市地下管线管理条例.lean#L35) · [第 23 条 · 日数余量](条文补录001.lean#L360) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 26 条 · 分句条件义务](条文补录601.lean#L79) · [第 27 条 · 义务](行为规范001.lean#L80) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 29 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 30 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 31 条 · 数量下限](条文补录101.lean#L13) · [第 32 条 · 鼓励事项](条文补录1501.lean#L40) · [第 33 条 · 义务](行为规范001.lean#L84) · [第 34 条 · 义务](行为规范001.lean#L88) · [第 35 条 · 条件义务](条文补录401.lean#L158) · [第 36 条 · 规定要求核对](条文补录1401.lean#L52) · [第 37 条 · 罚款区间](数值规则.lean#L38) · [第 38 条 · 罚款上限](条文补录101.lean#L25) · [第 39 条 · 罚款区间](条文补录001.lean#L374) · [第 40 条 · 罚款区间](条文补录001.lean#L387) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 43 条 · 何时开始施行](条文补录001.lean#L400) |
| [抚州市电动自行车通行管理条例](原文/抚州市电动自行车通行管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L301) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 鼓励事项](条文补录1501.lean#L82) · [第 6 条 · 并列两项任务](条文补录1101.lean#L91) · [第 7 条 · 擅自行为限制](条文补录1301.lean#L39) · [8](抚州市电动自行车通行管理条例.lean#L11) · [第 9 条 · 期限余量](数值规则.lean#L51) · [10](抚州市电动自行车通行管理条例.lean#L33) · [第 11 条 · 分句条件义务](条文补录601.lean#L92) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 14 条 · 分项义务](条文补录301.lean#L318) · [第 15 条 · 禁止行为](条文补录001.lean#L426) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 18 条 · 并列两项任务](条文补录1101.lean#L104) · [第 19 条 · 阶段义务](条文补录501.lean#L54) · [第 20 条 · 阶段义务](条文补录501.lean#L67) · [第 21 条 · 倍数罚款](条文补录101.lean#L36) · [第 22 条 · 罚款区间](条文补录001.lean#L445) · [23](抚州市电动自行车通行管理条例.lean#L58) · [24](抚州市电动自行车通行管理条例.lean#L79) · [第 25 条 · 罚款区间](条文补录001.lean#L463) · [26](抚州市电动自行车通行管理条例.lean#L95) · [第 27 条 · 任一情形](条文补录001.lean#L476) · [28](抚州市电动自行车通行管理条例.lean#L114) |
| [抚州市立法条例](原文/抚州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 机关边界与适用事项比对](条文补录14202.lean#L26) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 义务](行为规范001.lean#L114) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [6](抚州市立法条例.lean#L11) · [第 7 条 · 及时办理](条文补录1201.lean#L65) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 征求职责核对](条文补录2801.lean#L39) · [第 10 条 · 阶段义务](条文补录501.lean#L80) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 12 条 · 条件义务](条文补录401.lean#L184) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 14 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 16 条 · 报告报送要求](条文补录2401.lean#L24) · [第 17 条 · 条件义务](条文补录401.lean#L197) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L52) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 25 条 · 过半数](条文补录101.lean#L51) · [第 26 条 · 条件义务](条文补录401.lean#L210) · [第 27 条 · 工作日数余量](条文补录001.lean#L493) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 29 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 30 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 32 条 · 条件义务](条文补录401.lean#L223) · [第 33 条 · 阶段义务](条文补录501.lean#L93) · [第 34 条 · 条件义务](条文补录401.lean#L236) · [第 35 条 · 条件许可行为](条文补录901.lean#L25) · [第 36 条 · 数量下限](条文补录101.lean#L64) · [第 37 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 38 条 · 过半数](条文补录101.lean#L76) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 40 条 · 过半数](条文补录101.lean#L91) · [第 41 条 · 可选办理方式](条文补录3101.lean#L82) · [42](抚州市立法条例.lean#L30) · [第 43 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 44 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 46 条 · 过半数](条文补录101.lean#L104) · [第 47 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 48 条 · 日数余量](条文补录001.lean#L509) · [第 49 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 50 条 · 工作日数余量](条文补录001.lean#L522) · [第 51 条 · 阶段义务](条文补录501.lean#L106) · [第 52 条 · 期限余量](数值规则.lean#L67) · [第 53 条 · 登记备案要求](条文补录2401.lean#L37) · [第 54 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 55 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [56](抚州市立法条例.lean#L64) · [第 57 条 · 日数余量](条文补录001.lean#L538) · [第 58 条 · 主体许可行为](条文补录901.lean#L38) · [第 59 条 · 条件义务](条文补录401.lean#L249) · [第 60 条 · 义务](行为规范001.lean#L118) · [第 61 条 · 指定经费与列支范围之本级或同级预算列入核对](条文补录23401.lean#L11) · [第 62 条 · 何时开始施行](条文补录001.lean#L552) |
| [抚州市门前三包管理规定](原文/抚州市门前三包管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](抚州市门前三包管理规定.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 并列五项任务](条文补录1101.lean#L117) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 义务](行为规范001.lean#L125) · [第 8 条 · 办理管理主体](条文补录2201.lean#L12) · [第 9 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 10 条 · 条件义务](条文补录401.lean#L262) · [第 11 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L32) · [第 14 条 · 禁止](行为规范001.lean#L129) · [第 15 条 · 并列主体的可选行为](条文补录13101.lean#L11) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 18 条 · 罚款区间](数值规则.lean#L80) · [第 19 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 20 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 21 条 · 何时开始施行](条文补录001.lean#L565) |
| [抚州市住宅电梯安全管理若干规定](原文/抚州市住宅电梯安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 并列两项任务](条文补录1101.lean#L13) · [第 6 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 7 条 · 规定要求核对](条文补录1401.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L39) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 禁止](行为规范001.lean#L43) · [第 11 条 · 并列原则核对](条文补录1401.lean#L26) · [第 12 条 · 可选办理方式](条文补录3101.lean#L26) · [第 13 条 · 分项禁止](条文补录301.lean#L56) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 分项义务](条文补录301.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L47) · [第 17 条 · 并列义务](条文补录401.lean#L67) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 19 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 20 条 · 罚款区间](条文补录001.lean#L190) · [第 21 条 · 罚款区间](条文补录001.lean#L203) · [22](施行日期.lean#L1) |
| [抚州市促进科技创新若干规定](原文/抚州市促进科技创新若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接负责事项](条文补录801.lean#L26) · [第 3 条 · 条件义务](条文补录401.lean#L80) · [第 4 条 · 会同办理](条文补录1201.lean#L26) · [第 5 条 · 并列三项任务](条文补录1101.lean#L26) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 并列四项任务](条文补录1101.lean#L39) · [第 8 条 · 并列三项任务](条文补录1101.lean#L52) · [第 9 条 · 加强工作](条文补录1701.lean#L25) · [第 10 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 11 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 12 条 · 并列三项任务](条文补录1101.lean#L65) · [第 13 条 · 义务](行为规范001.lean#L54) · [第 14 条 · 依规办理核对](条文补录3801.lean#L12) · [第 15 条 · 并列两项任务](条文补录1101.lean#L78) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 17 条 · 何时开始施行](条文补录001.lean#L216) |
| [抚州市文明行为促进条例](原文/抚州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L173) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 分项义务](条文补录301.lean#L189) · [第 6 条 · 义务](行为规范001.lean#L95) · [第 7 条 · 义务](行为规范001.lean#L99) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 9 条 · 分项禁止](条文补录301.lean#L211) · [第 10 条 · 分项禁止](条文补录301.lean#L231) · [第 11 条 · 分项禁止](条文补录301.lean#L258) · [第 12 条 · 分项禁止](条文补录301.lean#L279) · [第 13 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 14 条 · 鼓励事项](条文补录1501.lean#L54) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 制定文件](条文补录1601.lean#L90) · [第 21 条 · 义务](行为规范001.lean#L103) · [第 22 条 · 义务](行为规范001.lean#L107) · [第 23 条 · 主体权利行使](条文补录901.lean#L12) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 26 条 · 周期办理](条文补录1201.lean#L52) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 28 条 · 法律法规转致](条文补录1001.lean#L39) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 30 条 · 何时开始施行](条文补录001.lean#L413) |
