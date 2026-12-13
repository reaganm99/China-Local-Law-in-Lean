import Std

/- 《哈尔滨市城市排水与污水处理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市排水与污水处理条例»

/- 原文
第二十条　城市排水设施应当设置安全防护区，安全防护区的范围按照下列规定划分：
（一）排水重力流管网外缘两侧各三米以内、压力流管网外缘两侧各五米以内；
（二）排水泵站泵房边缘以外三十米以内；
（三）出水口、泄水口和起调蓄功能的人工或者天然水泡边缘以外十米以内；
（四）检查井、雨水井边缘以外三米以内。
在安全防护区范围内，有关单位从事爆破、钻探、打桩、顶进、挖掘、取土等可能影响城市排水设施安全的活动的，应当与城市排水设施维护运营单位等共同制定设施保护方案，并采取相应的安全防护措施。
-/

/- 全文的距离和协商义务。保护区距离依设施类别分别为3、5、30、10及3米。区内活动可能影响设施安全时应共同制订保护方案并采取措施。 -/
inductive DrainSite20 where
  | gravityNetwork | pressureNetwork | pumpRoom | outletOrRetention | inspectionOrRainWell
def protectionWidth20 : DrainSite20 → Nat
  | .gravityNetwork | .inspectionOrRainWell => 3
  | .pressureNetwork => 5
  | .pumpRoom => 30
  | .outletOrRetention => 10
def protectedDistance20 (site : DrainSite20) (distance : Nat) : Bool :=
  decide (distance ≤ protectionWidth20 site)
def protectionPlanRequired20 (inProtectedArea mayAffectFacility : Bool) : Bool :=
  inProtectedArea && mayAffectFacility
theorem pressureBoundary20 : protectedDistance20 .pressureNetwork 5 = true := by decide
example : protectedDistance20 .pressureNetwork 6 = false := by decide
example : protectedDistance20 .pumpRoom 30 = true := by decide
example : protectedDistance20 .outletOrRetention 11 = false := by decide
example : protectionPlanRequired20 true true = true := rfl
example : protectionPlanRequired20 true false = false := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市排水与污水处理条例»
