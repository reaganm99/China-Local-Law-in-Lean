import Std

/- 《苏州市制定地方性法规条例》
苏州市人民代表大会 · 索引公布日 2024-04-07，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市制定地方性法规条例»

/- 原文
第三十六条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在会议举行的七日前将地方性法规草案及其说明、必要的参阅资料发给常务委员会组成人员。
常务委员会组成人员应当在常务委员会会议前，对地方性法规案进行研究，准备审议意见，并可以要求参加有关立法调研活动。
-/

/- 常务委员会会议材料送达。列入议程且无特殊情况时，办公室须提前至少七日向组成人员发送草案、说明和必要参阅资料 -/
def draftPacketDuty (onAgenda special : Bool) : Bool := onAgenda && !special

def draftPacketSatisfies (daysBefore : Nat) (draft explanation references : Bool) : Bool :=
  decide (7 ≤ daysBefore) && draft && explanation && references

theorem timelyDraftPacketSatisfiesDuty (daysBefore : Nat) (h : 7 ≤ daysBefore) :
    draftPacketSatisfies daysBefore true true true = true := by
  simp [draftPacketSatisfies, h]

example : draftPacketDuty true false = true ∧ draftPacketSatisfies 7 true true true = true := by decide
example : draftPacketDuty true true = false ∧ draftPacketSatisfies 6 true true true = false := by decide
example : draftPacketSatisfies 8 true false true = false := by decide

/- 原文
第五十五条　修改地方性法规的，应当公布新的地方性法规文本。废止地方性法规的，除由其他地方性法规规定废止的以外，常务委员会应当予以公告。
-/

/- 法规修改、废止后的公示。修改时应公布新文本；废止时若未由其他地方性法规规定废止，常务委员会须公告 -/
inductive RegulatoryChange where
  | amendment
  | repeal (byAnotherRegulation : Bool)

def publishNewText : RegulatoryChange → Bool
  | .amendment => true
  | .repeal _ => false

def announceRepeal : RegulatoryChange → Bool
  | .amendment => false
  | .repeal byAnotherRegulation => !byAnotherRegulation

theorem otherRegulationRepealExemptsAnnouncement :
    announceRepeal (.repeal true) = false := rfl

example : publishNewText .amendment = true ∧ announceRepeal .amendment = false := by decide
example : publishNewText (.repeal false) = false ∧ announceRepeal (.repeal false) = true := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市制定地方性法规条例»
