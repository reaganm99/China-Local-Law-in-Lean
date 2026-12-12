import Std

/- 《苏州市实施《中华人民共和国文物保护法》办法》
苏州市人民代表大会常务委员会 · 索引公布日 2016-05-31
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市实施《中华人民共和国文物保护法》办法»

/- 原文
第八条　建设工程选址，应当避开文物保护单位；因特殊情况不能避开的，应当实施原址保护；无法实施原址保护、必须进行迁移或者拆除的，应当依照有关法律、法规的规定执行。
-/

/- 建设工程选址与原址保护。特殊情况导致无法避开时要求原址保护，确实无法实施原址保护的情形另行处理 -/
def onsiteProtectionRequired (specialCircumstances canAvoid canProtectOnsite : Bool) : Bool :=
  specialCircumstances && !canAvoid && canProtectOnsite

theorem onsiteProtectionCases (canAvoid : Bool) :
    onsiteProtectionRequired true canAvoid true = !canAvoid := by
  cases canAvoid <;> rfl

example : onsiteProtectionRequired true false true = true := rfl
example : onsiteProtectionRequired true true true = false := rfl
example : onsiteProtectionRequired true false false = false := rfl

/- 原文
第二十条　文物收藏单位以外的单位或者个人可以收藏通过合法方式取得的文物，其收藏的文物可以依法流通，但法律、行政法规禁止流通的除外。
鼓励文物收藏者将其收藏的文物捐赠、出借给国有文物收藏单位。
-/

/- 第一款中文物收藏和流通。模型限于文物收藏单位以外的单位和个人，结合合法取得与法定禁止流通例外 -/
def outsideCollectionCirculationAllowed
    (outsideCollectingInstitution lawfullyAcquired otherwiseLawful prohibited : Bool) : Bool :=
  outsideCollectingInstitution && lawfullyAcquired && otherwiseLawful && !prohibited

theorem circulationExclusion (prohibited : Bool) :
    outsideCollectionCirculationAllowed true true true prohibited = !prohibited := rfl

example : outsideCollectionCirculationAllowed true true true false = true := rfl
example : outsideCollectionCirculationAllowed true true true true = false := rfl
example : outsideCollectionCirculationAllowed true false true false = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市实施《中华人民共和国文物保护法》办法»
