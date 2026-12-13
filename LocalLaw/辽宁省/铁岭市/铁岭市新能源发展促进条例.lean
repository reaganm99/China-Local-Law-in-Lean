import Std

/- 《铁岭市新能源发展促进条例》
铁岭市人民代表大会常务委员会 · 索引公布日 2026-02-03，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
-/

namespace LocalLaw.«辽宁省».«铁岭市».«铁岭市新能源发展促进条例»

/- 原文
第二十九条　市、县（市、区）发展改革、自然资源和生态环境等部门应当在各自职责范围内，依法对新能源项目的工程建设、生态环境保护和安全生产以及土地复垦、植被恢复等工作实施监管，加强监管协同，提升监管效能，及时查处违法行为。
-/

/- 新能源项目行政监管。市、县（市、区）有关部门依法在各自职责范围内监管新能源项目的列举事项，同时加强监管协同并及时查处违法行为。 -/
inductive SupervisionMatter where
  | construction
  | environmentalProtection
  | workplaceSafety
  | landReclamation
  | vegetationRestoration

def meetsProjectSupervision (withinDuty supervisedLawfully coordinated violation
    handledTimely : SupervisionMatter → Bool) : Prop :=
  ∀ matter, withinDuty matter = true →
    supervisedLawfully matter = true ∧ coordinated matter = true ∧
      (violation matter = true → handledTimely matter = true)

theorem violationRequiresTimelyHandling
    (withinDuty supervisedLawfully coordinated violation handledTimely :
      SupervisionMatter → Bool)
    (matter : SupervisionMatter)
    (h : meetsProjectSupervision withinDuty supervisedLawfully coordinated violation handledTimely)
    (assigned : withinDuty matter = true) (found : violation matter = true) :
    handledTimely matter = true :=
  (h matter assigned).2.2 found

example : meetsProjectSupervision (fun _ => true) (fun _ => true) (fun _ => true)
    (fun _ => true) (fun _ => true) :=
  fun _ _ => ⟨rfl, rfl, fun _ => rfl⟩

example : ¬ meetsProjectSupervision (fun _ => true) (fun _ => true) (fun _ => true)
    (fun _ => true) (fun _ => false) := by
  intro supervision
  cases violationRequiresTimelyHandling _ _ _ _ _ .landReclamation supervision rfl rfl

end LocalLaw.«辽宁省».«铁岭市».«铁岭市新能源发展促进条例»
