import Std

/- 《杭州市大型群众性活动安全管理规定》
杭州市人民代表大会常务委员会 · 索引公布日 2022-04-06，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市大型群众性活动安全管理规定»

/- 原文
第十三条　承办者提前或者延后举办大型群众性活动的，应当分别在实际举办时间或者原定举办时间的五日前向作出许可决定的公安机关申请变更；承办者取消举办大型群众性活动的，应当在原定举办时间的三日前书面告知作出许可决定的公安机关，并交回安全许可证件；但是因情况紧急，承办者临时申请提前、延后或者取消的除外。
承办者提前、延后或者取消举办已向社会公布的大型群众性活动的，应当分别在实际举办时间或者原定举办时间之前，及时通过媒体向社会公告，并做好善后工作。
承办者变更大型群众性活动地点、内容以及扩大举办规模的，应当依照本规定重新申请安全许可。
承办者不得将大型群众性活动安全许可转让或者变相转让他人。
-/

/- 第一款普通变更或取消的手续期限。非紧急情形下，提前以实际举办日为基准，延后以原定举办日为基准，取消以原定举办日为基准；本模型只计算五日或三日的期限条件 -/
inductive ScheduleChange where
  | earlier | later | cancel

def ordinaryTimingMet (change : ScheduleChange) (filing actual original : Nat) : Prop :=
  match change with
  | .earlier => filing + 5 ≤ actual
  | .later => filing + 5 ≤ original
  | .cancel => filing + 3 ≤ original

theorem cancel_at_three_days (filing : Nat) :
    ordinaryTimingMet .cancel filing filing (filing + 3) :=
  Nat.le_refl _

example : ordinaryTimingMet .earlier 5 10 12 := by
  unfold ordinaryTimingMet
  decide

example : ¬ ordinaryTimingMet .later 6 15 10 := by
  unfold ordinaryTimingMet
  decide

/- 原文
第十五条　作出准予许可决定所依据的客观情况发生重大变化的，公安机关可以依法变更或者撤回大型群众性活动安全许可，并及时通知承办者以及与大型群众性活动安全管理有关的管理部门、消防救援机构。
-/

/- 变更或撤回许可后的通知对象。在条文规定的情形中，公安机关变更或撤回许可后，应及时通知承办者、有关管理部门及消防救援机构 -/
def timelyNoticesComplete (organizer departments fireRescue : Bool) : Bool :=
  organizer && departments && fireRescue

theorem all_notice_recipients_required (organizer departments fireRescue : Bool)
    (h : timelyNoticesComplete organizer departments fireRescue = true) :
    organizer = true ∧ departments = true ∧ fireRescue = true := by
  cases organizer <;> cases departments <;> cases fireRescue <;>
    simp_all [timelyNoticesComplete]

example : timelyNoticesComplete true true true = true := rfl
example : timelyNoticesComplete true true false = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市大型群众性活动安全管理规定»


/- 《杭州市大型群众性活动安全管理规定》
杭州市人民代表大会常务委员会 · 索引公布日 2022-04-06，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市大型群众性活动安全管理规定».Extra19

/- 原文
第十九条　公安机关根据公共安全的需要，可以对活动场所等组织防爆安全检查。
-/

/- 公共安全需要下的检查权限。公共安全有需要时公安机关可组织条示活动场所安全检查 -/
def eventSafetyInspectionAuthority (publicSecurityAgency publicSafetyNeed eventVenue : Bool) : Bool :=
  publicSecurityAgency && publicSafetyNeed && eventVenue

theorem eventSafetyInspectionAuthorityBoundary :
    eventSafetyInspectionAuthority true true true = true ∧ eventSafetyInspectionAuthority true true false = false := by decide

example : eventSafetyInspectionAuthority true true true = true := by decide
example : eventSafetyInspectionAuthority true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市大型群众性活动安全管理规定».Extra19
