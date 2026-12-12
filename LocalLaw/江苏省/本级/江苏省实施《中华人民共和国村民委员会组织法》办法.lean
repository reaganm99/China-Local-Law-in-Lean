import Std

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-05-27
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国村民委员会组织法》办法»

/- 原文
第十四条　村可以设立村民代表会议。村民代表会议由村民代表、村民委员会成员组成。村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。
村民代表会议经村民会议授权，行使本办法第十二条第二款除第二项、第三项规定以外的职权，讨论决定本办法第十三条第一款规定的事项。
村民会议授权村民代表会议行使的职权和讨论决定的事项，可以在村民自治章程或者村民会议决定中明确。
-/

/- 村民代表会议的组成人员比例。村民代表至少占组成人员的五分之四，妇女村民代表至少占组成人员的三分之一。 -/
def representativeMeetingRatios (total representatives womenRepresentatives : Nat) : Prop :=
  0 < total ∧ 4 * total ≤ 5 * representatives ∧ total ≤ 3 * womenRepresentatives

theorem womenBelowThresholdFailsComposition (total representatives womenRepresentatives : Nat)
    (below : 3 * womenRepresentatives < total) :
    ¬ representativeMeetingRatios total representatives womenRepresentatives :=
  fun ratios => (Nat.not_le_of_lt below) ratios.2.2

example : representativeMeetingRatios 15 12 5 := by
  unfold representativeMeetingRatios
  decide
example : ¬ representativeMeetingRatios 15 12 4 := by
  unfold representativeMeetingRatios
  decide

/- 原文
第十八条　村民委员会可以根据本村的规模、村民的居住状况、集体土地所有权关系等分设若干村民小组。
村民小组的设立、撤销、范围调整，由村民委员会提出，经村民会议或者村民代表会议讨论同意，报乡镇人民政府和县（市、区）基层群众自治指导监督部门、民政部门备案。村民小组的撤销、范围调整，应当先经相关村民小组会议讨论同意。
-/

/- 村民小组的设立、撤销或范围调整。由村民委员会提出，经村民会议或村民代表会议同意并报三类机关备案；撤销或范围调整还须事先经相关村民小组会议同意。 -/
def groupChangeProcedure (removingOrAdjusting proposed villageConsent representativeConsent
    townshipFiled supervisionFiled civilAffairsFiled priorGroupConsent : Bool) : Prop :=
  proposed = true ∧ (villageConsent = true ∨ representativeConsent = true) ∧
    townshipFiled = true ∧ supervisionFiled = true ∧ civilAffairsFiled = true ∧
    (removingOrAdjusting = false ∨ priorGroupConsent = true)

theorem removalOrAdjustmentRequiresPriorConsent
    (proposed villageConsent representativeConsent townshipFiled supervisionFiled
      civilAffairsFiled priorGroupConsent : Bool)
    (procedure : groupChangeProcedure true proposed villageConsent representativeConsent
      townshipFiled supervisionFiled civilAffairsFiled priorGroupConsent) :
    priorGroupConsent = true := by
  rcases procedure.2.2.2.2.2 with impossible | consent
  · cases impossible
  · exact consent

example : groupChangeProcedure false true false true true true true false := by
  unfold groupChangeProcedure
  decide
example : ¬ groupChangeProcedure true true false true true true true false := by
  unfold groupChangeProcedure
  decide

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国村民委员会组织法》办法»
