import Std

/- 《丽水市城市养犬管理规定》
丽水市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市城市养犬管理规定»

/- 原文
第十三条　个人饲养犬只的，每一户籍且每一固定居住场所限养一只，并符合下列条件：
（一）具有完全民事行为能力；
（二）在本市有固定居住场所且独户居住；
（三）具有本市户籍或者居住证。
-/

/- 第十三条个人养犬条件。户籍及固定居住场所各限一只，同时要求完全民事行为能力、本市固定住所且独户居住，以及本市户籍或居住证 -/
def personalKeepingConditions (householdDogs residenceDogs : Nat)
    (fullCapacity localFixedHome separateHousehold localRegistration residencePermit : Bool) : Prop :=
  householdDogs ≤ 1 ∧ residenceDogs ≤ 1 ∧ fullCapacity = true ∧
    localFixedHome = true ∧ separateHousehold = true ∧
    (localRegistration = true ∨ residencePermit = true)

theorem anotherDogExceedsHouseholdLimit {existing residenceDogs : Nat}
    (alreadyOne : 1 ≤ existing)
    (fullCapacity localFixedHome separateHousehold localRegistration residencePermit : Bool) :
    ¬ personalKeepingConditions (existing + 1) residenceDogs
      fullCapacity localFixedHome separateHousehold localRegistration residencePermit := by
  intro qualified
  have limit := qualified.1
  omega

example : personalKeepingConditions 1 1 true true true false true := by
  unfold personalKeepingConditions
  decide

example : ¬ personalKeepingConditions 1 1 true true true false false := by
  unfold personalKeepingConditions
  decide

/- 原文
第二十七条　被收容的犬只，已经依法登记且能够联系到养犬人的，综合行政执法部门应当自犬只被收容之日起五日内通知养犬人在五日内认领；未经依法登记或者已经依法登记但无法联系到养犬人的，综合行政执法部门应当自犬只被收容之日起五日内通过养犬管理信息系统等平台发布犬只认领公告，告知五日内认领。养犬人认领犬只的，应当承担犬只在收容期间所发生的饲养、免疫、诊疗等费用；养犬人逾期不认领的，视作遗弃。
犬只收容留检场所应当建立犬只领养制度。流浪、被遗弃、因养犬人违反本规定被没收或者养犬人自愿送交的犬只，经检疫合格的，可以由符合本规定第十三条规定条件的个人领养；无人领养或者检疫不合格的，由综合行政执法部门按照有关规定处理。
-/

/- 第二十七条第一款首句的认领通知。已依法登记且可联系养犬人的，收容起五日内通知认领，否则五日内发布认领公告，两种方式均告知五日内认领 -/
def impoundmentNoticeConforms (registered contactable publicNotice : Bool)
    (daysSinceImpoundment statedClaimDays : Nat) : Prop :=
  publicNotice = !(registered && contactable) ∧
    daysSinceImpoundment ≤ 5 ∧ statedClaimDays = 5

theorem unreachableRegisteredKeeperNeedsTimelyPublicNotice {publicNotice : Bool}
    {elapsed claimDays : Nat}
    (conforms : impoundmentNoticeConforms true false publicNotice elapsed claimDays) :
    publicNotice = true ∧ elapsed ≤ 5 ∧ claimDays = 5 := by
  exact conforms

example : impoundmentNoticeConforms true false true 5 5 := by
  unfold impoundmentNoticeConforms
  decide

example : ¬ impoundmentNoticeConforms false true true 6 5 := by
  unfold impoundmentNoticeConforms
  decide

end LocalLaw.«浙江省».«丽水市».«丽水市城市养犬管理规定»


/- 《丽水市城市养犬管理规定》
丽水市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市城市养犬管理规定».Extra18

/- 原文
第十八条　养犬登记证有效期至犬只狂犬病免疫间隔期届满之日。养犬人应当于养犬登记有效期届满前，凭养犬登记证和犬只狂犬病免疫证明向综合行政执法部门申请办理延续登记。
-/

/- 登记期限及延续申请。以档案所定届满日表达登记证期限，并检查在届满前向主管部门提交两种凭证。 -/
def registrationWithinEndDate (day expiry : Nat) : Bool :=
  decide (day ≤ expiry)

def renewalApplication (day expiry : Nat) (registration certificate correctOffice : Bool) : Bool :=
  decide (day < expiry) && registration && certificate && correctOffice

theorem expiryDayBoundary (day : Nat) :
    registrationWithinEndDate day day = true ∧
    renewalApplication day day true true true = false := by
  simp [registrationWithinEndDate, renewalApplication]

example : renewalApplication 9 10 true true true = true := by decide
example : renewalApplication 9 10 true false true = false := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市城市养犬管理规定».Extra18
