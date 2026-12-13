import Std

/- 《内蒙古自治区农用薄膜污染防治条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-09-19，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农用薄膜污染防治条例»

/- 原文
第六条　禁止生产、销售、使用国家明令禁止或者不符合强制性国家标准的农用薄膜。
-/

/- 农用薄膜禁止行为。农用薄膜受到国家明令禁止或不符合强制性国家标准时，禁止生产、销售及使用 -/
inductive FilmActivity where
  | production | sale | use | other

def article6Prohibits (activity : FilmActivity) (explicitlyBanned meetsStandard : Bool) : Bool :=
  match activity with
  | .production | .sale | .use => explicitlyBanned || !meetsStandard
  | .other => false

theorem noncomplianceSuffices :
    article6Prohibits .production false false = true ∧
    article6Prohibits .sale false false = true ∧
    article6Prohibits .use false false = true := by decide

example : article6Prohibits .sale true true = true := rfl
example : article6Prohibits .use false true = false := rfl

/- 原文
第二十五条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国产品质量法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 既有国家处罚规定的适用。违反本条例的行为已有国家有关法律或法规具体规定处罚时，从其规定 -/
def followNationalPenalty (violates localActInNationalLaw localActInNationalRegulation : Bool) : Bool :=
  violates && (localActInNationalLaw || localActInNationalRegulation)

theorem eitherNationalSourceSuffices (law regulation : Bool)
    (specificPenalty : law = true ∨ regulation = true) :
    followNationalPenalty true law regulation = true := by
  rcases specificPenalty with h | h
  · simp [followNationalPenalty, h]
  · simp [followNationalPenalty, h]

example : followNationalPenalty true false true = true := rfl
example : followNationalPenalty true false false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农用薄膜污染防治条例»
