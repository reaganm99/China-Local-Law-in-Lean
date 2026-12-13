import Std

/- 《沈阳市再生资源回收利用管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2011-10-14
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市再生资源回收利用管理条例»

/- 原文
第十二条　机关、团体、学校、幼儿园、医院、文物保护单位、公园、机场、军事重地等区域二百米内，一、二级街路两侧、运河明渠两岸及水源保护区内，不得设立再生资源回收站（点）。
-/

/- 回收站点的民用选址限制。以是否在原文列举的民用区域二百米内、一级或二级街路两侧、运河明渠两岸或者水源保护区内为判断条件。 -/
def civilianRecyclingStationBarred
    (withinListedCivilianBuffer alongFirstOrSecondGradeStreet
      alongOpenCanalBank inWaterSourceProtectionArea : Bool) : Bool :=
  withinListedCivilianBuffer || alongFirstOrSecondGradeStreet ||
    alongOpenCanalBank || inWaterSourceProtectionArea

theorem protectedWaterAreaBarsStation :
    civilianRecyclingStationBarred false false false true = true := rfl

example : civilianRecyclingStationBarred true false false false = true := rfl
example : civilianRecyclingStationBarred false false false false = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市再生资源回收利用管理条例»
