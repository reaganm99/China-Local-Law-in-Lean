import Std

/- 《苏州市昆曲保护条例》
苏州市人民代表大会常务委员会 · 索引公布日 2006-08-02
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市昆曲保护条例»

/- 原文
第二条　在本市行政区域内，下列对象受本条例保护：
（一）昆曲传统场上艺术；
（二）昆曲传统表演技艺；
（三）与昆曲相关的传统习俗、艺术样式和制作技艺；
（四）与昆曲相关的、具有代表性的原始资料、实物、场所和设施；
（五）与昆曲相关的其他需要保护的对象。
-/

/- 行政区域内的代表性原始资料、实物、场所和设施。该项保护范围同时要求对象在本市行政区域内、与昆曲相关并具有代表性 -/
def itemFourProtected (withinCity relatedToKunqu representative : Bool) : Bool :=
  withinCity && relatedToKunqu && representative

theorem itemFourOutsideCity (relatedToKunqu representative : Bool) :
    itemFourProtected false relatedToKunqu representative = false := rfl

example : itemFourProtected true true true = true := rfl
example : itemFourProtected true true false = false := rfl

/- 原文
第十四条　违反本条例规定，侵占、破坏昆曲珍贵资料、实物、场所和设施的，由文化行政主管部门依照有关法律、法规的规定处罚；造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
有关单位及其工作人员违反本条例规定，致使昆曲珍贵资料、实物、场所和设施受到破坏、损毁、灭失，或者导致现存的昆曲代表性剧目、折子戏以及相关技艺失传的，由文化行政主管部门依照有关法律、法规的规定处罚；构成犯罪的，依法追究刑事责任。
-/

/- 侵占或者破坏昆曲珍贵资料等对象造成损失的民事责任。第一款规定，违反条例侵占或破坏所列对象并造成损失的，依法承担民事责任 -/
def firstParagraphCivilLiability (coveredViolation causedLoss : Bool) : Bool :=
  coveredViolation && causedLoss

theorem noCivilLiabilityTriggerWithoutLoss (coveredViolation : Bool) :
    firstParagraphCivilLiability coveredViolation false = false := by
  cases coveredViolation <;> rfl

example : firstParagraphCivilLiability true true = true := rfl
example : firstParagraphCivilLiability true false = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市昆曲保护条例»
