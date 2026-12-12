import Std

/- 《上海市服务办好中国国际进口博览会条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-09-22，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
-/

namespace LocalLaw.«上海市».«上海市服务办好中国国际进口博览会条例»

/- 原文
第三十五条　以展览品贸易方式进口的进口博览会展品在展后可以转入海关特殊监管区域或者保税物流中心（B型）予以核销并转为保税货物，符合条件的商品可以开展跨境电商网购保税业务。
-/

/- 进博会展后展品转入。以展览品贸易方式进口的进博会展品，展后可转入海关特殊监管区域或B型保税物流中心予以核销并转为保税货物。 -/
inductive Destination where
  | specialCustomsArea
  | bondedLogisticsCenterB
  | other

def eligibleTransfer (afterExpo exhibitTrade : Bool) (destination : Destination) : Bool :=
  afterExpo && exhibitTrade && (match destination with
    | .specialCustomsArea | .bondedLogisticsCenterB => true
    | .other => false)

theorem bonded_center_route_after_expo :
    eligibleTransfer true true .bondedLogisticsCenterB = true := rfl

example : eligibleTransfer true true .specialCustomsArea = true := rfl
example : eligibleTransfer true true .other = false := rfl
example : eligibleTransfer false true .bondedLogisticsCenterB = false := rfl

end LocalLaw.«上海市».«上海市服务办好中国国际进口博览会条例»
