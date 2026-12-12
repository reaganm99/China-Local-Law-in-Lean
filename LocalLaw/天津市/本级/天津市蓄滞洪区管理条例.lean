import Std

/- 《天津市蓄滞洪区管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2010-09-25，施行日 2010-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
-/

namespace LocalLaw.«天津市».«天津市蓄滞洪区管理条例»

/- 原文
第二十七条　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。当事人逾期不申请复议，也不起诉，又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
-/

/- 逾期后向人民法院申请强制执行。处罚决定涉及的有关期限均已届满，当事人未申请复议、未起诉且未履行时，由作出决定的机关申请强制执行 -/
def mustApplyForJudicialEnforcement (deadlinesExpired reviewRequested sued performed : Bool) : Bool :=
  deadlinesExpired && !(reviewRequested || sued || performed)

theorem performancePrecludesApplication (deadlinesExpired reviewRequested sued : Bool) :
    mustApplyForJudicialEnforcement deadlinesExpired reviewRequested sued true = false := by
  simp [mustApplyForJudicialEnforcement]

example : mustApplyForJudicialEnforcement true false false false = true := by decide
example : mustApplyForJudicialEnforcement true true false false = false := by decide
example : mustApplyForJudicialEnforcement false false false false = false := by decide

end LocalLaw.«天津市».«天津市蓄滞洪区管理条例»
