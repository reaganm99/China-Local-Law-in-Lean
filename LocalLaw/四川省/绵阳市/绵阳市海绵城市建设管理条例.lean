import Std

/- 《绵阳市海绵城市建设管理条例》
绵阳市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
-/

namespace LocalLaw.«四川省».«绵阳市».«绵阳市海绵城市建设管理条例»

/- 原文
第三十二条　本条例中下列用语的含义：
（一）合流制排水系统，是指将生活污水、工业废水和雨水混合在同渠内排出的排水系统。该系统又可分为直排式合流制排水系统和截流式排水系统。
（二）海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
1.透水铺装、屋顶绿化、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等滞蓄渗透设施；
2.湿塘、蓄水池、雨水罐、雨水塘等集蓄利用设施；
3.调节塘、调节池等调节设施；
4.植草沟、渗管、渗渠等转输设施；
5.植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地、人工湿地、生态堤岸等净化设施；
6.具有渗、滞、蓄、净、用、排等功能的其他设施。
（三）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
（四）非常规水资源，是指除地表水、地下水资源以外，雨水、再生水等经过处理后可以再生利用的水源。
-/

/- 合流制排水系统定义。生活污水、工业废水和雨水须混合在同渠排出。 -/
def combinedDrainage (domestic industrial rain mixedInSameChannel : Bool) : Bool :=
  domestic && industrial && rain && mixedInSameChannel

theorem combinedDrainageNeedsAllThree (domestic industrial rain : Bool) :
    combinedDrainage domestic industrial rain true = true ↔
      domestic = true ∧ industrial = true ∧ rain = true := by
  cases domestic <;> cases industrial <;> cases rain <;> decide

example : combinedDrainage true true true true = true := by decide
example : combinedDrainage true false true true = false := by decide

end LocalLaw.«四川省».«绵阳市».«绵阳市海绵城市建设管理条例»
