import Std

/- 《鞍山市大气污染防治条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2022-04-29，施行日 2022-04-29
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市大气污染防治条例»

/- 原文
第三十九条　违反本条例规定的行为，由生态环境主管部门及其他有关部门依照《中华人民共和国大气污染防治法》《辽宁省大气污染防治条例》及有关法律法规的规定予以处罚。
违法行为涉嫌构成犯罪，依法需要追究刑事责任的，应当移送司法机关。
-/

/- 第二款。涉嫌构成犯罪且依法需要追究刑事责任的违法行为，应移送司法机关。 -/
def referralRequired (suspectedCrime criminalLiabilityRequired : Bool) : Bool :=
  suspectedCrime && criminalLiabilityRequired

theorem referralRequiredWhenBothConditionsHold (suspectedCrime criminalLiabilityRequired : Bool)
    (hs : suspectedCrime = true) (hl : criminalLiabilityRequired = true) :
    referralRequired suspectedCrime criminalLiabilityRequired = true := by
  simp [referralRequired, hs, hl]

example : referralRequired true true = true := by decide
example : referralRequired true false = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市大气污染防治条例»
