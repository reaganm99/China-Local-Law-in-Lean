import Std

/- 《玉林市城市绿化条例》
玉林市人民代表大会常务委员会 · 索引公布日 2022-08-18，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«玉林市城市绿化条例»

/- 原文
第十三条　在符合建筑规范和安全要求的前提下，鼓励和支持在建筑物、构筑物以及其他场所发展屋顶绿化、垂直绿化等多种形式的立体绿化。
室外公共停车场或者停车位，具备绿化条件的应当配植庇荫乔木、绿化隔离带，建设生态停车场或者停车位。
-/

/- 限第二款的室外公共停车场或者停车位配植义务。。室外、公共且具备绿化条件时，庇荫乔木和绿化隔离带均须配植。 -/
def plantingSatisfied (outdoor publicAccess greenable shadeTrees greenBuffer : Bool) : Bool :=
  !(outdoor && publicAccess && greenable) || (shadeTrees && greenBuffer)

theorem missingGreenBufferFails (shadeTrees : Bool) :
    plantingSatisfied true true true shadeTrees false = false := by
  cases shadeTrees <;> decide

example : plantingSatisfied true true true true true = true := by decide
example : plantingSatisfied true true true false true = false := by decide
example : plantingSatisfied true true false false false = true := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«玉林市城市绿化条例»
