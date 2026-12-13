import Std

/- 《银川市公共消火栓建设维护管理条例》
银川市人民代表大会常务委员会 · 索引公布日 2009-08-04，施行日 2009-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市公共消火栓建设维护管理条例»

/- 原文
第二条　本条例所称公共消火栓，是指与公共供水管网连接，由井室、壳体、阀门和出水口等组成的为灭火救援提供水源的消防设施。
-/

/- 公共消火栓定义中的公共供水管网连接条件和用途。公共管网连接与提供灭火救援水源均为定义的必要条件。 -/
def meetsPublicHydrantNetworkAndPurpose (publicNetwork waterForRescue : Bool) : Bool :=
  publicNetwork && waterForRescue

theorem publicHydrantRequiresNetworkConnection (rescue : Bool) :
    meetsPublicHydrantNetworkAndPurpose false rescue = false := rfl

example : meetsPublicHydrantNetworkAndPurpose true true = true := rfl
example : meetsPublicHydrantNetworkAndPurpose true false = false := rfl

end LocalLaw.«宁夏回族自治区».«银川市».«银川市公共消火栓建设维护管理条例»
