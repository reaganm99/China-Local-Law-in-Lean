import Std

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 1998-08-06，施行日 1998-10-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国矿山安全法》办法»

/- 原文
第三十二条　矿山企业应当从维简费或当年固定资产更新和技术改造资金中，提取不低于２０％的矿山安全技术措施费用，用于预防矿山事故、职业危害、职工安全培训和改善矿山安全生产条件。
-/

/- 矿山安全技术措施费用最低提取比例。以所选法定资金来源为基数，提取金额不得低于百分之二十，以同一货币单位比较。 -/
def minimumReserveMet (fund reserve : Nat) : Prop :=
  fund ≤ 5 * reserve

theorem belowMinimumReserveFails (fund reserve : Nat)
    (h : 5 * reserve < fund) : ¬ minimumReserveMet fund reserve :=
  Nat.not_le_of_gt h

example : minimumReserveMet 100 20 := by
  unfold minimumReserveMet
  decide

example : ¬ minimumReserveMet 101 20 := by
  unfold minimumReserveMet
  decide

/- 原文
第四十六条　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
当事人逾期不申请复议也不向人民法院起诉、又不履行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行。
-/

/- 行政处罚决定的法院强制执行申请条件。当事人逾期既不申请行政复议也不起诉且不履行处罚决定时，作出处罚决定的机关可以申请人民法院强制执行。 -/
def enforcementRequestConditions
    (deadlinePassed filedReview filedSuit complied : Bool) : Prop :=
  deadlinePassed = true ∧ filedReview = false ∧ filedSuit = false ∧ complied = false

theorem timelySuitPrecludesEnforcementRequest (expired review complied : Bool) :
    ¬ enforcementRequestConditions expired review true complied := by
  intro h
  have suit : true = false := h.2.2.1
  cases suit

example : enforcementRequestConditions true false false false := by
  unfold enforcementRequestConditions
  decide

example : ¬ enforcementRequestConditions false false false false := by
  unfold enforcementRequestConditions
  decide

example : ¬ enforcementRequestConditions true false true false := by
  unfold enforcementRequestConditions
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国矿山安全法》办法»
