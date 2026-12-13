import Std

/- 《大连市引水供水工程设施保护条例》
大连市人民代表大会常务委员会 · 索引公布日 2022-06-09，施行日 2022-06-09
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市引水供水工程设施保护条例»

/- 原文
第十五条　违反本条例规定，造成经济损失的，应当赔偿损失；构成治安管理处罚的，由公安机关依法给予处罚；触犯刑律的，依法追究刑事责任。
-/

/- 第十五条经济损失赔偿分句。违反条例且造成经济损失时负有赔偿义务 -/
def MustCompensateEconomicLoss (violatedOrdinance causedEconomicLoss : Prop) : Prop :=
  violatedOrdinance ∧ causedEconomicLoss

theorem noCompensationWithoutEconomicLoss {violatedOrdinance causedEconomicLoss : Prop}
    (h : ¬ causedEconomicLoss) :
    ¬ MustCompensateEconomicLoss violatedOrdinance causedEconomicLoss :=
  fun duty => h duty.2

example : MustCompensateEconomicLoss True True := by
  unfold MustCompensateEconomicLoss
  decide

example : ¬ MustCompensateEconomicLoss True False := by
  unfold MustCompensateEconomicLoss
  decide

/- 原文
第十六条　当事人对行政处罚不服的，可依法申请行政复议或向人民法院提起行政诉讼。当事人逾期不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
-/

/- 第十六条逾期不履行的申请程序。逾期不履行处罚决定时，由作出处罚决定的机关向人民法院申请强制执行 -/
def MustApplyForEnforcement (authorityIssuedDecision deadlinePassed unperformed : Prop) : Prop :=
  authorityIssuedDecision ∧ deadlinePassed ∧ unperformed

theorem enforcementRequiresIssuingAuthority {issued overdue unperformed : Prop}
    (h : MustApplyForEnforcement issued overdue unperformed) : issued ∧ overdue :=
  ⟨h.1, h.2.1⟩

example : MustApplyForEnforcement True True True := by
  unfold MustApplyForEnforcement
  decide

example : ¬ MustApplyForEnforcement True False True := by
  unfold MustApplyForEnforcement
  decide

end LocalLaw.«辽宁省».«大连市».«大连市引水供水工程设施保护条例»


/- 《大连市引水供水工程设施保护条例》
大连市人民代表大会常务委员会 · 索引公布日 2022-06-09，施行日 2022-06-09
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市引水供水工程设施保护条例».Extra8

/- 原文
第八条　在引水供水工程设施保护范围内严禁爆破。保护范围外150米以内实施爆破的，须向引水供水工程设施主管部门申报，经批准后方可实施。
-/

/- 保护范围内爆破禁令。引水供水工程设施保护范围内严禁爆破 -/
def workWithinProtectionZoneProhibited (insideStatutoryProtectionZone classifiedAsBlasting : Bool) : Bool :=
  insideStatutoryProtectionZone && classifiedAsBlasting

theorem workWithinProtectionZoneProhibitedBoundary :
    workWithinProtectionZoneProhibited true true = true ∧ workWithinProtectionZoneProhibited true false = false := by decide

example : workWithinProtectionZoneProhibited true true = true := by decide
example : workWithinProtectionZoneProhibited true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市引水供水工程设施保护条例».Extra8
