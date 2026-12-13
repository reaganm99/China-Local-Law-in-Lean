import Std

/- 《合肥市养犬管理条例》
合肥市人民代表大会常务委员会 · 索引公布日 2022-10-13，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市养犬管理条例»

/- 原文
第二十二条　禁止携带犬只乘坐公共交通工具。
禁止携带犬只进入室内公共场所和设有禁入标识的室外公共场所。
禁止携带犬只进入医院、学校，机关、团体、企事业单位办公区等公共场所。
导盲犬、助残犬等辅助犬只以及工作犬只除外。
-/

/- 全条，携犬禁入和犬只例外。公共交通及条文列举的公共场所限制携犬，辅助犬和工作犬除外。 -/
def DogEntryForbidden (publicTransit indoorPublic signedOutdoor otherListedPublic
    assistanceDog workingDog : Bool) : Bool :=
  (publicTransit || indoorPublic || signedOutdoor || otherListedPublic) &&
    !(assistanceDog || workingDog)

theorem dog_entry_forbidden_at_listed_place
    {publicTransit indoorPublic signedOutdoor otherListedPublic : Bool}
    (hPlace : (publicTransit || indoorPublic || signedOutdoor || otherListedPublic) = true) :
    DogEntryForbidden publicTransit indoorPublic signedOutdoor otherListedPublic false false = true := by
  simp [DogEntryForbidden, hPlace]

example : DogEntryForbidden false false true false false false = true := by decide
example : DogEntryForbidden true true false false true false = false := by decide
example : DogEntryForbidden false false false true false true = false := by decide

/- 原文
第二十七条　犬只收容场所应当收容下列犬只：
（一）走失犬只；
（二）无主犬只；
（三）养犬人送交的犬只；
（四）没收的犬只。
-/

/- 全条，犬只收容。收容场所对走失、无主、养犬人送交或没收的犬只负有收容义务。 -/
def DogShelterRequired (lost ownerless surrendered confiscated : Prop) : Prop :=
  lost ∨ ownerless ∨ surrendered ∨ confiscated

theorem shelter_required_for_lost_or_surrendered_dog
    {lost ownerless surrendered confiscated : Prop}
    (h : lost ∨ surrendered) : DogShelterRequired lost ownerless surrendered confiscated := by
  rcases h with hLost | hSurrendered
  · exact Or.inl hLost
  · exact Or.inr (Or.inr (Or.inl hSurrendered))

example : DogShelterRequired False True False False := Or.inr (Or.inl trivial)
example : ¬ DogShelterRequired False False False False := by
  simp [DogShelterRequired]

end LocalLaw.«安徽省».«合肥市».«合肥市养犬管理条例»


/- 《合肥市养犬管理条例》
合肥市人民代表大会常务委员会 · 索引公布日 2022-10-13，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市养犬管理条例».Extra17

/- 原文
第十七条　养犬登记证有效期为一年。期满后需要继续养犬的，养犬人应当在期满前三十日内，持犬只免疫证明和养犬登记证到公安机关规定的地点办理养犬登记延续手续。
-/

/- 全文。登记证一年有效，继续养犬在期满前30日内携证明与登记证至指定地点延续。 -/
def dogCertificateValidityYears17 : Nat := 1
def validDogRenewal17 (continuesDog immunizationProof registrationCertificate designatedSite : Bool)
    (daysBeforeExpiry : Nat) : Bool :=
  continuesDog && immunizationProof && registrationCertificate && designatedSite &&
    decide (1 ≤ daysBeforeExpiry ∧ daysBeforeExpiry ≤ 30)
theorem dogRenewalWindow17 : validDogRenewal17 true true true true 30 = true := by decide
example : validDogRenewal17 true true true true 31 = false := by decide
example : validDogRenewal17 true false true true 10 = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市养犬管理条例».Extra17
