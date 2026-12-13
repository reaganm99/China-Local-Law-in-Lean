import Std

/- 《河池市民间传世铜鼓保护条例》
河池市人民代表大会常务委员会 · 索引公布日 2019-12-05，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
-/

namespace LocalLaw.«广西壮族自治区».«河池市».«河池市民间传世铜鼓保护条例»

/- 原文
第十三条　民间传世铜鼓所有权人享有占有、使用、收益、处分等权利，但不得在使用时扰民、损害公民的合法权益和身心健康。
-/

/- 列举的铜鼓所有权权能及使用限制。所有权人享有占有、使用、收益、处分等权利，使用时不得扰民或损害公民的合法权益和身心健康。 -/
inductive ListedDrumRight where
  | possess | use | benefit | dispose

def meetsOwnershipRule (isOwner : Bool) (right : ListedDrumRight)
    (disturbsResidents harmsLawfulInterests harmsHealth : Bool) : Bool :=
  isOwner && (match right with
    | .use => !(disturbsResidents || harmsLawfulInterests || harmsHealth)
    | _ => true)

theorem disturbing_use_fails_ownership_rule :
    meetsOwnershipRule true .use true false false = false := by decide

example : meetsOwnershipRule true .use false false false = true := by decide
example : meetsOwnershipRule true .use false true false = false := by decide
example : meetsOwnershipRule true .dispose false false false = true := by decide

end LocalLaw.«广西壮族自治区».«河池市».«河池市民间传世铜鼓保护条例»
