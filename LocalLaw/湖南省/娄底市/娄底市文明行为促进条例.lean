import Std

/- 《娄底市文明行为促进条例》
娄底市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2021-11-20
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
-/

namespace LocalLaw.«湖南省».«娄底市».«娄底市文明行为促进条例»

/- 原文
第十三条　公民应当遵守下列乡村文明行为规范：
（一）遵守村民自治章程、村规民约；
（二）保持房屋周边卫生整洁，不随意堆放垃圾、柴草、土石等杂物；
（三）圈养家禽，保持家禽家畜圈舍卫生，不影响周边环境；
（四）不在公路上晾晒粮食；
（五）不随意丢弃农药化肥包装物、塑料薄膜等废弃物；
（六）其他维护乡村文明的行为规范。
-/

/- 乡村文明规范，第二至四项。覆盖房屋周边卫生、家禽圈养及圈舍卫生和环境影响、公路晾晒粮食。 -/
def article13Compliant (yardClean pilesWaste pensPoultry penClean
    disturbsEnvironment driesGrainOnRoad : Bool) : Bool :=
  yardClean && !pilesWaste && pensPoultry && penClean &&
    !disturbsEnvironment && !driesGrainOnRoad

theorem article13_road_drying_fails :
    article13Compliant true false true true false true = false := by decide

example : article13Compliant true false true true false false = true := by decide
example : article13Compliant true false false true false false = false := by decide

end LocalLaw.«湖南省».«娄底市».«娄底市文明行为促进条例»
