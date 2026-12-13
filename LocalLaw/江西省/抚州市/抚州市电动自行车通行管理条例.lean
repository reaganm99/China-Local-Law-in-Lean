import Std

/- 《抚州市电动自行车通行管理条例》
抚州市人民代表大会常务委员会 · 索引公布日 2020-10-28，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
-/

namespace LocalLaw.«江西省».«抚州市».«抚州市电动自行车通行管理条例»

/- 原文
第八条　禁止拼装、非法改装、非法加装电动自行车。禁止对出厂后的电动自行车实施下列行为：
（一）加装、改装电动机和蓄电池等动力装置；
（二）拆除或者改动限速装置；
（三）加装车篷、车厢、挂架或者加装、改装座位（儿童安全座椅除外）等装置，改变电动自行车外形结构影响通行安全；
（四）安装高分贝喇叭、音响等设备；
（五）加装、改装车灯影响通行安全；
（六）其他影响电动自行车通行安全的改装、加装行为。
禁止销售拼装、非法改装、非法加装的电动自行车。禁止驾驶拼装、非法改装、非法加装的电动自行车上道路行驶。
-/

/- 第三款的销售禁令。拼装、非法改装或非法加装的电动自行车禁止销售。 -/
def saleProhibited (assembled illegallyModified illegallyAdded : Bool) : Bool :=
  assembled || illegallyModified || illegallyAdded

theorem illegalAdditionBarsSale (assembled illegallyModified : Bool) :
    saleProhibited assembled illegallyModified true = true := by
  cases assembled <;> cases illegallyModified <;> decide

example : saleProhibited false true false = true := by decide
example : saleProhibited false false false = false := by decide

/- 原文
第十条　电动自行车所有人应当向居住地公安机关交通管理部门申请办理电动自行车登记，现场交验车辆并提交下列材料：
(一)车辆所有人身份证明；
(二)购车发票等车辆来历证明；
(三)车辆出厂合格证明。
电动自行车所有人委托代理人申请车辆登记的，还应当提供委托书和委托代理人身份证明。
不符合电动自行车强制性国家标准或者未获得电动自行车强制性产品认证的，不予登记。
-/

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

/- 原文
第二十三条　违反本条例规定驾驶电动自行车的，由公安机关交通管理部门按照下列规定处理：
（一）违反本条例第十四条第一款第三项规定，通过有交通信号灯控制的交叉路口，遇有停止信号时，未按要求停在指定区域的，处二十元罚款；
（二）违反本条例第十四条第一款第四项规定，驾驶制动器或者喇叭失效或者车灯损坏的电动自行车上道路行驶，夜间驾驶未开启灯光或者无反光装置的电动自行车上道路行驶的，处二十元罚款；
（三）违反本条例第十四条第一款第五项规定，未避让行人的，处二十元罚款；
（四）违反本条例第十四条第一款第六项规定，变更车道、靠边停车时，未减速慢行，未提前开启转向灯或者鸣喇叭的，处二十元罚款；
（五）违反本条例第十四条第一款第七项规定，超车时妨碍被超越的车辆行驶的，处二十元罚款；
（六）违反本条例第十四条第二款规定，驾乘人员未佩戴安全头盔的，处警告或者二十元罚款；
（七）违反本条例第十五条第四项规定，拨打接听手持电话、观看视频等妨碍安全驾驶的，处二十元罚款。
-/

/- 第三项的未避让行人罚款。违反第十四条第一款第五项未避让行人的，由公安机关交通管理部门处二十元罚款。 -/
def pedestrianYieldFine (riding failingToYield : Bool) : Option Nat :=
  if riding && failingToYield then some 20 else none

theorem failureToYieldFine :
    pedestrianYieldFine true true = some 20 := by decide

example : pedestrianYieldFine true true = some 20 := by decide
example : pedestrianYieldFine true false = none := by decide

/- 原文
第二十四条　违反本条例第十六条第一款规定，在道路上违法停放电动自行车的，由公安机关交通管理部门责令改正，处十元罚款；违法停放在住宅区内，妨碍行人和其他车辆正常通行的，由城市管理部门依照《抚州市住宅区物业管理条例》规定处理。
违反本条例第十六条第二款规定，占用消防车通道、疏散通道、安全出口、楼梯间停放电动自行车或者给电动自行车充电的，由消防救援机构、城市管理部门、公安派出所按照各自职责依照《中华人民共和国消防法》《江西省消防条例》等有关法律、法规规定处理。
消防安全重点单位未按照本条例第十六条第三款规定履行电动自行车消防安全管理责任的，由消防救援机构、城市管理部门、公安派出所按照各自职责依照《中华人民共和国消防法》《江西省消防条例》等有关法律、法规规定处理。
-/

/- 第一款的道路违法停放。在道路上违法停放电动自行车时，公安机关交通管理部门责令改正并处十元罚款。 -/
def roadParkingMeasures (onRoad illegallyParked : Bool) : Bool × Option Nat :=
  if onRoad && illegallyParked then (true, some 10) else (false, none)

theorem roadParkingRequiresCorrectionAndFine :
    roadParkingMeasures true true = (true, some 10) := by decide

example : roadParkingMeasures false true = (false, none) := by decide
example : roadParkingMeasures true true = (true, some 10) := by decide

/- 原文
第二十六条　公安机关交通管理部门依照本条例扣留车辆的，应当当场出具凭证，告知当事人在规定期限内接受处理。当事人逾期未接受处理且经公告三个月仍未接受处理的，由公安机关交通管理部门对扣留车辆依法处理。
-/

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

/- 原文
第二十八条　本条例自2021年1月1日起施行。
- 2 -
— 9 —
-/

/- 施行日。施行日是二〇二一年一月一日，以年月日顺序编码校验该起点及其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fromCommencement (calendarDate : Nat) : Bool :=
  decide (20210101 ≤ calendarDate)

theorem commencementBoundary :
    fromCommencement 20210101 = true ∧ fromCommencement 20201231 = false := by decide

example : fromCommencement 20210101 = true := by decide
example : fromCommencement 20201231 = false := by decide

end LocalLaw.«江西省».«抚州市».«抚州市电动自行车通行管理条例»
