import Std

/- 《大连市技术市场条例》
大连市人民代表大会常务委员会 · 索引公布日 2022-06-09，施行日 2022-06-09
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市技术市场条例»

/- 原文
第二十六条　行政机关实施行政处罚，应依照法定程序下达行政处罚决定书。实施罚款处罚，应使用财政部门统一制发的专用票据。罚款及没收的违法所得全部上缴国库。
-/

/- 第二十六条行政处罚决定书、专用票据和上缴要求。行政机关依法定程序下达处罚决定书，罚款增加使用统一专用票据及罚款全额上缴的要求，没收违法所得时另须全额上缴违法所得 -/
structure PenaltyProcedure where
  decisionIssuedByLegalProcedure : Bool
  imposesFine : Bool
  usesFinanceReceipt : Bool
  allFineRemittedToTreasury : Bool
  confiscatesIllegalGains : Bool
  allGainsRemittedToTreasury : Bool

def satisfiesPenaltyProcedure (procedure : PenaltyProcedure) : Bool :=
  procedure.decisionIssuedByLegalProcedure &&
    (!procedure.imposesFine || (procedure.usesFinanceReceipt && procedure.allFineRemittedToTreasury)) &&
    (!procedure.confiscatesIllegalGains || procedure.allGainsRemittedToTreasury)

theorem fineWithConfiscationRequiresAllSteps (procedure : PenaltyProcedure)
    (fine : procedure.imposesFine = true)
    (confiscation : procedure.confiscatesIllegalGains = true) :
    satisfiesPenaltyProcedure procedure = true ↔
      (procedure.decisionIssuedByLegalProcedure = true ∧
        (procedure.usesFinanceReceipt = true ∧ procedure.allFineRemittedToTreasury = true)) ∧
      procedure.allGainsRemittedToTreasury = true := by
  simp [satisfiesPenaltyProcedure, fine, confiscation]

example : satisfiesPenaltyProcedure ⟨true, true, true, true, true, true⟩ = true := by decide
example : satisfiesPenaltyProcedure ⟨true, true, false, true, true, true⟩ = false := by decide
example : satisfiesPenaltyProcedure ⟨true, false, false, false, true, false⟩ = false := by decide
example : satisfiesPenaltyProcedure ⟨true, false, false, false, false, false⟩ = true := by decide

end LocalLaw.«辽宁省».«大连市».«大连市技术市场条例»


/- 《大连市技术市场条例》
大连市人民代表大会常务委员会 · 索引公布日 2022-06-09，施行日 2022-06-09
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市技术市场条例».Extra17

/- 原文
第十七条　在企事业单位统一组织下，科技人员以集体形式在工作时间从事"四技"活动的，对经认定登记的技术合同，可按合同项目纯收入的25％---40％提取酬金；在业余时间从事"四技"活动的，可按合同项目纯收入的70％---80％提取酬金；为亏损企业、乡镇企业、城镇集体企业、贫困地区开展"四技"活动的，可按合同项目纯收入的35％---50％提取酬金。科技人员个人在完成本职工作和不侵犯本单位经济、技术权益的前提下，从事业余"四技"活动，收入全部归己，其中使用单位资料、设备、材料的，由所在单位核收相应费用。科技人员从事上述"四技"活动的收入应依法纳税。
-/

/- 四技活动的酬金比率及个人业余收入。工作时间集体四技的已登记合同酬金为纯收入百分之二十五至四十，集体业余为七十至八十，为所列扶持对象为三十五至五十；符合条件的个人业余收入归个人并依法纳税 -/
inductive ActivityCompensationBand where
  | registeredGroupWorkTime | groupSpareTime | listedSupportedRecipient

def technicalActivityPercentageAllowed (band : ActivityCompensationBand) (percent : Nat) : Bool :=
  match band with
  | .registeredGroupWorkTime => decide (25 ≤ percent ∧ percent ≤ 40)
  | .groupSpareTime => decide (70 ≤ percent ∧ percent ≤ 80)
  | .listedSupportedRecipient => decide (35 ≤ percent ∧ percent ≤ 50)

def keepsPersonalAfterHoursIncome (completedJob protectsEmployerRights activityAfterHours : Bool) : Bool :=
  completedJob && protectsEmployerRights && activityAfterHours

theorem technicalActivityPayBands :
    technicalActivityPercentageAllowed .registeredGroupWorkTime 25 = true ∧
    technicalActivityPercentageAllowed .groupSpareTime 80 = true ∧
    technicalActivityPercentageAllowed .listedSupportedRecipient 51 = false := by decide

example : keepsPersonalAfterHoursIncome true true true = true := by decide
example : technicalActivityPercentageAllowed .registeredGroupWorkTime 41 = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市技术市场条例».Extra17
