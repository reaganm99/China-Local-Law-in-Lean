import Std

/- 《成都市消防条例》
成都市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-11-09
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
-/

namespace LocalLaw.«四川省».«成都市».«成都市消防条例»

/- 原文
第三条　消防工作贯彻预防为主、防消结合的方针，坚持人民至上、生命至上，按照政府统一领导、部门依法监管、单位全面负责、个人积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
-/

/- 第三条消防工作的组织原则。政府统一领导，部门依法监管，单位全面负责，个人积极参与 -/
def fireOrganization (unifiedLeadership lawfulOversight unitResponsibility personalParticipation : Bool) : Bool :=
  unifiedLeadership && lawfulOversight && unitResponsibility && personalParticipation

theorem fireOrganization_requiresLawfulOversight (leadership units persons : Bool) :
    fireOrganization leadership false units persons = false := by
  cases leadership <;> rfl

example : fireOrganization true true true true = true := by decide
example : fireOrganization true false true true = false := by decide

end LocalLaw.«四川省».«成都市».«成都市消防条例»
