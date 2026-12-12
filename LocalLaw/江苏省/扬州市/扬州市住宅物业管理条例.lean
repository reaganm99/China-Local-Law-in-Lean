import Std

/- 《扬州市住宅物业管理条例》
扬州市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2025-10-13
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市住宅物业管理条例»

/- 原文
第六条　房屋所有权人为业主。
业主应当依照法律、法规和管理规约行使权利，履行义务。
业主对建筑物专有部分享有所有权，对专有部分以外的共有部分享有共有和共同管理的权利；业主行使权利不得危及建筑物的安全，不得损害其他业主的合法权益。
业主对建筑物专有部分以外的共有部分，享有权利，承担义务；不得以放弃权利为由不履行义务。
-/

/- 业主共有部分义务及行使权利的边界。行使权利不得危及建筑物安全或损害其他业主合法权益，放弃共有权利不能免除义务 -/
def compliesWithOwnerLimits (endangersBuilding harmsOtherOwners _waivesRights fulfillsCommonDuties : Bool) : Bool :=
  !endangersBuilding && !harmsOtherOwners && fulfillsCommonDuties

theorem waiver_preserves_common_duties (danger harm duties : Bool)
    (h : compliesWithOwnerLimits danger harm true duties = true) : duties = true := by
  cases duties <;> simp_all [compliesWithOwnerLimits]

example : compliesWithOwnerLimits false false true true = true := by decide
example : compliesWithOwnerLimits false false true false = false := by decide
example : compliesWithOwnerLimits true false false true = false := by decide

/- 原文
第六十四条　违反本条例第三十六条第一款规定，给他人造成损害的，依法承担民事责任；违反行政管理规定的，由县级以上地方人民政府住房与城乡建设、城市管理、公安、生态环境、消防救援等有关行政机关按照各自职责依法查处。
-/

/- 第三十六条第一款违法损害与行政查处。违反第三十六条第一款并造成损害触发民事责任；违反行政管理规定触发按职责依法查处 -/
def article64Consequences (violatesArticle36 causesHarm violatesAdministrativeRules : Bool) : Bool × Bool :=
  (violatesArticle36 && causesHarm, violatesAdministrativeRules)

theorem civil_and_administrative_consequences (violatesArticle36 causesHarm : Bool) :
    article64Consequences violatesArticle36 causesHarm true = (true, true) ↔
      violatesArticle36 = true ∧ causesHarm = true := by
  cases violatesArticle36 <;> cases causesHarm <;> decide

example : article64Consequences true true true = (true, true) := by decide
example : article64Consequences true false true = (false, true) := by decide
example : article64Consequences true true false = (true, false) := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市住宅物业管理条例»
