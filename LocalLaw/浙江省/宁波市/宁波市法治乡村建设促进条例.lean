import Std

/- 《宁波市法治乡村建设促进条例》
宁波市人民代表大会常务委员会 · 索引公布日 2021-04-08，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市法治乡村建设促进条例»

/- 原文
第十条　市和区县（市）人民政府以及乡（镇）人民政府应当规范村级组织协助政府工作事项，需要村民委员会协助的事项应当实行清单化管理，不得随意增加。
已经纳入清单需要村民委员会协助的工作事项，各级人民政府提供必要条件和经费保障。
-/

/- 村民委员会协助政府工作。区分需要协助时的清单管理与纳入清单后必要条件和经费的保障 -/
def listManagementRequired (needsCommitteeAssistance : Bool) : Bool :=
  needsCommitteeAssistance

def assistanceSupportRequired (needsCommitteeAssistance alreadyListed : Bool) : Bool :=
  needsCommitteeAssistance && alreadyListed

theorem unlistedAssistanceNeedsListManagement (needsCommitteeAssistance alreadyListed : Bool)
    (hNeeds : needsCommitteeAssistance = true) (hUnlisted : alreadyListed = false) :
    listManagementRequired needsCommitteeAssistance = true ∧
    assistanceSupportRequired needsCommitteeAssistance alreadyListed = false := by
  simp [listManagementRequired, assistanceSupportRequired, hNeeds, hUnlisted]

example : assistanceSupportRequired true true = true := by decide
example : assistanceSupportRequired true false = false := by decide

/- 原文
第十二条　乡（镇）人民政府作出和调整重大行政决策，遵循公众参与、专家论证、风险评估、合法性审查、集体讨论决定等决策程序，并根据本地实际制定重大行政决策事项目录。
乡（镇）人民政府应当通过政府网站、政务新媒体等方式及时公布重大行政决策事项目录、决策依据、决策结果等信息，为公众查询、提出意见或者建议提供便利，依法不予公开的除外。
-/

/- 重大行政决策信息公开。将乡镇政府重大行政决策信息的及时公开义务与依法不予公开的例外合并建模 -/
def timelyPublicationRequired (townshipMajorDecisionInfo lawfullyWithheld : Bool) : Bool :=
  townshipMajorDecisionInfo && !lawfullyWithheld

theorem lawfulNondisclosureOverridesPublication (townshipMajorDecisionInfo : Bool) :
    timelyPublicationRequired townshipMajorDecisionInfo true = false := by
  cases townshipMajorDecisionInfo <;> rfl

example : timelyPublicationRequired true false = true := by decide
example : timelyPublicationRequired true true = false := by decide
example : timelyPublicationRequired false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市法治乡村建设促进条例»
