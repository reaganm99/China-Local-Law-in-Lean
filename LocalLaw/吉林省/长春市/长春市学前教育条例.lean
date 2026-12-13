import Std

/- 《长春市学前教育条例》
长春市人民代表大会常务委员会 · 索引公布日 2021-06-03，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
-/

namespace LocalLaw.«吉林省».«长春市».«长春市学前教育条例»

/- 原文
第十五条　设立幼儿园应当具备下列条件：
1.  符合幼儿园布局规划和学前教育发展需要；
2.  举办地点安全、无污染；
3.  有符合消防、卫生标准的园舍、设施、设备；
（四）有符合国家和省从业条件、要求的工作人员；
（五）有必备的资金和稳定的经费来源；
（六）法律、法规规定的其他条件。
-/

/- 设立幼儿园的资金及经费来源条件。设立幼儿园须具备必备资金及稳定经费来源，同时满足本条其他条件。 -/
def meetsKindergartenSetupRequirements
    (layoutAndNeed premises facilities staff funds stableFunding other : Bool) : Prop :=
  layoutAndNeed = true ∧ premises = true ∧ facilities = true ∧ staff = true ∧
  funds = true ∧ stableFunding = true ∧ other = true

theorem funds_without_stable_source_insufficient
    (layoutAndNeed premises facilities staff funds stableFunding other : Bool)
    (unstable : stableFunding = false) :
    ¬ meetsKindergartenSetupRequirements layoutAndNeed premises facilities staff funds stableFunding other := by
  intro eligible
  exact Bool.noConfusion (unstable.symm.trans eligible.2.2.2.2.2.1)

example : meetsKindergartenSetupRequirements true true true true true true true := by
  unfold meetsKindergartenSetupRequirements
  decide
example : ¬ meetsKindergartenSetupRequirements true true true true true false true := by
  unfold meetsKindergartenSetupRequirements
  decide

end LocalLaw.«吉林省».«长春市».«长春市学前教育条例»
