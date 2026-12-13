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
