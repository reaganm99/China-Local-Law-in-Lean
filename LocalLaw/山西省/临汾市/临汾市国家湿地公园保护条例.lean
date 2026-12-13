import Std

/- 《临汾市国家湿地公园保护条例》
临汾市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市国家湿地公园保护条例»

/- 原文
第十二条　除国家另有规定外，国家湿地公园内禁止下列行为：
（一）开（围）垦、填埋或者排干湿地；
（二）截断湿地水源；
（三）挖塘、采沙、采石、探矿、采矿、烧荒；
（四）砍伐、移出、损毁树木，损坏绿地；
（五）倾倒有毒有害物质、废弃物和垃圾；
（六）从事房地产、度假村、高尔夫球场、风力发电、光伏发电等任何不符合主体功能定位的建设项目和开发活动；
（七）破坏野生动物栖息地和迁徙通道、鱼类洄游通道，滥采滥捕野生动植物；
（八）引进和放生外来物种；
（九）擅自放牧、养殖、捕捞、取土、取水、排污、放生；
（十）擅自移动或者破坏国家湿地公园的界碑、界桩、标志等；
（十一）其他破坏湿地及其生态功能的活动。
-/

/- 第一、二项。除国家另有规定外，禁止在国家湿地公园内开垦、围垦、填埋或排干湿地，以及截断湿地水源 -/
inductive WetlandActivity where
  | reclaim | enclose | fill | drain | cutWaterSource | other
  deriving DecidableEq

def prohibitedUnderFirstTwoItems
    (inPark nationalRuleOtherwise : Bool) (activity : WetlandActivity) : Bool :=
  inPark && !nationalRuleOtherwise && decide (activity ≠ .other)

theorem listedWetlandActivityBanned (activity : WetlandActivity)
    (listed : activity ≠ .other) :
    prohibitedUnderFirstTwoItems true false activity = true := by
  simp [prohibitedUnderFirstTwoItems, listed]

example : prohibitedUnderFirstTwoItems true false .drain = true := by decide
example : prohibitedUnderFirstTwoItems true true .cutWaterSource = false := by decide
example : prohibitedUnderFirstTwoItems false false .fill = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市国家湿地公园保护条例»
