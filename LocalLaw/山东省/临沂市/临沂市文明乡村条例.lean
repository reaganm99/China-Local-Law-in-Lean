import Std

/- 《临沂市文明乡村条例》
临沂市人民代表大会常务委员会 · 索引公布日 2022-07-28，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市文明乡村条例»

/- 原文
第三十五条　村民委员会应当积极组织村民参与"星级文明户""最美家庭""五好家庭""好婆婆""好媳妇""好青年"等文明创建和主题活动，推动形成见贤思齐、崇德向善的文明新风尚。
-/

/- 组织村民参与文明创建和主题活动。村民委员会应积极组织村民参与文明创建和主题活动 -/
def committeeParticipationDutyMet
    (isVillageCommittee organizesResidentParticipation : Bool) : Bool :=
  !isVillageCommittee || organizesResidentParticipation

theorem eventAloneDoesNotFulfillCommitteeDuty :
    committeeParticipationDutyMet true false = false := by decide

example : committeeParticipationDutyMet true true = true := by decide
example : committeeParticipationDutyMet false false = true := by decide

/- 原文
第四十条　各级人民政府应当建立和运用文化科技卫生"三下乡"等平台载体，组织开展赠送书籍、文艺汇演等活动，推动文化资源向农村倾斜。
-/

/- 各级人民政府的农村文化活动职责。人民政府应当建立和运用相关平台并组织开展文化活动 -/
def ruralCultureDutyMet
    (isGovernment establishedPlatform usesPlatform organizesActivities : Bool) : Bool :=
  !isGovernment || (establishedPlatform && usesPlatform && organizesActivities)

theorem establishedPlatformNeedsUseAndActivities (usesPlatform organizesActivities : Bool) :
    ruralCultureDutyMet true true usesPlatform organizesActivities = true ↔
      usesPlatform = true ∧ organizesActivities = true := by
  cases usesPlatform <;> cases organizesActivities <;> simp [ruralCultureDutyMet]

example : ruralCultureDutyMet true true true true = true := by decide
example : ruralCultureDutyMet true true false true = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市文明乡村条例»
