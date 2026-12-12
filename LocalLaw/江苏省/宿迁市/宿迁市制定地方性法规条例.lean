import Std

/- 《宿迁市制定地方性法规条例》
宿迁市人民代表大会 · 索引公布日 2024-04-03，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市制定地方性法规条例»

/- 原文
第三十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的十日前将法规草案及其说明、必要的参阅资料发给常务委员会组成人员。
常务委员会组成人员应当认真研究法规草案，听取人民群众的意见和建议，参加统一组织的调研等活动，做好审议发言准备。
常务委员会会议审议地方性法规案时，应当安排必要的时间，保证常务委员会组成人员充分发表意见。
-/

/- 第一款常务委员会会议材料提前送交。列入议程的地方性法规案，除特殊情况外，应在会议举行的十日前向常务委员会组成人员送交草案、说明及必要参阅资料。模型采用以日计的提前量。 -/
def ordinaryAgendaMaterialsCompliant
    (daysBefore : Nat) (draft explanation references sentToMembers : Bool) : Bool :=
  decide (10 ≤ daysBefore) && draft && explanation && references && sentToMembers

def agendaMaterialsRequirement
    (onAgenda special : Bool) (daysBefore : Nat)
    (draft explanation references sentToMembers : Bool) : Bool :=
  !onAgenda || special ||
    ordinaryAgendaMaterialsCompliant daysBefore draft explanation references sentToMembers

theorem ordinaryAgendaMaterialsAtTenDays :
    agendaMaterialsRequirement true false 10 true true true true = true := by decide

example : agendaMaterialsRequirement true false 9 true true true true = false := by decide
example : agendaMaterialsRequirement true false 10 true false true true = false := by decide
example : agendaMaterialsRequirement true true 9 true true true true = true := by decide

/- 原文
第五十一条　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
-/

/- 交付表决前撤回导致审议终止。已列入常务委员会会议议程的法规案，提案人在交付表决前要求撤回，书面说明理由，经主任会议同意并向常务委员会报告后，审议即行终止。 -/
def withdrawalEndsDeliberation
    (onAgenda beforeVote requested writtenReasons directorsApproved committeeNotified : Bool) : Bool :=
  onAgenda && beforeVote && requested && writtenReasons && directorsApproved && committeeNotified

theorem withdrawalWithoutReportDoesNotEndDeliberation :
    withdrawalEndsDeliberation true true true true true false = false := by decide

example : withdrawalEndsDeliberation true true true true true true = true := by decide
example : withdrawalEndsDeliberation true false true true true true = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市制定地方性法规条例»
