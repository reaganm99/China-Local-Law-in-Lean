import Std

/- 《盐城市文明行为促进条例》
盐城市人民代表大会常务委员会 · 索引公布日 2019-06-17，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市文明行为促进条例»

/- 原文
第三十二条　市、县（市、区）精神文明建设工作机构应当会同有关部门，开展社会主义核心价值观教育和公民道德教育，引导公民养成文明行为习惯。
-/

/- 精神文明建设工作机构教育职责。市、县（市、区）精神文明建设工作机构应会同有关部门开展社会主义核心价值观教育和公民道德教育，并引导公民养成文明行为习惯。 -/
def article32Education (jointWork coreValues publicMorality guidance : Bool) : Bool :=
  jointWork && coreValues && publicMorality && guidance

theorem article32_joint_education (coreValues publicMorality guidance : Bool) :
    article32Education false coreValues publicMorality guidance = false := by
  cases coreValues <;> cases publicMorality <;> cases guidance <;> decide

example : article32Education true true true true = true := by decide
example : article32Education true true false true = false := by decide

/- 原文
第四十一条　市、县（市、区）人民政府应当建立不文明行为综合整治工作机制，对不文明行为进行协调查处、联合执法。
-/

/- 市、县（市、区）人民政府综合整治职责。市、县（市、区）人民政府应当建立不文明行为综合整治工作机制，并进行协调查处和联合执法。 -/
def article41Work (mechanism coordinatedHandling jointEnforcement : Bool) : Bool :=
  mechanism && coordinatedHandling && jointEnforcement

theorem article41_joint_enforcement (mechanism coordinatedHandling : Bool) :
    article41Work mechanism coordinatedHandling false = false := by
  simp [article41Work]

example : article41Work true true true = true := by decide
example : article41Work false true true = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市文明行为促进条例»
