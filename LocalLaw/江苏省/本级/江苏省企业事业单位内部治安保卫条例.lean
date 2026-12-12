import Std

/- 《江苏省企业事业单位内部治安保卫条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
-/

namespace LocalLaw.«江苏省».«本级».«江苏省企业事业单位内部治安保卫条例»

/- 原文
第六条　对落实治安防范措施，执行治安保卫工作制度，在单位内部治安保卫工作中取得显著成绩的单位和个人，地方人民政府、公安机关和有关部门应当给予奖励。
-/

/- 全文，仅建模奖励条件。单位和个人满足条文列举的条件时，地方人民政府、公安机关和有关部门应当给予奖励。 -/
def article6RewardDue (firstCondition secondCondition significantAchievement : Bool) : Bool :=
  firstCondition && secondCondition && significantAchievement

theorem article6AchievementRequired (firstCondition secondCondition : Bool) :
    article6RewardDue firstCondition secondCondition false = false := by
  cases firstCondition <;> cases secondCondition <;> rfl

example : article6RewardDue true true true = true := rfl
example : article6RewardDue false true true = false := rfl

/- 原文
第十九条　单位可以根据内部治安保卫工作需要，招用保安员从事本单位门卫、巡逻、守护等安全防范工作，也可以将保安服务外包给保安服务公司，或者将保安服务作为物业服务的一部分外包给物业服务企业。
保安员应当依法取得保安员证，持证上岗。
-/

/- 第二款，仅建模人员持证要求。保安员依法取得保安员证并持证上岗。 -/
def article19CredentialCompliance (lawfullyObtained carriesOnDuty : Bool) : Bool :=
  lawfullyObtained && carriesOnDuty

theorem article19AcquisitionAloneInsufficient :
    article19CredentialCompliance true false = false := rfl

example : article19CredentialCompliance true true = true := rfl
example : article19CredentialCompliance false true = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省企业事业单位内部治安保卫条例»
