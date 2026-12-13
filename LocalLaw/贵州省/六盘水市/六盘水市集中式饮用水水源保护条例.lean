import Std

/- 《六盘水市集中式饮用水水源保护条例》
六盘水市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
-/

namespace LocalLaw.«贵州省».«六盘水市».«六盘水市集中式饮用水水源保护条例»

/- 原文
第十八条　集中式饮用水水源保护区内的建设项目、设施、场所、建（构）筑物和排污口等，依法应当搬迁、拆除或者关闭的，由属地人民政府组织有关部门实施，对生态安全造成影响的，应当实施生态修复。
-/

/- 集中式饮用水水源保护区内依法应搬迁、拆除或关闭的对象。属地人民政府负责组织有关部门实施，造成生态安全影响时还应实施生态修复。 -/
def localGovernmentOrganizes (inProtectionZone actionRequiredByLaw : Bool) : Bool :=
  inProtectionZone && actionRequiredByLaw

def restorationRequired (inProtectionZone actionRequiredByLaw ecologicalImpact : Bool) : Bool :=
  localGovernmentOrganizes inProtectionZone actionRequiredByLaw && ecologicalImpact

theorem restorationRequiresCoveredAction (zone action impact : Bool)
    (h : restorationRequired zone action impact = true) : localGovernmentOrganizes zone action = true := by
  simp [restorationRequired, Bool.and_eq_true] at h
  exact h.1

example : restorationRequired true true true = true := by decide
example : restorationRequired true true false = false := by decide

end LocalLaw.«贵州省».«六盘水市».«六盘水市集中式饮用水水源保护条例»
