import Std

/- 《哈尔滨市机动车停车场管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市机动车停车场管理条例»

/- 原文
第二十三条　市公安机关交通管理部门会同市自然资源和规划等管理部门，在征得权利人同意后，可以利用政府预留土地或者单位、个人待建土地设置临时公共停车场。
-/

/- 利用政府预留土地或待建土地设置临时公共停车场。市交管部门会同有关部门，经权利人同意，可以在符合条文所列类型的地块设置临时公共停车场。 -/
def maySetTemporaryPublicLot (jointAction consent governmentReserved unitPending individualPending :
    Bool) : Bool :=
  jointAction && consent && (governmentReserved || unitPending || individualPending)

theorem rightHolderConsentRequired (jointAction governmentReserved unitPending individualPending :
    Bool) :
    maySetTemporaryPublicLot jointAction false governmentReserved unitPending individualPending =
      false := by
  simp [maySetTemporaryPublicLot]

example : maySetTemporaryPublicLot true true false true false = true := by decide
example : maySetTemporaryPublicLot true false true false false = false := by decide

/- 原文
第三十五条　下列区域或者路段不得施划道路停车泊位：
（一）消防通道、盲道、无障碍坡道以及检查井上方区域；
（二）双向通行的宽度小于八米、单向通行的宽度小于六米的机动车车行道；
（三）不能保证预留三米以上通道的人行道；
（四）学校出入口、公共交通站点两侧各十五米范围内；
（五）法律、法规和国家标准规定不得设置道路停车泊位的区域、路段。
-/

/- 机动车车行道、人行道及学校出入口或公交站点两侧的禁划范围。车行道宽度不足双向八米或单向六米、人行道通道不足三米、学校出入口或公交站点任一侧十五米内，均触发禁止施划。用厘米表示距离，输入的布尔变量标记是否位于相应两侧。 -/
def dimensionalMarkingBan (twoWay oneWay sidewalk besideSchool besideTransit : Bool)
    (carriagewayCm clearanceCm distanceCm : Nat) : Bool :=
  (twoWay && decide (carriagewayCm < 800)) ||
  (oneWay && decide (carriagewayCm < 600)) ||
  (sidewalk && decide (clearanceCm < 300)) ||
  ((besideSchool || besideTransit) && decide (distanceCm ≤ 1500))

theorem nearSchoolOrTransitProhibitsMarking (twoWay oneWay sidewalk besideSchool besideTransit :
    Bool) (carriagewayCm clearanceCm distanceCm : Nat)
    (hSite : (besideSchool || besideTransit) = true) (hDistance : distanceCm ≤ 1500) :
    dimensionalMarkingBan twoWay oneWay sidewalk besideSchool besideTransit carriagewayCm
      clearanceCm distanceCm = true := by
  simp [dimensionalMarkingBan, hSite, hDistance]

example : dimensionalMarkingBan true false true true false 800 300 1500 = true := by decide
example : dimensionalMarkingBan true false true true false 800 300 1501 = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市机动车停车场管理条例»
