import Std

/- 《阳泉市住宅专项维修资金管理办法》
阳泉市人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市住宅专项维修资金管理办法»

/- 原文
第十七条　下列资金应当分摊计入住宅专项维修资金相关业主分户账使用:
（一）住宅专项维修资金的存储利息；
（二）住宅专项维修资金购买国债的增值收益；
（三）利用住宅共用部位、共用设施设备进行经营的，扣除合理成本后的业主所得收益，但业主另有约定的除外；
（四）住宅共用设施设备报废后回收的残值。
-/

/- 业主分户账入账资金。存储利息、国债增值收益和报废残值应分摊入账。共用部分经营净收益仅在业主无另行约定时分摊入账。 -/
inductive FundProceeds where
  | depositInterest | treasuryGain | sharedOperatingNet | salvage
  deriving DecidableEq

def shareInOwnerAccount (proceeds : FundProceeds) (separateAgreement : Bool) : Bool :=
  match proceeds with
  | .sharedOperatingNet => !separateAgreement
  | _ => true

theorem agreementExcludesOperatingProceeds :
    shareInOwnerAccount .sharedOperatingNet true = false := rfl

example : shareInOwnerAccount .sharedOperatingNet false = true := rfl
example : shareInOwnerAccount .sharedOperatingNet true = false := rfl
example : shareInOwnerAccount .salvage true = true := rfl

/- 原文
第十八条　房屋所有权转让时，该房屋住宅专项维修资金分户账中结余资金随房屋所有权一并转让。
房屋灭失的，应当按照国家有关规定返还住宅专项维修资金。
使用管理
-/

/- 分户账结余转让及房屋灭失。房屋所有权转让时结余随同转让。房屋灭失时按国家有关规定返还。 -/
inductive DwellingEvent where
  | ownershipTransfer | loss | other

inductive BalanceTreatment where
  | followsOwnership | returnUnderNationalRules | unspecified
  deriving DecidableEq

def balanceTreatment (event : DwellingEvent) : BalanceTreatment :=
  match event with
  | .ownershipTransfer => .followsOwnership
  | .loss => .returnUnderNationalRules
  | .other => .unspecified

theorem lossRequiresReturn :
    balanceTreatment .loss = .returnUnderNationalRules := rfl

example : balanceTreatment .ownershipTransfer = .followsOwnership := rfl
example : balanceTreatment .ownershipTransfer ≠ .returnUnderNationalRules := by decide
example : balanceTreatment .other = .unspecified := rfl

end LocalLaw.«山西省».«阳泉市».«阳泉市住宅专项维修资金管理办法»


/- 《阳泉市住宅专项维修资金管理办法》
阳泉市人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市住宅专项维修资金管理办法».Extra3

/- 原文
第三条　住宅专项维修资金管理实行专户存储、专款专用、所有权人决策、政府监督的原则。
-/

/- 管理原则。专户存储、专款专用、所有权人决策及政府监督四项并列。 -/
def managementPrinciples (separateAccount earmarked ownerDecision oversight : Bool) : Bool :=
  separateAccount && earmarked && ownerDecision && oversight
theorem managementRequiresOwnerDecision (a b d : Bool) :
    managementPrinciples a b false d = false := by
  cases a <;> cases b <;> cases d <;> rfl
example : managementPrinciples true true true true = true := rfl
example : managementPrinciples true true true false = false := rfl

/- 原文
第二十条　住宅共用部位的维修和更新、改造的情形包括:
（一）屋面防水层破损，顶层房间渗漏的；
楼房外墙出现雨水渗漏，引起外墙内表面浸湿的；
楼房外墙外装饰层出现裂缝、脱落或者空鼓率超过国家相应标准、规范的规定值的；
建筑保温层出现破损或者脱落，建筑保温不良引起外墙内表面出现潮湿、结露、结霜或者霉变的；
外墙及楼梯间、公共走廊涂饰层出现开裂、锈渍、起泡、翘皮、脱落、污染的；
公共区域窗台、门廊挑檐、楼梯踏步及扶手、维护墙、院门等出现破损的；
公共区域门窗或者窗纱破损的；
其他需要维修和更新、改造的情形。
-/

/- 住宅共用部位。列举损坏类型，另以其他确需维修、更新或改造承接。 -/
inductive Article20Case where
  | damagedRoofWaterproofingAndTopFloorLeak
  | rainLeakDampensInteriorWall
  | exteriorFinishCrackedDetachedOrHollowAboveStandard
  | damagedInsulationOrResultingWallDampness
  | coating
  | publicFixtures
  | publicDoorsWindows
  | other
def commonPartRepair (c : Article20Case) (otherQualifies : Bool) : Bool :=
  let listed := match c with
    | .damagedRoofWaterproofingAndTopFloorLeak => true
    | .rainLeakDampensInteriorWall => true
    | .exteriorFinishCrackedDetachedOrHollowAboveStandard => true
    | .damagedInsulationOrResultingWallDampness => true
    | .coating => true
    | .publicFixtures => true
    | .publicDoorsWindows => true
    | .other => otherQualifies
  listed
theorem commonPartRepairListed : commonPartRepair .damagedRoofWaterproofingAndTopFloorLeak false = true := rfl
example : commonPartRepair .publicDoorsWindows false = true := rfl
example : commonPartRepair .other false = false := rfl

/- 原文
第二十三条　住宅共用部位、共用设施设备的维修和更新、改造费用，应当按照下列规定分摊：
用于两户或者两户以上住宅、非住宅的共用部位、共用设施设备的维修和更新、改造费用，由相关业主按照各自拥有物业建筑面积的比例分摊；
可办理不动产登记的车库、地下室，其共用部位、共用设施设备的维修和更新、改造费用，由所有权人按照所拥有车库、地下室建筑面积的比例分摊；
（三）尚未售出的商品住宅、非住宅，由开发建设单位按照尚未售出商品住宅、非住宅的建筑面积，分摊维修和更新、改造费用。
-/

/- 维修费用分摊。相关业主、可登记车库地下室的所有权人及未售物业开发建设单位分别按对应建筑面积分摊。 -/
inductive ShareBasis where
  | ownerProperty | registrableGarageOrBasement | developerUnsold
-- Divide this numerator by the total eligible floor area.
def chargeShareNumerator (basis : ShareBasis) (cost property garageOrBasement unsold : Nat) : Nat :=
  let area := match basis with
    | .ownerProperty => property
    | .registrableGarageOrBasement => garageOrBasement
    | .developerUnsold => unsold
  cost * area
theorem zeroAreaShare (cost ownerArea garageArea : Nat) :
    chargeShareNumerator .developerUnsold cost ownerArea garageArea 0 = 0 := by
  simp [chargeShareNumerator]
example : chargeShareNumerator .ownerProperty 120 15 45 0 = 30 * 60 := by decide
example : chargeShareNumerator .registrableGarageOrBasement 120 15 45 0 ≠ 30 * 60 := by decide

/- 原文
第二十八条　发生下列危及房屋安全和业主人身财产安全的紧急情况之一的，申请人可以直接申请使用住宅专项维修资金：
屋面、外墙渗漏的；
楼体外立面存在脱落危险的；
电梯故障的；
消防设施设备故障的；
产权属于业主的二次供水水泵运行中断的；
排水设施堵塞、爆裂的；
供配电系统中涉及的共用设施设备发生故障，造成停电或者漏电的；
（八）其他危及房屋使用和人身财产安全的紧急情况。
-/

/- 直接申请的紧急事由。列举申请使用维修资金的行政事由，其他情况须满足原文紧急危险条件。 -/
inductive Article28Case where
  | roofOrWallLeak
  | facadeFall
  | elevatorFault
  | ownerOwnedSecondaryWaterPumpOutage
  | drainageFault
  | sharedPowerFaultCausesOutageOrLeakage
  | other
def directRepairApplication (c : Article28Case) (otherQualifies : Bool) : Bool :=
  let listed := match c with
    | .roofOrWallLeak => true
    | .facadeFall => true
    | .elevatorFault => true
    | .ownerOwnedSecondaryWaterPumpOutage => true
    | .drainageFault => true
    | .sharedPowerFaultCausesOutageOrLeakage => true
    | .other => otherQualifies
  listed
theorem directRepairApplicationListed : directRepairApplication .roofOrWallLeak false = true := rfl
example : directRepairApplication .sharedPowerFaultCausesOutageOrLeakage false = true := rfl
example : directRepairApplication .other false = false := rfl

end LocalLaw.«山西省».«阳泉市».«阳泉市住宅专项维修资金管理办法».Extra3
