import Std

/- 《邯郸市村庄建设条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2018-03-29，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市村庄建设条例»

/- 原文
第二十一条　村庄主要街道应当布局合理，进出畅通，路面硬化并且同步建设排水管网或者沟（渠）。推广使用防滑、渗水材料或者当地特色材料建设道路和便道。
村庄应当利用道路周边、空余场地，适当规划建设公共停车场或者停车泊位。
-/

/- 村庄主要街道和同步排水。主要街道须布局合理、进出畅通、路面硬化，且同步建设排水管网或者沟渠。 -/
def mainStreetReady (layout access hardened synchronousPipe synchronousChannel : Bool) : Bool :=
  layout && access && hardened && (synchronousPipe || synchronousChannel)

theorem mainStreetRequiresSynchronousDrainage (layout access hardened : Bool) :
    mainStreetReady layout access hardened false false = false := by
  simp [mainStreetReady]

example : mainStreetReady true true true false true = true := rfl
example : mainStreetReady true true true false false = false := rfl

/- 原文
第二十八条　村庄建设电力、照明和广播、电视、电话、网络、邮政等公共电力、通信设施，应当保证设施齐全，信号通畅，线路架设规范、安全有序。
-/

/- 村庄公共电力与通信设施。设施齐全、信号通畅、线路架设规范和安全有序均为建设要求。 -/
def publicUtilityReady (complete signal compliant safeAndOrderly : Bool) : Bool :=
  complete && signal && compliant && safeAndOrderly

theorem publicUtilityRequiresCompliantLines (complete signal safeAndOrderly : Bool) :
    publicUtilityReady complete signal false safeAndOrderly = false := by
  simp [publicUtilityReady]

example : publicUtilityReady true true true true = true := rfl
example : publicUtilityReady true true false true = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市村庄建设条例»
