import Std

/- 《晋中市禁止燃放烟花爆竹规定》
晋中市人民代表大会常务委员会 · 索引公布日 2018-01-23，施行日 2018-01-23
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市禁止燃放烟花爆竹规定»

/- 原文
第八条　本市各级人民政府及其有关部门应当组织开展禁止燃放烟花爆竹的宣传活动。
新闻媒体应当做好禁止燃放烟花爆竹的公益宣传。
学校和未成年人的监护人应当对未成年人开展禁止燃放烟花爆竹的教育。
鼓励社会组织和个人参与禁止燃放烟花爆竹志愿服务活动。
-/

/- 第一、二款的公益宣传职责。区分本市政府及其有关部门的组织职责和新闻媒体的公益宣传职责 -/
inductive PublicityActor where
  | localGovernment | relevantDepartment | newsMedia | other

inductive PublicityDuty where
  | organizeCampaign | publicInterestPublicity

def publicityDutyApplies : PublicityActor → PublicityDuty → Bool
  | .localGovernment, .organizeCampaign => true
  | .relevantDepartment, .organizeCampaign => true
  | .newsMedia, .publicInterestPublicity => true
  | _, _ => false

theorem mediaPublicityRole :
    publicityDutyApplies .newsMedia .publicInterestPublicity = true ∧
      publicityDutyApplies .newsMedia .organizeCampaign = false := by decide

example : publicityDutyApplies .relevantDepartment .organizeCampaign = true := rfl
example : publicityDutyApplies .other .publicInterestPublicity = false := rfl

/- 原文
第十条　社区居民委员会、村民委员会、业主委员会，可以根据本规定就禁止燃放烟花爆竹事项制定公约，并组织监督实施。
-/

/- 公约制定权限。居民委员会、村民委员会和业主委员会可依据本规定就相关事项制定公约 -/
inductive CovenantActor where
  | residentsCommittee | villagersCommittee | ownersCommittee | other

def mayAdoptCovenant (actor : CovenantActor) (basedOnProvision relevantTopic : Bool) :
    Bool :=
  match actor with
  | .residentsCommittee | .villagersCommittee | .ownersCommittee =>
      basedOnProvision && relevantTopic
  | .other => false

theorem communityCovenantNeedsBasis (actor : CovenantActor) (relevantTopic : Bool) :
    mayAdoptCovenant actor false relevantTopic = false := by
  cases actor <;> rfl

example : mayAdoptCovenant .ownersCommittee true true = true := rfl
example : mayAdoptCovenant .villagersCommittee true false = false := rfl

end LocalLaw.«山西省».«晋中市».«晋中市禁止燃放烟花爆竹规定»
