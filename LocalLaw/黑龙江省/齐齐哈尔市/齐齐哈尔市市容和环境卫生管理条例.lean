import Std

/- 《齐齐哈尔市市容和环境卫生管理条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2022-08-30，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市市容和环境卫生管理条例»

/- 原文
第二十三条　道路维修与养护，供水、排水、供电、供热、供气、通信等管线工程建设、维护、清疏，以及更换各类公共设施等可能产生废弃物的，施工单位应当在施工前向市容环境卫生行政主管部门备案，施工后应当及时清理，恢复场地原貌，不得乱堆乱放。
-/

/- 可能产生废弃物的本条所列市政施工。施工单位在施工前向指定主管部门备案，并在施工后及时清理、恢复原貌，不得乱堆乱放。 -/
def municipalWorksCompliant
    (coveredWork mayProduceWaste filedWithAuthorityBeforeWork promptlyClearedAfterWork
     restoredSite noRandomDumping : Bool) : Prop :=
  coveredWork = true → mayProduceWaste = true →
    filedWithAuthorityBeforeWork = true ∧ promptlyClearedAfterWork = true ∧
      restoredSite = true ∧ noRandomDumping = true

theorem coveredWorksMustRestoreSite (filed cleared noDumping : Bool) :
    ¬ municipalWorksCompliant true true filed cleared false noDumping := by
  intro compliant
  exact Bool.noConfusion (compliant rfl rfl).2.2.1

example : municipalWorksCompliant true true true true true true := by
  unfold municipalWorksCompliant
  decide

example : ¬ municipalWorksCompliant true true false true true true := by
  unfold municipalWorksCompliant
  decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市市容和环境卫生管理条例»


/- 《齐齐哈尔市市容和环境卫生管理条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2022-08-30，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市市容和环境卫生管理条例».Extra3

/- 原文
第三条　本市市容和环境卫生工作，实行统一领导、分级负责、公众参与、社会监督、绿色安全的原则。
-/

/- 市容和环境卫生工作原则。实行统一领导、分级负责、公众参与、社会监督、绿色安全。 -/
def sanitationPrinciples (unifiedLeadership tieredResponsibility publicParticipation socialOversight greenSafety : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && publicParticipation && socialOversight && greenSafety

theorem sanitationPrinciplesTogether (unifiedLeadership tieredResponsibility publicParticipation socialOversight greenSafety : Bool) :
    sanitationPrinciples unifiedLeadership tieredResponsibility publicParticipation socialOversight greenSafety = true ↔ unifiedLeadership = true ∧ tieredResponsibility = true ∧ publicParticipation = true ∧ socialOversight = true ∧ greenSafety = true := by
  simp [sanitationPrinciples, Bool.and_eq_true, and_assoc]

example : sanitationPrinciples true true true true true = true := by decide
example : sanitationPrinciples true true true true false = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市市容和环境卫生管理条例».Extra3
