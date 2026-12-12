import Std

/- 《温州市青年发展促进条例》
温州市人民代表大会常务委员会 · 索引公布日 2025-04-07，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
-/

namespace LocalLaw.«浙江省».«温州市».«温州市青年发展促进条例»

/- 原文
第六条　市级共产主义青年团委员会应当会同市有关部门和单位依托一体化智能化公共数据平台，运用数字化手段创新青年发展工作方式方法和服务应用场景，推进青年发展相关数据归集、共享和利用，为青年及时精准推送政策信息，推动惠青政策兑现及时、政务服务便捷、诉求办理高效，实现多跨协同、综合集成，提高服务青年发展的质量和效率。
-/

/- 数字化青年服务。联合市有关部门和单位，依托指定公共数据平台，推进相关数据归集、共享、利用 -/
def youthDataWork (jointWork publicPlatform collection sharing use : Bool) : Bool :=
  jointWork && publicPlatform && collection && sharing && use

theorem youthDataWorkIncludesSharing (jointWork publicPlatform collection use : Bool) :
    youthDataWork jointWork publicPlatform collection false use = false := by
  cases jointWork <;> cases publicPlatform <;> cases collection <;> cases use <;> rfl

example : youthDataWork true true true true true = true := by decide
example : youthDataWork true false true true true = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市青年发展促进条例»
