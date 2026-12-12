import Std

/- 《无锡市锡剧保护传承条例》
无锡市人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市锡剧保护传承条例»

/- 原文
第四条　锡剧保护传承的对象包括下列具有历史、文学、美学、艺术价值的传统文化表现形式以及相关的实物、场所等：
（一）锡剧的代表性剧目、剧本、唱腔、语言、音乐、曲谱、传统表演艺术、舞台美术等；
（二）与锡剧相关的化妆技艺以及乐器、服装、道具、布景、头面等制作技艺；
（三）与锡剧相关的历史档案、文献资料、影音资料、器具实物、场所设施等；
（四）与锡剧相关的传统习俗；
（五）与锡剧相关的其他需要保护传承的对象。
-/

/- 保护传承对象。在具有条文所列文化价值且与锡剧相关的前提下，前四项类别列入保护传承范围，第五项还要求有保护传承需要。 -/
inductive OperaObjectKind where
  | performance | craft | materialOrSite | custom | other

def coveredOperaObject (kind : OperaObjectKind)
    (related culturalValue preservationNeeded : Bool) : Bool :=
  related && culturalValue && (match kind with
    | .other => preservationNeeded
    | _ => true)

theorem otherObjectRequiresPreservationNeed (related culturalValue : Bool) :
    coveredOperaObject .other related culturalValue false = false := by
  cases related <;> cases culturalValue <;> decide

example : coveredOperaObject .craft true true false = true := by decide
example : coveredOperaObject .other true true false = false := by decide
example : coveredOperaObject .other true true true = true := by decide

/- 原文
第二十三条　市、县级市、区人民政府对为锡剧保护传承作出重要贡献的单位和个人，按照有关规定给予奖励。
-/

/- 重要贡献奖励。市、县级市、区人民政府按照有关规定，对作出重要锡剧保护传承贡献的单位和个人给予奖励。 -/
inductive RewardRecipient where
  | organization | individual | other

def hasAwardDuty (competentGovernment importantContribution : Bool)
    (recipient : RewardRecipient) : Bool :=
  competentGovernment && importantContribution && (match recipient with
    | .organization | .individual => true
    | .other => false)

theorem bothRecipientKindsCovered :
    hasAwardDuty true true .organization = true ∧
    hasAwardDuty true true .individual = true := by decide

example : hasAwardDuty true true .individual = true := by decide
example : hasAwardDuty true false .organization = false := by decide
example : hasAwardDuty false true .organization = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市锡剧保护传承条例»
