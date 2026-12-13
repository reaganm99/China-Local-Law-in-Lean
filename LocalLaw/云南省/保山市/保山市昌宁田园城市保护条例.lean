import Std

/- 《保山市昌宁田园城市保护条例》
保山市人民代表大会常务委员会 · 索引公布日 2017-10-13，施行日 2017-10-13
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
-/

namespace LocalLaw.«云南省».«保山市».«保山市昌宁田园城市保护条例»

/- 原文
第四条　昌宁田园城市保护，坚持科学规划、公众参与、社会监督、损害担责的原则。
-/

/- 保护原则。科学规划、公众参与、社会监督、损害担责。 -/
def parkPrinciples (planning participation oversight liability : Bool) : Bool :=
  planning && participation && oversight && liability

theorem parkPrinciplesHolds : parkPrinciples true true true true = true := by decide

example : parkPrinciples true true true true = true := by decide
example : parkPrinciples true true false true = false := by decide

/- 原文
第二十四条　三级保护区内还禁止下列行为：
1.  在城乡道路、田间阡道占道摆摊设点、堆放杂物、晾晒物品；
（二）在指定地点以外倾倒、堆放生活垃圾、建筑垃圾和其他废弃物；
（三）在县城建成区运载砂石、渣土和粉尘物等车辆不采取覆盖封闭措施，造成泼洒、扬尘污染环境。
-/

/- 三级保护区禁止行为。禁止道路占用、非指定地点倾倒堆放、县城建成区运输无覆盖造成泼洒或扬尘污染。 -/
def prohibited (zone roadUse offsiteWaste urbanTransport uncovered pollution : Bool) : Bool :=
  zone && (roadUse || offsiteWaste || (urbanTransport && uncovered && pollution))

theorem prohibitedHolds : prohibited true false false true true true = true := by decide

example : prohibited true false false true true true = true := by decide
example : prohibited true false false true true false = false := by decide

end LocalLaw.«云南省».«保山市».«保山市昌宁田园城市保护条例»
