import Std

/- 《通辽市城市行道树管理条例》
通辽市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市城市行道树管理条例»

/- 原文
第七条　选择行道树树种，应当符合下列规定：
（一）适应本地区自然条件、气候特征，抗风性、抗病性、抗旱性、抗污染性强且遮荫效果良好；
（二）优先选用经济合理、耐寒耐盐碱耐修剪、生命周期长的乡土树种；
（三）适当选用经过长期驯化、观赏价值高且表现良好的外来树种；
（四）避免选用易致人体过敏的树种。
-/

/- 树种选择第一项性状要求。须适应本地自然条件、气候，并有抗风、抗病、抗旱、抗污染及良好遮荫性状 -/
def baseTreeTraits (localNature localClimate wind disease drought pollution shade : Bool) : Bool :=
  localNature && localClimate && wind && disease && drought && pollution && shade

theorem poorShadeFails (localNature localClimate wind disease drought pollution : Bool) :
    baseTreeTraits localNature localClimate wind disease drought pollution false = false := by
  simp [baseTreeTraits]

example : baseTreeTraits true true true true true true true = true := by decide
example : baseTreeTraits true true true true false true true = false := by decide

/- 原文
第十八条　违反本条例规定的行为，国务院《城市绿化条例》、《内蒙古自治区城镇绿化条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
违反本条例规定的行为，由市、旗县级人民政府负责城市绿化监督管理工作的部门实施处罚。
-/

/- 处罚规范选择及实施机关。有其他法律法规已设具体处罚的从其规定，同时记录市级或旗县级城市绿化监管部门的实施资格 -/
inductive AdministrativeLevel where
  | city | bannerCounty | other
  deriving DecidableEq

inductive PenaltyReferral where
  | followExistingProvision | noExternalReferral
  deriving DecidableEq

def penaltyHandling (level : AdministrativeLevel)
    (urbanGreeningSupervisor existingSpecificPenalty : Bool) : Option PenaltyReferral :=
  if urbanGreeningSupervisor && decide (level = .city ∨ level = .bannerCounty) then
    some (if existingSpecificPenalty then .followExistingProvision else .noExternalReferral)
  else none

theorem cityDepartmentFollowsExternalPenalty :
    penaltyHandling .city true true = some .followExistingProvision := by decide

example : penaltyHandling .bannerCounty true false = some .noExternalReferral := by decide
example : penaltyHandling .city false true = none := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市城市行道树管理条例»
