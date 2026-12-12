import Std

/- 《无锡市社会治理促进条例》
无锡市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市社会治理促进条例»

/- 原文
第四十七条　村（居）民委员会应当依法召集村（居）民会议制定或者修改自治章程、村规民约、居民公约，落实村（居）务公开等民主管理制度，涉及村（居）民利益的社会治理重大事项应当由村（居）民会议或者村（居）民代表会议讨论决定。
加强村（居）民议事会、理事会、恳谈会等议事平台建设，完善议事规则，组织村（居）民开展民主协商。
-/

/- 第一款重大事项议决。涉及村（居）民利益的社会治理重大事项应由村（居）民会议或村（居）民代表会议讨论决定。 -/
inductive DeliberationForum where
  | residentsMeeting | representativesMeeting | other
  deriving DecidableEq

def majorMatterForumComplies (majorMatter affectsResidents : Bool)
    (forum : DeliberationForum) : Prop :=
  (majorMatter = true ∧ affectsResidents = true) →
    forum = .residentsMeeting ∨ forum = .representativesMeeting

theorem majorMatterForum (forum : DeliberationForum) :
    majorMatterForumComplies true true forum ↔
      forum = .residentsMeeting ∨ forum = .representativesMeeting := by
  simp [majorMatterForumComplies]

example : majorMatterForumComplies true true .representativesMeeting := by
  unfold majorMatterForumComplies
  decide

example : ¬ majorMatterForumComplies true true .other := by
  unfold majorMatterForumComplies
  decide

/- 原文
第六十条　人民法院、人民检察院应当运用司法建议、检察建议等形式，对平安建设、案件办理中发现的普遍性、倾向性、趋势性的社会治理重点难点热点问题提出建议，督促有关单位整改或者为社会治理科学决策提供参考，有关单位应当向司法机关反馈建议处理情况。
-/

/- 处理司法建议或检察建议的反馈。有关单位处理司法机关建议后应反馈建议处理情况。 -/
def suggestionFeedbackComplies (relevantUnit receivedSuggestion feedbackSent : Bool) : Prop :=
  (relevantUnit = true ∧ receivedSuggestion = true) → feedbackSent = true

theorem missingFeedback (relevantUnit receivedSuggestion : Bool) :
    ¬ suggestionFeedbackComplies relevantUnit receivedSuggestion false ↔
      relevantUnit = true ∧ receivedSuggestion = true := by
  simp [suggestionFeedbackComplies]

example : suggestionFeedbackComplies true true true := by
  unfold suggestionFeedbackComplies
  decide

example : ¬ suggestionFeedbackComplies true true false := by
  unfold suggestionFeedbackComplies
  decide

end LocalLaw.«江苏省».«无锡市».«无锡市社会治理促进条例»
