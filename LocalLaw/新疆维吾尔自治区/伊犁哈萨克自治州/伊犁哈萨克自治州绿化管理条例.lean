import Std

/- 《伊犁哈萨克自治州绿化管理条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2020-06-19，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州绿化管理条例»

/- 原文
第十六条　建设工程附属绿化工程应当与主体工程同时规划、同时设计，并按照批准的设计方案建设。
附属绿化工程竣工后，建设单位应当按照规定的养护期进行养护，养护期满后向绿化养护管理责任单位办理移交手续。
-/

/- 第十六条附属绿化工程建设与移交。同时规划、同时设计及按批准方案建设分别检查；竣工之后检查规定养护是否完成，养护期满后检查是否移交给责任单位。 -/
def ancillaryGreeningRequirements
    (plannedTogether designedTogether builtAsApproved completed prescribedMaintenance
      maintenancePeriodExpired handedOverToResponsibleUnit : Prop) : Prop :=
  plannedTogether ∧ designedTogether ∧ builtAsApproved ∧
    (completed → prescribedMaintenance ∧
      (maintenancePeriodExpired → handedOverToResponsibleUnit))

theorem handoverRequiredAfterMaintenancePeriod
    {planned designed approved completed maintained expired handedOver : Prop}
    (requirements :
      ancillaryGreeningRequirements planned designed approved completed maintained expired handedOver)
    (constructionCompleted : completed) (periodExpired : expired) : handedOver :=
  (requirements.2.2.2 constructionCompleted).2 periodExpired

example : ancillaryGreeningRequirements True True True True True False False := by
  unfold ancillaryGreeningRequirements
  decide

example : ¬ ancillaryGreeningRequirements True True True True True True False := by
  unfold ancillaryGreeningRequirements
  decide

/- 原文
第二十六条　因工程建设或者其他特殊原因确需临时使用城乡绿地的，应当依法办理临时用地手续。
临时用地单位和个人应当按照范围和期限用地。临时使用期满后，应当清理现场，限期恢复绿地。
-/

/- 第二十六条临时用地手续、使用范围和期限与期满恢复。工程建设或其他特殊原因确需临时使用城乡绿地时应依法办理临时用地手续，临时用地者应遵守范围与期限，并在期满后清理现场及限期恢复。 -/
def temporaryGreenspaceRequirements
    (necessaryForQualifyingReason usingTemporaryLand permitsProcessed withinScope withinTerm
      termExpired siteCleared restoredByDeadline : Prop) : Prop :=
  (necessaryForQualifyingReason → permitsProcessed) ∧
    (usingTemporaryLand → withinScope ∧ withinTerm ∧
      (termExpired → siteCleared ∧ restoredByDeadline))

theorem expirationRequiresCleanupAndRestoration
    {necessary usingLand permits scope term expired cleared restored : Prop}
    (requirements :
      temporaryGreenspaceRequirements necessary usingLand permits scope term expired cleared restored)
    (temporaryUser : usingLand) (periodExpired : expired) : cleared ∧ restored :=
  (requirements.2 temporaryUser).2.2 periodExpired

example : temporaryGreenspaceRequirements True True True True True False False False := by
  unfold temporaryGreenspaceRequirements
  decide

example : ¬ temporaryGreenspaceRequirements True True True True True True True False := by
  unfold temporaryGreenspaceRequirements
  decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州绿化管理条例»


/- 《伊犁哈萨克自治州绿化管理条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2020-06-19，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州绿化管理条例».Extra25

/- 原文
第二十五条　村民在房前屋后种植的林木归其所有，林木的采伐不需办理相关批准手续。
-/

/- 房前屋后林木权属与采伐。村民在房前屋后种植的林木归其所有，采伐不需办理相关批准手续。模型只认定本条覆盖的林木。 -/
structure HomeTreeEntitlements (Person : Type) where
  owner : Person
  fellingApprovalRequired : Bool
  deriving DecidableEq
def villageHomeTreeRights {Person : Type} (planter : Person)
    (planterIsVillager frontOrBackOfHome : Bool) : Option (HomeTreeEntitlements Person) :=
  if planterIsVillager && frontOrBackOfHome then some ⟨planter, false⟩ else none
theorem villageHomeTreeRightsIff {Person : Type} (planter : Person)
    (planterIsVillager frontOrBackOfHome : Bool) :
    villageHomeTreeRights planter planterIsVillager frontOrBackOfHome = some ⟨planter, false⟩ ↔
      planterIsVillager = true ∧ frontOrBackOfHome = true := by
  cases planterIsVillager <;> cases frontOrBackOfHome <;> simp [villageHomeTreeRights]
example : villageHomeTreeRights "村民甲" true true = some ⟨"村民甲", false⟩ := by decide
example : villageHomeTreeRights "村民甲" true false = none := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州绿化管理条例».Extra25
