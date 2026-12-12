import Std

/- 《舟山市科技创新促进条例》
舟山市人民代表大会常务委员会 · 索引公布日 2019-12-13，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市科技创新促进条例»

/- 原文
第二十七条　企业、高等院校、科研机构可以采取知识产权入股、科技成果折股、收益分成或者股权奖励等方式，对完成职务科技成果的科技人员进行奖励。
-/

/- 职务科技成果奖励的三类机构与四种列举方式。企业、高等院校、科研机构可通过四种列举方式对完成职务科技成果的科技人员进行奖励。 -/
inductive RewardingBody where
  | enterprise | higherEducationInstitution | researchInstitution | other
  deriving DecidableEq

inductive ListedRewardMethod where
  | intellectualPropertyContribution | technologyResultShares | revenueSharing | equityAward

def listedRewardAllowed (body : RewardingBody) (_method : ListedRewardMethod)
    (technicalPersonnel completedServiceResult : Bool) : Bool :=
  decide (body ≠ .other) && technicalPersonnel && completedServiceResult

theorem listedRewardRequiresCompletedServiceResult (body : RewardingBody)
    (method : ListedRewardMethod) (technicalPersonnel : Bool) :
    listedRewardAllowed body method technicalPersonnel false = false := by
  simp [listedRewardAllowed]

example : listedRewardAllowed .researchInstitution .revenueSharing true true = true := by decide
example : listedRewardAllowed .other .equityAward true true = false := by decide

/- 原文
第四十四条　在科技成果检测、鉴定、评估中弄虚作假或者泄露商业秘密的，依法追究法律责任。
对受行政机关委托的组织或个人有前款规定行为的，行政机关在五年内不得委托其从事科技成果、科技项目评估、鉴定或者论证等工作。
-/

/- 受委托组织或个人的五年禁委托期。在科技成果检测、鉴定、评估中弄虚作假或泄露商业秘密的受行政机关委托组织或个人，五年内不得再受行政机关委托从事条文列举等工作。模型以已过整年数表示禁委托期间。 -/
def commissionBarApplies (previouslyCommissioned coveredWork falsified disclosed : Bool)
    (completedYears : Nat) : Bool :=
  previouslyCommissioned && coveredWork && (falsified || disclosed) && decide (completedYears < 5)

theorem eitherMisconductTriggersCommissionBarWithinFiveYears (falsified disclosed : Bool)
    (completedYears : Nat) (withinPeriod : completedYears < 5)
    (misconduct : falsified = true ∨ disclosed = true) :
    commissionBarApplies true true falsified disclosed completedYears = true := by
  rcases misconduct with h | h <;> simp [commissionBarApplies, h, withinPeriod]

example : commissionBarApplies true true false true 4 = true := by decide
example : commissionBarApplies true true true false 5 = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市科技创新促进条例»
