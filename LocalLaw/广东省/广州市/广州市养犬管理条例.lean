import Std

/- 《广州市养犬管理条例》
广州市人民代表大会常务委员会 · 索引公布日 2015-12-23
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
-/

namespace LocalLaw.«广东省».«广州市».«广州市养犬管理条例»

/- 原文
第十一条　严格管理区内个人养犬的，每户限养一只。
母犬繁殖幼犬的，养犬人应当在幼犬出生三个月内按照本条例第三十四条的规定处理超过前款规定数量的犬只。
-/

/- 全条。严格管理区内个人饲养每户一只，母犬繁殖造成超额时须在幼犬出生后三个月内按第三十四条处理 -/
def strictHouseholdDogLimitMet (dogCount : Nat) : Prop :=
  dogCount ≤ 1

def mustDisposeOfPuppyRelatedExcess (motherGaveBirth : Bool) (dogCount : Nat) : Prop :=
  motherGaveBirth = true ∧ 1 < dogCount

def puppyDisposalWithinDeadline (monthsSinceBirth : Nat) : Prop :=
  monthsSinceBirth ≤ 3

theorem oneDogCreatesNoPuppyDisposalDuty (motherGaveBirth : Bool) :
    ¬ mustDisposeOfPuppyRelatedExcess motherGaveBirth 1 := by
  intro duty
  exact (Nat.lt_irrefl 1) duty.2

example : strictHouseholdDogLimitMet 1 ∧
    mustDisposeOfPuppyRelatedExcess true 3 ∧ puppyDisposalWithinDeadline 3 := by
  unfold strictHouseholdDogLimitMet mustDisposeOfPuppyRelatedExcess puppyDisposalWithinDeadline
  decide

example : ¬ strictHouseholdDogLimitMet 2 ∧ ¬ puppyDisposalWithinDeadline 4 := by
  unfold strictHouseholdDogLimitMet puppyDisposalWithinDeadline
  decide

/- 原文
第十八条　在严格管理区内养犬应当缴纳养犬管理费。
养犬管理费的征收标准为每只犬第一年五百元，第二年起每年三百元。
盲人饲养导盲犬只、肢体重残人士饲养扶助犬只的，免缴养犬管理费；饲养绝育犬只的，从犬只绝育的下年起免缴两年养犬管理费。
养犬管理费由区公安机关在办理登记或者登记续期时征收，上缴市级财政，实行收支两条线管理；养犬行政管理工作以及相关服务所需经费，列入财政预算。
-/

/- 前两款及第三款首项。严格管理区内逐犬按第一年五百元、以后每年三百元征收，盲人饲养的导盲犬及肢体重残人士饲养的扶助犬免费 -/
inductive DogFeeYear where
  | first | later

def basicAnnualDogFee (strictZone eligibleAssistanceDog : Bool) (year : DogFeeYear) : Nat :=
  if strictZone && !eligibleAssistanceDog then
    match year with
    | .first => 500
    | .later => 300
  else 0

theorem assistanceDogExemptFromBasicFee (year : DogFeeYear) :
    basicAnnualDogFee true true year = 0 := rfl

example : basicAnnualDogFee true false .first = 500 := rfl
example : basicAnnualDogFee true false .later ≠ 500 := by decide

/- 原文
第二十六条　除本条例第二十四条、第二十五条规定的犬只禁入区域外，任何单位和个人可以决定其经营或者管理的场所禁止携带犬只进入。决定禁止携带犬只进入的，应当以设置犬只禁入标志等方式予以明示。
-/

/- 全条。已有法定禁入规则以外，经营或管理者可决定自己的场所禁入犬只，并应明示 -/
def maySetDogEntryBan (statutoryDogBan controlsVenue : Bool) : Prop :=
  statutoryDogBan = false ∧ controlsVenue = true

def mustNotifyLocalDogEntryBan (statutoryDogBan controlsVenue choseBan : Bool) : Prop :=
  maySetDogEntryBan statutoryDogBan controlsVenue ∧ choseBan = true

theorem dogSignDutyRequiresControlOfVenue (statutoryDogBan controlsVenue choseBan : Bool)
    (duty : mustNotifyLocalDogEntryBan statutoryDogBan controlsVenue choseBan) :
    controlsVenue = true := duty.1.2

example : mustNotifyLocalDogEntryBan false true true := by
  unfold mustNotifyLocalDogEntryBan maySetDogEntryBan
  decide
example : ¬ mustNotifyLocalDogEntryBan true true true := by
  unfold mustNotifyLocalDogEntryBan maySetDogEntryBan
  decide

/- 原文
第四十四条　违反本条例第十一条规定，超过规定数量养犬的，由公安机关没收超养犬只，每超养一只处二千元罚款。
-/

/- 全条的罚款金额。按超养犬只数量逐只处二千元罚款 -/
def excessDogFine (excessCount : Nat) : Nat :=
  excessCount * 2000

theorem eachAdditionalExcessDogAddsTwoThousand (excessCount : Nat) :
    excessDogFine (excessCount + 1) = excessDogFine excessCount + 2000 := by
  simp [excessDogFine, Nat.add_mul]

example : excessDogFine 3 = 6000 := rfl
example : excessDogFine 2 ≠ 2000 := by decide

end LocalLaw.«广东省».«广州市».«广州市养犬管理条例»
