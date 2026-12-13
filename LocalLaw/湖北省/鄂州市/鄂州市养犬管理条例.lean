import Std

/- 《鄂州市养犬管理条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2022-06-17，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市养犬管理条例»

/- 原文
第四条　本市按照重点管理区和一般管理区实行分区域养犬管理。
重点管理区是指本市中心城区以及由市公安机关划定并报市人民政府批准的区域。市人民政府应当将重点管理区的具体范围向社会公布。
一般管理区是指重点管理区以外的区域。
-/

/- 养犬管理分区。中心城区直接列入重点管理区，其他区域须由市公安机关划定并报市政府批准。 -/
def keyDogZone (central municipalPoliceDesignated cityApproved : Bool) : Bool :=
  central || (municipalPoliceDesignated && cityApproved)

def generalDogZone (central municipalPoliceDesignated cityApproved : Bool) : Bool :=
  !(keyDogZone central municipalPoliceDesignated cityApproved)

theorem generalZone_iff_notKey (central designated approved : Bool) :
    generalDogZone central designated approved = true ↔
      keyDogZone central designated approved = false := by
  cases h : keyDogZone central designated approved <;> simp [generalDogZone, h]

example : keyDogZone true false false = true := by decide
example : keyDogZone false true true = true := by decide
example : keyDogZone false true false = false := by decide

/- 原文
第三十六条　违反本条例第十八条规定，携带犬只进入犬只禁入区域或者场所的，由公安机关责令改正；拒不改正的，处500元以上1千元以下罚款。
-/

/- 犬只禁入场所的罚款。对违反第十八条携犬进入禁入区域或场所并拒不改正的行为，处五百元以上一千元以下罚款。 -/
def prohibitedEntryFine (contraryToArticle18 refusesCorrection : Bool) (yuan : Nat) : Prop :=
  contraryToArticle18 = true ∧ refusesCorrection = true ∧ 500 ≤ yuan ∧ yuan ≤ 1000

theorem entryFine_iff (entry refusal : Bool) (yuan : Nat) :
    prohibitedEntryFine entry refusal yuan ↔
      entry = true ∧ refusal = true ∧ 500 ≤ yuan ∧ yuan ≤ 1000 := by
  rfl
example : prohibitedEntryFine true true 500 := by unfold prohibitedEntryFine; decide
example : ¬ prohibitedEntryFine true false 500 := by unfold prohibitedEntryFine; decide
example : ¬ prohibitedEntryFine true true 1001 := by unfold prohibitedEntryFine; decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市养犬管理条例»


/- 《鄂州市养犬管理条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2022-06-17，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市养犬管理条例».Extra24

/- 原文
第二十四条　参加展览、演出和比赛活动的犬只（含外地进入犬只），应当持有犬只免疫证明、检疫证明，并在城市管理执法部门指定地点进行相关活动。
犬只收容留检
-/

/- 犬只参加展览、演出和比赛的证件与地点要求。适用犬只包括由外地进入的犬只。活动须同时具备犬只免疫证明、检疫证明，并在城市管理执法部门指定地点举行 -/
def eventComplies (hasImmunityCertificate hasQuarantineCertificate atDesignatedPlace : Bool) :
    Bool :=
  hasImmunityCertificate && hasQuarantineCertificate && atDesignatedPlace

theorem missing_quarantine_certificate_fails (hasImmunityCertificate atDesignatedPlace : Bool) :
    eventComplies hasImmunityCertificate false atDesignatedPlace = false := by
  cases hasImmunityCertificate <;> rfl

example : eventComplies true true true = true := by decide
example : eventComplies true true false = false := by decide
example : eventComplies false true true = false := by decide

/- 原文
第三十二条　违反本条例第十条第一款规定，未按照规定对饲养的犬只定期进行狂犬病免疫接种的，由农业农村主管部门责令限期改正，可以处100元以上1千元以下罚款；逾期不改正的，处1千元以上5千元以下罚款，由农业农村主管部门委托动物诊疗等机构代为处理，所需费用由违法行为人承担。
-/

/- 责令限期改正、罚款与费用承担。以本条所引义务的违反已经认定为前提，由农业农村主管部门责令限期改正，初次可以处一百至一千元罚款。逾期未改正时处一千至五千元罚款，代为处理费用由违法行为人承担 -/
def initialFineAllowed : Option Nat → Prop
  | none => True
  | some amount => 100 ≤ amount ∧ amount ≤ 1000

def overdueFineComplies : Option Nat → Prop
  | none => False
  | some amount => 1000 ≤ amount ∧ amount ≤ 5000

inductive Authority where
  | agricultureAndRuralAffairs

def correctionOrderAuthority : Authority := .agricultureAndRuralAffairs

def violatorBearsSubstituteHandlingCosts (overdueUncorrected : Bool) : Prop :=
  overdueUncorrected = true

theorem fine_ranges_intersect_at_one_thousand (amount : Nat) :
    initialFineAllowed (some amount) ∧ overdueFineComplies (some amount) ↔ amount = 1000 := by
  simp only [initialFineAllowed, overdueFineComplies]
  omega

example : initialFineAllowed none := trivial
example : initialFineAllowed (some 100) := by unfold initialFineAllowed; decide
example : ¬initialFineAllowed (some 99) := by unfold initialFineAllowed; decide
example : overdueFineComplies (some 5000) := by unfold overdueFineComplies; decide
example : ¬overdueFineComplies (some 5001) := by unfold overdueFineComplies; decide
example : ¬overdueFineComplies none := by unfold overdueFineComplies; decide
example : violatorBearsSubstituteHandlingCosts true := rfl
example : ¬violatorBearsSubstituteHandlingCosts false := by
  unfold violatorBearsSubstituteHandlingCosts
  decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市养犬管理条例».Extra24
