import Std

/- 《嘉兴市南湖保护条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市南湖保护条例»

/- 原文
第十八条　禁止在西南湖西侧沿岸水域（南至鸳鸯桥，北至梅湾桥）垂钓。
禁止在前款规定以外的西南湖水域使用抛竿垂钓。
前款所称抛竿是指由渔轮、钓线、铅坠、钓钩等钓组构成的用于捕获水生动物的钓具。
-/

/- 西南湖水域的垂钓禁令。自鸳鸯桥至梅湾桥的西侧沿岸水域禁止垂钓，西南湖其余水域只触发本条使用抛竿垂钓的禁令。抛竿的认定采用本条第三款定义。 -/
inductive FishingWaters where
  | specifiedWestShore
  | otherSouthwestLake
  | outsideSouthwestLake

def fishingProhibited (waters : FishingWaters) (usesCastingRod : Bool) : Bool :=
  match waters with
  | .specifiedWestShore => true
  | .otherSouthwestLake => usesCastingRod
  | .outsideSouthwestLake => false

theorem castingRodFishingProhibitedAcrossSouthwestLake (waters : FishingWaters)
    (within : waters = .specifiedWestShore ∨ waters = .otherSouthwestLake) :
    fishingProhibited waters true = true := by
  rcases within with same | same <;> simp [same, fishingProhibited]

example : fishingProhibited .specifiedWestShore false = true := by decide
example : fishingProhibited .otherSouthwestLake false = false := by decide
example : fishingProhibited .otherSouthwestLake true = true := by decide

/- 原文
第二十一条　在南湖范围内进行下列活动，有关部门在依法审批前，应当征求南湖管理机构意见：
（一）改变园林绿地、水资源、水环境、河湖岸线等自然状态的；
（二）举办大型民俗文化活动的；
（三）拍摄商业性影视作品的；
（四）其他可能影响南湖保护的活动。
-/

/- 南湖范围内活动的审批前征求意见。有关部门依法审批时，南湖范围内改变自然状态、举办大型民俗文化活动、拍摄商业性影视作品或进行其他可能影响南湖保护的活动，须先征求南湖管理机构意见。 -/
inductive NanhuActivity where
  | alterNaturalConditions
  | largeFolkCultureEvent
  | commercialFilming
  | other (mayAffectProtection : Bool)

def priorConsultationRequired (inNanhu lawfulApprovalApplies : Bool)
    (activity : NanhuActivity) : Bool :=
  inNanhu && lawfulApprovalApplies && (match activity with
    | .other mayAffectProtection => mayAffectProtection
    | _ => true)

theorem commercialFilmingRequiresConsultationBeforeApproval
    (inNanhu lawfulApprovalApplies : Bool) :
    priorConsultationRequired inNanhu lawfulApprovalApplies .commercialFilming = true ↔
      inNanhu = true ∧ lawfulApprovalApplies = true := by
  simp [priorConsultationRequired]

example : priorConsultationRequired true true (.other true) = true := by decide
example : priorConsultationRequired true true (.other false) = false := by decide
example : priorConsultationRequired false true .largeFolkCultureEvent = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市南湖保护条例»
