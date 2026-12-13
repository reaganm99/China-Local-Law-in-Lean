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


/- 《天津市蓄滞洪区管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2010-09-25，施行日 2010-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
-/

namespace LocalLaw.«天津市».«本级».«天津市蓄滞洪区管理条例».Extra16

/- 原文
第十六条　蓄滞洪区围堤的管理范围是从围堤内、外坡脚各向外延伸三十米；保护范围是从管理范围外沿各向外延伸三十米。
围堤管理范围内禁止采砂、取土、弃置砂石、爆破、打井、钻探、挖筑鱼塘、存放物料、建房、开采地下资源、考古发掘。
围堤保护范围内禁止采砂、取土、爆破、打井、钻探、挖筑鱼塘。
-/

/- 围堤管理及保护范围的不同禁令。两区域共有禁止类别，部分活动仅在管理范围内禁止 -/
def floodStorageDikeActivityBan (listedBothZonesActivity managementArea protectionArea managementOnlyProhibitedActivity : Bool) : Bool :=
  (listedBothZonesActivity && (managementArea || protectionArea)) || (managementOnlyProhibitedActivity && managementArea)

theorem floodStorageDikeActivityBanBoundary :
    floodStorageDikeActivityBan true true true true = true ∧ floodStorageDikeActivityBan true false false true = false := by decide

example : floodStorageDikeActivityBan true true true true = true := by decide
example : floodStorageDikeActivityBan true false false true = false := by decide

end LocalLaw.«天津市».«本级».«天津市蓄滞洪区管理条例».Extra16
