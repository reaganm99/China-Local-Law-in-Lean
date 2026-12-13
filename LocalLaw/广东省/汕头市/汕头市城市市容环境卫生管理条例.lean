import Std

/- 《汕头市城市市容环境卫生管理条例》
汕头市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市城市市容环境卫生管理条例»

/- 原文
第三条　城市市容环境卫生管理工作遵循统一领导、属地管理、分级负责、部门协调、公众参与、社会监督的原则，实行科学化、规范化、精细化的管理。
-/

/- 市容环卫管理原则。管理应同时遵循六项原则，并实行科学化、规范化、精细化管理。 -/
def sanitationManagement (unified territorial tiered coordinated participation oversight
    scientific standardized refined : Bool) : Bool :=
  unified && territorial && tiered && coordinated && participation && oversight &&
    scientific && standardized && refined

theorem socialOversightRequired (u t l c p s n r : Bool) :
    sanitationManagement u t l c p false s n r = false := by
  simp [sanitationManagement]

example : sanitationManagement true true true true true true true true true = true := rfl
example : sanitationManagement true true true true true true true false true = false := rfl

end LocalLaw.«广东省».«汕头市».«汕头市城市市容环境卫生管理条例»
