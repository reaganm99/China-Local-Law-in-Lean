import Std

/- 《呼伦贝尔市文明祭祀条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2024-08-05，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市文明祭祀条例»

/- 原文
第十条　国家公职人员、社会公众人物等应当带头文明、绿色、低碳祭祀，加强对亲属、朋友和周围群众的教育引导，及时劝阻不文明祭祀行为。
-/

/- 带头祭祀与教育劝阻义务。国家公职人员、社会公众人物等应当带头文明、绿色、低碳祭祀，教育引导亲属、朋友和周围群众，及时劝阻不文明祭祀行为。 -/
def fulfillsCeremonyDuties
    (leadsByExample educatesOthers encountersUncivilConduct timelyDiscouragement : Bool) : Bool :=
  leadsByExample && (educatesOthers && (!encountersUncivilConduct || timelyDiscouragement))

theorem uncivilConductRequiresTimelyDiscouragement (leads educates discourages : Bool) :
    fulfillsCeremonyDuties leads educates true discourages = true ↔
      leads = true ∧ educates = true ∧ discourages = true := by
  simp [fulfillsCeremonyDuties, Bool.and_eq_true]

example : fulfillsCeremonyDuties true true true true = true := rfl
example : fulfillsCeremonyDuties true true true false = false := rfl
example : fulfillsCeremonyDuties true true false false = true := rfl

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市文明祭祀条例»
