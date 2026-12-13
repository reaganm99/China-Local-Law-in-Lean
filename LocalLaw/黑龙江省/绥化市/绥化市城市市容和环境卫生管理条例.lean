import Std

/- 《绥化市城市市容和环境卫生管理条例》
绥化市人民代表大会常务委员会 · 索引公布日 2019-12-25，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市城市市容和环境卫生管理条例»

/- 原文
第三十三条　从事运输建筑垃圾的车辆所有权人应当到市容环境主管部门办理建筑垃圾准运证，并按照市容环境主管部门指定的时间、路线运送到指定的场地倾倒。
-/

/- 建筑垃圾运输车辆所有权人。从事建筑垃圾运输的车辆所有权人应办理建筑垃圾准运证，并按主管部门指定的时间、路线运送到指定场地倾倒。 -/
def constructionWasteTransportCompliance
    (hasPermit designatedTime designatedRoute designatedDisposalSite : Bool) : Bool :=
  hasPermit && designatedTime && designatedRoute && designatedDisposalSite

theorem authorized_transport_requires_designated_disposal_site (designatedSite : Bool) :
    constructionWasteTransportCompliance true true true designatedSite = designatedSite := rfl

example : constructionWasteTransportCompliance true true true true = true := rfl
example : constructionWasteTransportCompliance true true true false = false := rfl

/- 原文
第四十条　市容环境主管部门或者其他有关行政管理部门查处违法行为时无法确定当事人的，可以在公共媒体或者违法违规行为发生地显著位置发布公告，督促当事人依法接受处理，公告十五日后仍未清理的，由市容环境主管部门或者其他有关行政管理部门依法作出清理或者拆除决定。
市容环境主管部门或者其他有关行政管理部门可以将行政执法文书张贴在违法行为发生地显著位置，予以公告送达，同时应当采取拍照、录像等方式记录张贴过程。
-/

/- 查处违法行为无法确定当事人时的清理或拆除决定。无法确定当事人而依法公告的，公告满十五日仍未清理时，由有关主管部门依法作出清理或拆除决定。 -/
def cleanupDecisionTriggered
    (partyUnidentified lawfulNotice stillUncleared : Bool) (completedDays : Nat) : Prop :=
  partyUnidentified = true ∧ lawfulNotice = true ∧ stillUncleared = true ∧
    15 ≤ completedDays

theorem decision_requires_fifteen_days_after_notice
    {partyUnidentified lawfulNotice stillUncleared : Bool} {completedDays : Nat}
    (triggered : cleanupDecisionTriggered partyUnidentified lawfulNotice stillUncleared completedDays) :
    15 ≤ completedDays :=
  triggered.2.2.2

example : cleanupDecisionTriggered true true true 15 := by
  unfold cleanupDecisionTriggered
  decide

example : ¬ cleanupDecisionTriggered true true true 14 := by
  unfold cleanupDecisionTriggered
  decide

end LocalLaw.«黑龙江省».«绥化市».«绥化市城市市容和环境卫生管理条例»
