import Std

/- 《驻马店市城市市容和环境卫生管理条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市城市市容和环境卫生管理条例»

/- 原文
第三条　市容环境卫生管理工作坚持统一领导、分级负责，属地管理、责任区划，公众参与、社会监督的原则。
-/

/- 市容环境卫生管理原则。核对统一领导、分级负责、属地管理、责任区划、公众参与和社会监督。 -/
def reflectsPrinciples (lead responsibility territorial districts participation oversight : Bool) :
    Bool :=
  oversight && lead && responsibility && territorial && districts && participation

theorem principles_require_social_oversight (lead responsibility territorial districts publicInput :
    Bool) : reflectsPrinciples lead responsibility territorial districts publicInput false = false :=
  rfl

example : reflectsPrinciples true true true true true true = true := rfl
example : reflectsPrinciples true true true false true true = false := rfl

end LocalLaw.«河南省».«驻马店市».«驻马店市城市市容和环境卫生管理条例»
