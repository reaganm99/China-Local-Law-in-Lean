import Std

/- 《张家界市文明行为促进条例》
张家界市人民代表大会常务委员会 · 索引公布日 2019-12-03，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
-/

namespace LocalLaw.«湖南省».«张家界市».«张家界市文明行为促进条例»

/- 原文
第八条　公民应当遵守的公共秩序文明行为规范：
（一）在公共场所衣着整洁，举止得体，语言文明，等候服务自觉排队，文明使用电梯、扶梯、楼梯;
（二）乘坐公共交通工具应当文明等候，做到先下后上，主动为老、弱、病、残、孕、幼和携带婴儿的乘客让座，不妨碍驾驶员安全驾驶，不抢占座位，不妨碍他人乘坐，不在公交车内喧哗、打闹；
（三）在医院、图书馆、纪念馆、博物馆、影剧院等公共场所内保持安静，自觉将手机置于静音状态，轻声接打电话。
-/

/- 第（二）项公共交通上下车礼让。乘坐公共交通工具时应文明等候，并遵守先下后上。 -/
def boardingConduct (waitsCivilly letsAlightFirst : Bool) : Bool :=
  waitsCivilly && letsAlightFirst

theorem boardingOrderRequired :
    boardingConduct true false = false := rfl

example : boardingConduct true true = true := rfl
example : boardingConduct false true = false := rfl

/- 原文
第二十六条　旅游购物场所应当遵守的文明行为规范:
（一）不采购、销售假冒伪劣商品，所有商品明码标价，做到标签与实物相符，价格与质量相符，努力打造旅游商品品牌和服务质量品牌；
（二）推进行业自律，履行行业公约，支持、推行科学、合理的旅游佣金收授机制；
（三）提供行李寄存、货物打包和托运等配套服务，配备相适应的停车场地，设置公共休憩区域并配置相应的休憩和便民服务设施。
-/

/- 第（一）项商品采购、销售及标价。旅游购物场所不得采购或销售假冒伪劣商品，商品均应标价，标签应与实物相符，价格应与质量相符。 -/
def tourismRetailConduct (procuresCounterfeits sellsCounterfeits pricesPosted
    labelsMatch priceMatchesQuality : Bool) : Bool :=
  !procuresCounterfeits && !sellsCounterfeits && pricesPosted &&
    labelsMatch && priceMatchesQuality

theorem priceDisplayRequired :
    tourismRetailConduct false false false true true = false := rfl

example : tourismRetailConduct false false true true true = true := rfl
example : tourismRetailConduct true false true true true = false := rfl

/- 原文
第四十八条　因违反本条例规定应当受到行政罚款处罚的，违法行为人自愿参加相关社会服务，有关行政执法部门可以安排其参加相应的社会服务，并根据违法行为人完成社会服务的情况，依法从轻、减轻或者免除对违法行为人的处罚。
-/

/- 安排自愿参加社会服务的条件。因违反本条例应受行政罚款处罚且当事人自愿参加相关社会服务时，有关行政执法部门可以安排参加。 -/
def mayArrangeCommunityService (fineDue voluntary : Bool) : Bool :=
  fineDue && voluntary

theorem voluntaryServiceRequired (fineDue : Bool) :
    mayArrangeCommunityService fineDue false = false := by
  cases fineDue <;> rfl

example : mayArrangeCommunityService true true = true := rfl
example : mayArrangeCommunityService false true = false := rfl

end LocalLaw.«湖南省».«张家界市».«张家界市文明行为促进条例»
