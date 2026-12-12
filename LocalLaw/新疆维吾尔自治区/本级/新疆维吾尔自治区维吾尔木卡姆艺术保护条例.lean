import Std

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2010-10-01，2010年7月28日通过的归档文本，机关简称按题头和会议说明核对
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区维吾尔木卡姆艺术保护条例»

/- 原文
第十五条　在木卡姆艺术表现形态丰富完整、特色鲜明、有广泛群众基础的特定区域，可以设立木卡姆艺术生态保护区，实行整体性保护。
-/

/- 生态保护区设立条件。以丰富完整、特色鲜明和广泛群众基础三个事实为设立条件 -/
def ecologicalZoneEligible (richAndComplete distinctive broadPublicSupport : Bool) : Bool :=
  richAndComplete && distinctive && broadPublicSupport

theorem noEcologicalZoneWithoutPublicSupport (richAndComplete distinctive : Bool) :
    ecologicalZoneEligible richAndComplete distinctive false = false := by
  simp [ecologicalZoneEligible]

example : ecologicalZoneEligible true true true = true := by decide
example : ecologicalZoneEligible true false true = false := by decide

/- 原文
第二十一条　违反本条例第十九条第一款规定的，由县级以上人民政府文化行政主管部门处以5000元以上50000元以下罚款；有违法所得的，没收违法所得；造成损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
-/

/- 违反第十九条第一款的罚款及没收。罚款范围含上下限，有违法所得时另行没收 -/
def article21FineWithinRange (violatesArticle19Paragraph1 : Prop) (fineYuan : Nat) : Prop :=
  violatesArticle19Paragraph1 ∧ 5000 ≤ fineYuan ∧ fineYuan ≤ 50000

def article21ConfiscationRequired (violatesArticle19Paragraph1 hasIllegalProceeds : Prop) :
    Prop :=
  violatesArticle19Paragraph1 ∧ hasIllegalProceeds

theorem fineAndConfiscationWithIllegalProceeds (violation proceeds : Prop) (fineYuan : Nat)
    (hViolation : violation) (hProceeds : proceeds)
    (hMinimum : 5000 ≤ fineYuan) (hMaximum : fineYuan ≤ 50000) :
    article21FineWithinRange violation fineYuan ∧
      article21ConfiscationRequired violation proceeds :=
  ⟨⟨hViolation, hMinimum, hMaximum⟩, ⟨hViolation, hProceeds⟩⟩

example : article21FineWithinRange True 5000 := by
  unfold article21FineWithinRange
  decide

example : ¬ article21FineWithinRange True 50001 := by
  unfold article21FineWithinRange
  decide

example : ¬ article21ConfiscationRequired True False := by
  unfold article21ConfiscationRequired
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区维吾尔木卡姆艺术保护条例»
