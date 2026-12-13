import Std

/- 《宁波市献血条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-06-05，施行日 2020-06-05
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市献血条例»

/- 原文
第十九条　本市为献血者提供献血保险。献血保险费从献血工作经费中列支。
血站和献血者所在单位应当给予献血者人文关怀。
-/

/- 献血者保险、经费和人文关怀。本市提供保险，以献血工作经费列支保费。血站和所在单位均应给予人文关怀。 -/
def donorSupportCompliant (insurance fundedFromProgram stationCare employerCare : Bool) : Bool :=
  insurance && fundedFromProgram && stationCare && employerCare

theorem donorInsuranceFundingRequired (fundedFromProgram : Bool)
    (h : donorSupportCompliant true fundedFromProgram true true = true) :
    fundedFromProgram = true := by
  simpa [donorSupportCompliant] using h

example : donorSupportCompliant true true true true = true := by decide
example : donorSupportCompliant true false true true = false := by decide
example : donorSupportCompliant true true true false = false := by decide

/- 原文
第二十条　血站应当定期向社会公开采供血信息，供公众查询，但对献血者个人信息应当予以保密。
-/

/- 信息公开和献血者个人信息保密。血站定期向社会公开相应信息并供公众查询，同时应保密献血者个人信息。 -/
def donorDisclosureCompliant (periodic publicAccess keepsPersonalDataPrivate : Bool) : Bool :=
  periodic && publicAccess && keepsPersonalDataPrivate

theorem disclosureRequiresAccessAndPrivacy (publicAccess keepsPersonalDataPrivate : Bool)
    (h : donorDisclosureCompliant true publicAccess keepsPersonalDataPrivate = true) :
    publicAccess = true ∧ keepsPersonalDataPrivate = true := by
  cases publicAccess <;> cases keepsPersonalDataPrivate <;>
    simp_all [donorDisclosureCompliant]

example : donorDisclosureCompliant true true true = true := by decide
example : donorDisclosureCompliant true true false = false := by decide
example : donorDisclosureCompliant true false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市献血条例»


/- 《宁波市献血条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-06-05，施行日 2020-06-05
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市献血条例».Extra27

/- 原文
第二十七条　本市建立血液管理信息网络系统，为献血和用血提供信息服务。
-/

/- 血液信息服务。建立管理信息网络，为献血和用血分别提供信息。 -/
def bloodInformationServices (networkManagementSystem informationForDonation informationForBloodUse : Bool) : Bool :=
  networkManagementSystem && informationForDonation && informationForBloodUse

theorem bloodInformationServicesIff (networkManagementSystem informationForDonation informationForBloodUse : Bool) :
    bloodInformationServices networkManagementSystem informationForDonation informationForBloodUse = true ↔ networkManagementSystem = true ∧ informationForDonation = true ∧ informationForBloodUse = true := by
  simp [bloodInformationServices, Bool.and_eq_true, and_assoc]

example : bloodInformationServices true true true = true := by decide
example : bloodInformationServices false true true = false := by decide
example : bloodInformationServices true false true = false := by decide
example : bloodInformationServices true true false = false := by decide

/- 原文
第三十二条　本条例施行前在本市无偿献血和义务献血的公民，本条例施行后其本人、配偶和直系亲属需要医疗临床用血的，按照本条例的规定执行。
-/

/- 施行前献血的待遇衔接。此前在本市无偿或义务献血者及配偶直系亲属，实施后需临床用血时适用条例。 -/
def legacyDonationRule (cityEligibleDonation coveredRelative clinicalUse : Bool) (donation effective patientUse : Nat) : Bool :=
  cityEligibleDonation && coveredRelative && clinicalUse && decide (donation < effective ∧ effective ≤ patientUse)
theorem legacyBloodDonationTransition (donation effective patientUse : Nat) :
    legacyDonationRule true true true donation effective patientUse = true ↔
    donation < effective ∧ effective ≤ patientUse := by simp [legacyDonationRule]
example : legacyDonationRule true true true 9 10 10 = true := by decide
example : legacyDonationRule true true true 10 10 10 = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市献血条例».Extra27
