import Std

/- 《营口市饮用水水源保护区污染防治条例》
营口市人民代表大会常务委员会 · 索引公布日 2025-06-23，施行日 2025-06-23
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市饮用水水源保护区污染防治条例»

/- 原文
第二十五条　违反本条例规定的行为，《中华人民共和国水污染防治法》等有关法律、法规已有处罚规定的，从其规定；构成违反治安管理行为的，依法给予治安管理处罚；涉嫌犯罪的，依法移送司法机关处理。
-/

/- 适用已有处罚规定、治安管理处罚和涉嫌犯罪移送。对违反本条例规定的行为，已有相关法律法规处罚规定的从其规定，构成违反治安管理行为的依法给予相应处罚，涉嫌犯罪的依法移送司法机关 -/
def violationHandling (violates existingPenalty publicOrderViolation suspectedCrime : Bool) :
    Bool × Bool × Bool :=
  (violates && existingPenalty, violates && publicOrderViolation, violates && suspectedCrime)

theorem existingPenaltyAlone (violates existingPenalty publicOrderViolation suspectedCrime : Bool)
    (hViolation : violates = true) (hExisting : existingPenalty = true)
    (hOrder : publicOrderViolation = false) (hCrime : suspectedCrime = false) :
    violationHandling violates existingPenalty publicOrderViolation suspectedCrime =
      (true, false, false) := by
  simp [violationHandling, hViolation, hExisting, hOrder, hCrime]

example : violationHandling true true false true = (true, false, true) := rfl
example : violationHandling true false true false ≠ (true, false, false) := by
  decide

end LocalLaw.«辽宁省».«营口市».«营口市饮用水水源保护区污染防治条例»
