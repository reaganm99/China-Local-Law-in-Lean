import Std

/- 《鄂州市扬尘污染防治条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市扬尘污染防治条例»

/- 原文
第十二条　施工单位维修改造或者拆除建（构）筑物，除符合本条例第十条的规定外，还应当采取下列防治措施：
（一）除可能导致危及施工安全外，拆除过程中采取持续洒水或者喷淋方式进行湿法作业；
（二）需爆破、破碎作业的，在作业区内外洒水、喷淋抑尘；
（三）拆除施工完成后应当对裸露地面以及未及时清运的建筑垃圾等覆盖防尘网或者防尘布；
（四）法律、法规规定的其他措施。
-/

/- 拆除完工后的防尘覆盖。拆除完工后应对裸露地面及未及时清运的建筑垃圾等覆盖防尘网或者防尘布。 -/
def article12Coverage (completed exposedGround debris groundCovered debrisCovered : Bool) : Bool :=
  !completed || ((!exposedGround || groundCovered) && (!debris || debrisCovered))

theorem article12_uncoveredMaterial (debris debrisCovered : Bool) :
    article12Coverage true true debris false debrisCovered = false := by
  cases debris <;> cases debrisCovered <;> decide

example : article12Coverage true true true true true = true := by decide
example : article12Coverage true true true true false = false := by decide

/- 原文
第十五条　园林绿化施工以及养护应当采取下列防治措施：
（一）产生的弃土当日清运，不能当日清运的，采取覆盖等有效防治措施；
（二）道路中心隔离带、分车带以及路边绿化时，回填泥土平面应当低于路缘石；
（三）绿化带、行道树下的裸露土地进行覆盖或者绿化；
（四）裸露土地进行绿化、透水铺装或者对绿化带实施翻土施肥、消毒的，采取定时洒水等防治措施；
（五）法律、法规规定的其他措施。
-/

/- 园林绿化施工及养护弃土。产生的弃土应当当日清运，不能当日清运时采取覆盖等有效防治措施。 -/
def article15SpoilControl (sameDayRemoval effectiveMeasure : Bool) : Bool :=
  sameDayRemoval || effectiveMeasure

theorem article15_effectiveMeasureWhenDelayed (effectiveMeasure : Bool) :
    article15SpoilControl false effectiveMeasure = effectiveMeasure := by
  cases effectiveMeasure <;> decide

example : article15SpoilControl false true = true := by decide
example : article15SpoilControl false false = false := by decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市扬尘污染防治条例»
