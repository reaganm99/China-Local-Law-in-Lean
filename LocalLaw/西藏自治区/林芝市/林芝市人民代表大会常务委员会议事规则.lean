import Std

/- 《林芝市人民代表大会常务委员会议事规则》
林芝市人民代表大会常务委员会 · 索引公布日 2024-12-06，施行日 2024-12-06
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
-/

namespace LocalLaw.«西藏自治区».«林芝市».«林芝市人民代表大会常务委员会议事规则»

/- 原文
第二条　常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻新时代党的治藏方略，聚焦“四件大事”、聚力“四个创建”，依照法定职权和法定程序举行会议、开展工作。
-/

/- 常委会会议与工作。核对法定职权和法定程序两项条件 -/
def article2 (authority procedure : Bool) : Bool :=
  authority && procedure

theorem statutoryProcessNeedsAuthority (procedure : Bool) : article2 false procedure = false := by
  simp [article2]

example : article2 true true = true := by decide
example : article2 true false = false := by decide

/- 原文
第三条　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
-/

/- 全过程人民民主。核对密切联系、听取意见与建议、体现人民意志和保障人民权益 -/
def article3 (contact listening respectingWill protectingRights : Bool) : Bool :=
  contact && listening && respectingWill && protectingRights

theorem publicParticipationRequiresListening (contact will rights : Bool) : article3 contact false will rights = false := by
  simp [article3]

example : article3 true true true true = true := by decide
example : article3 true true true false = false := by decide

/- 原文
第十七条　常务委员会会议运用现代信息技术，推进会议文件资料电子化，为常务委员会组成人员和列席人员履职提供便利和服务。
-/

/- 会议文件电子化。以委员和列席人员同时受到履职便利为服务范围 -/
def article17 (electronic helpsMembers helpsAttendees : Bool) : Bool :=
  electronic && helpsMembers && helpsAttendees

theorem electronicServiceIncludesAttendees : article17 true true false = false := by
  decide

example : article17 true true true = true := by decide
example : article17 true true false = false := by decide

/- 原文
第二十二条　常务委员会全体会议听取议案说明后，召开分组会议进行审议；必要时，召开联组会议进行审议。
-/

/- 议案审议。听取议案说明后召开分组会议，必要时还召开联组会议 -/
def article22 (heard grouped jointNeeded jointHeld : Bool) : Bool :=
  !heard || (grouped && (!jointNeeded || jointHeld))

theorem jointMeetingDoesNotReplaceGroups (needed : Bool) : article22 true false needed true = false := by
  simp [article22]

example : article22 true true false false = true := by decide
example : article22 true true true false = false := by decide

/- 原文
第三十四条　质询案在主任会议作出交受质询机关答复的决定前，提案人要求撤回的，该质询案自行失效。
主任会议作出交受质询机关答复的决定以后，提案人要求撤回的，该议案自行失效。
-/

/- 质询案撤回。提案人要求撤回时，交答复决定作出前后均自行失效 -/
inductive ReferralStage where
  | beforeDecision
  | afterDecision

def automaticallyInvalidated (stage : ReferralStage) (requestedByProposer : Bool) : Bool :=
  match stage with
  | .beforeDecision => requestedByProposer
  | .afterDecision => requestedByProposer

theorem withdrawalInvalidatesInBothStages (stage : ReferralStage) :
    automaticallyInvalidated stage true = true := by
  cases stage <;> rfl

example : automaticallyInvalidated .afterDecision true = true := by decide
example : automaticallyInvalidated .beforeDecision false = false := by decide

/- 原文
第三十五条　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
-/

/- 特定问题调查委员会。核对职权范围、需要决议决定及重大事实不清三项许可条件 -/
def article35 (withinPower decisionNeeded unclear : Bool) : Bool :=
  withinPower && decisionNeeded && unclear

theorem investigationNeedsUnclearMaterialFacts (power needed : Bool) : article35 power needed false = false := by
  simp [article35]

example : article35 true true true = true := by decide
example : article35 true false true = false := by decide

end LocalLaw.«西藏自治区».«林芝市».«林芝市人民代表大会常务委员会议事规则»
