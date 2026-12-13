import Std

/- 《郴州市城市市容环境卫生管理条例》
郴州市人民代表大会常务委员会 · 索引公布日 2026-10-23，施行日 2026-10-23
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
-/

namespace LocalLaw.«湖南省».«郴州市».«郴州市城市市容环境卫生管理条例»

/- 原文
第三条　市容环境卫生管理工作坚持统一领导、分级负责、属地管理、公众参与、社会监督的原则。
-/

/- 市容环境卫生管理原则。市容环境卫生管理坚持统一领导、分级负责、属地管理、公众参与和社会监督。 -/
def principles3 (unified tiered territorial publicParticipation oversight : Bool) : Bool :=
  unified && tiered && territorial && publicParticipation && oversight

theorem principles_require_participation (u t l o : Bool) : principles3 u t l false o = false := by
  simp [principles3]

example : principles3 true true true true true = true := by decide
example : principles3 true true true false true = false := by decide

/- 原文
第三十三条　公民不得有下列影响公共环境卫生的行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟头、槟榔渣、口香糖、塑料袋、包装物等废弃物；
（二）乱倒油渍、污水；
（三）乱扔动物尸体；
（四）在禁止区域燃放烟花爆竹；
（五）驾驶或者乘坐机动车时，向车外抛撒物品；
（六）其他影响公共环境卫生的行为。
-/

/- 驾驶或乘车时向车外抛撒物品。驾驶或乘坐机动车时向车外抛撒物品属于禁止的行为。 -/
def throwing33 (driving riding throwsOutside : Bool) : Bool :=
  (driving || riding) && throwsOutside

theorem throwing_applies_to_passenger (driving : Bool) : throwing33 driving true true = true := by
  cases driving <;> decide

example : throwing33 false true true = true := by decide
example : throwing33 true false false = false := by decide

end LocalLaw.«湖南省».«郴州市».«郴州市城市市容环境卫生管理条例»
