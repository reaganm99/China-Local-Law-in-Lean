import Std

/- 《通化市国有土地上房屋征收与补偿条例》
通化市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-10-09
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
-/

namespace LocalLaw.«吉林省».«通化市».«通化市国有土地上房屋征收与补偿条例»

/- 原文
第三十一条　对被征收房屋价值的补偿，不得低于房屋征收决定公告之日被征收房屋类似房地产的市场价格。
-/

/- 被征收房屋价值补偿下限。价值补偿至少达到征收决定公告日类似房地产的市场价格。 -/
def meetsValueCompensationFloor (announcementMarketPrice compensation : Nat) : Prop :=
  announcementMarketPrice ≤ compensation

theorem higherCompensationMeetsFloor (marketPrice extra : Nat) :
    meetsValueCompensationFloor marketPrice (marketPrice + extra) :=
  Nat.le_add_right marketPrice extra

example : meetsValueCompensationFloor 100 100 := by
  unfold meetsValueCompensationFloor
  decide
example : ¬ meetsValueCompensationFloor 100 99 := by
  unfold meetsValueCompensationFloor
  decide

/- 原文
第三十九条　因征收房屋停产停业，且同时符合以下条件的，应当给予停产停业损失补偿：
（一）不动产权证书记载或者经认定，房屋用途为生产、经营用房等非住宅房屋；
（二）具有合法、有效的营业执照，且营业场所为被征收房屋；
（三）房屋征收决定公告之日仍正常生产经营的；
（四）法律法规等另有规定的除外。
-/

/- 因征收停产停业损失的一般补偿规则。征收致停产停业，房屋经证书记载或认定为生产经营等非住宅，执照合法有效且营业场所在被征收房屋，公告日仍正常生产经营，并无法律法规等另有规定时，应给予补偿。 -/
def requiresOrdinaryBusinessLossCompensation
    (causedByExpropriation nonResidential validLicense matchingPremises
      operatingOnAnnouncement specialRule : Bool) : Bool :=
  causedByExpropriation && nonResidential && validLicense && matchingPremises &&
    operatingOnAnnouncement && !specialRule

theorem specialRuleOverridesGeneralCompensation
    (caused nonResidential licensed sameSite operating : Bool) :
    requiresOrdinaryBusinessLossCompensation caused nonResidential licensed sameSite operating true =
      false := by
  simp [requiresOrdinaryBusinessLossCompensation]

example : requiresOrdinaryBusinessLossCompensation true true true true true false = true := rfl
example : requiresOrdinaryBusinessLossCompensation true true true true false false = false := rfl
example : requiresOrdinaryBusinessLossCompensation true true true true true true = false := rfl

/- 原文
第四十三条　被征收房屋已经登记的，其性质、用途和建筑面积一般以不动产权证书和不动产登记簿的记载为准，不动产权证书与不动产登记簿不一致的，除有证据证明不动产登记簿确有错误外，以不动产登记簿为准；未经登记的，应当按照市、区人民政府组织有关部门调查、认定、处理的结果进行评估。
-/

/- 已登记且证书与登记簿不一致的房屋。证书与登记簿不一致时，除有证据证明登记簿确有错误外，以登记簿为准。 -/
def registerPrevailsOnConflict (registered conflicting proofOfRegisterError : Bool) : Bool :=
  registered && conflicting && !proofOfRegisterError

theorem conflictingRecordsFollowRegisterAbsentProof (proofOfError : Bool) :
    registerPrevailsOnConflict true true proofOfError = !proofOfError := rfl

example : registerPrevailsOnConflict true true false = true := rfl
example : registerPrevailsOnConflict true true true = false := rfl

end LocalLaw.«吉林省».«通化市».«通化市国有土地上房屋征收与补偿条例»
