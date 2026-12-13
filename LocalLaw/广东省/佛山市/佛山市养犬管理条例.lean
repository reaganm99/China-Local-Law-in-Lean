import Std

/- 《佛山市养犬管理条例》
佛山市人民代表大会常务委员会 · 索引公布日 2020-04-02，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市养犬管理条例»

/- 原文
第十二条　城市市区范围内禁止饲养烈性犬，盲人饲养的导盲犬、肢体重残人士饲养的扶助犬除外。
烈性犬的标准及名录，由市人民政府农业农村主管部门会同城市管理和综合执法部门、公安机关等确定，并自本条例实施之日起两个月内向社会公布。
-/

/- 城市市区内烈性犬饲养禁令。盲人饲养导盲犬和肢体重残人士饲养扶助犬例外 -/
def keepingProhibited (urban fierce blindGuide disabilityAssistance : Bool) : Bool :=
  urban && fierce && !(blindGuide || disabilityAssistance)

theorem guideDogException (urban fierce disabilityAssistance : Bool) :
    keepingProhibited urban fierce true disabilityAssistance = false := by
  simp [keepingProhibited]

example : keepingProhibited true true false false = true := by decide
example : keepingProhibited true true false true = false := by decide

/- 原文
第四十五条　违反本条例第十四条第二款规定，未申请补发犬只备案证明、犬牌的，由城市管理和综合执法部门责令三个工作日内申请办理补办手续；逾期不改正的，处每只五百元罚款。
-/

/- 备案证明、犬牌未申请补发的行政处理。责令三个工作日内申请补办，逾期不改正按每只五百元罚款 -/
def replacementOrderDays (failedToApply : Bool) : Option Nat :=
  if failedToApply then some 3 else none

def replacementFine (failedToApply overdueUncorrected : Bool) (dogs : Nat) : Nat :=
  if failedToApply && overdueUncorrected then dogs * 500 else 0

theorem replacementFineAdd (a b : Nat) :
    replacementFine true true (a + b) =
      replacementFine true true a + replacementFine true true b := by
  simp [replacementFine, Nat.add_mul]

example : replacementOrderDays true = some 3 ∧ replacementFine true true 2 = 1000 := by decide
example : replacementFine true false 2 = 0 := by decide

/- 原文
第五十三条　违反本条例第三十八条规定，占用道路、桥梁、人行天桥、地下通道等公共场所饲养、经营犬只的，由城市管理和综合执法部门责令改正，处一千元以上五千元以下罚款。
附则
-/

/- 占用公共场所饲养或经营犬只。违规时责令改正并处一千至五千元罚款 -/
def occupationCorrectionOrdered (publicPlace keeping selling : Bool) : Bool :=
  publicPlace && (keeping || selling)

def occupationFineInRange (amount : Nat) : Prop :=
  1000 ≤ amount ∧ amount ≤ 5000

theorem publicPlaceFineEndpoints :
    occupationFineInRange 1000 ∧ occupationFineInRange 5000 := by
  unfold occupationFineInRange
  decide

example : occupationCorrectionOrdered true false true = true := by decide
example : ¬ occupationFineInRange 5001 := by
  unfold occupationFineInRange
  decide

end LocalLaw.«广东省».«佛山市».«佛山市养犬管理条例»


/- 《佛山市养犬管理条例》
佛山市人民代表大会常务委员会 · 索引公布日 2020-04-02，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市养犬管理条例».Extra34

/- 原文
第三十四条　设立从事犬只诊疗活动的机构，应当依法办理商事登记手续，并按照动物防疫相关规定向经营场所所在地的区人民政府农业农村主管部门提出申请，取得动物诊疗许可证。
-/

/- 设立从事犬只诊疗活动的机构。应依法办理商事登记，并按动物防疫相关规定向经营场所所在区的农业农村主管部门申请并取得动物诊疗许可证。 -/
def establishmentRequirements (registered appliedToLocalDistrict
    preventionRulesFollowed licensed : Bool) : Bool :=
  registered && appliedToLocalDistrict && preventionRulesFollowed && licensed

theorem establishment_requires_license (registered district rules : Bool) :
    establishmentRequirements registered district rules false = false := by
  simp [establishmentRequirements]

example : establishmentRequirements true true true true = true := by decide
example : establishmentRequirements true true true false = false := by decide
example : establishmentRequirements true false true true = false := by decide

/- 原文
第四十一条　有下列行为之一的，由农业农村主管部门按照《中华人民共和国动物防疫法》的有关规定处罚：
违反本条例第十一条第一款规定，养犬人未送饲养的犬只接受狂犬病免疫接种的；
违反本条例第三十四条规定，未取得动物诊疗许可证设立从事犬只诊疗活动的机构的；
违反本条例第三十五条规定，销售的犬只未附有检疫证明的；
违反本条例第三十六条规定，展览、演出、比赛等大型活动的犬只未附有检疫证明的。
-/

/- 农业农村主管部门依动物防疫法有关规定处罚的四类事由。对未送犬只接受狂犬病免疫接种、无证设立犬只诊疗机构、销售犬只未附检疫证明和大型活动犬只未附检疫证明，分别识别条文列举的处罚事由。 -/
def agriculturePenaltyGround (missedRabiesImmunization
    unlicensedEstablishment saleWithoutCertificate eventWithoutCertificate : Bool) : Bool :=
  missedRabiesImmunization || unlicensedEstablishment ||
    saleWithoutCertificate || eventWithoutCertificate

theorem event_without_certificate_triggers (missed unlicensed sale : Bool) :
    agriculturePenaltyGround missed unlicensed sale true = true := by
  simp [agriculturePenaltyGround]

example : agriculturePenaltyGround false false false true = true := by decide
example : agriculturePenaltyGround false true false false = true := by decide
example : agriculturePenaltyGround false false false false = false := by decide

/- 原文
第四十四条　有下列行为之一的，由公安机关按照《中华人民共和国治安管理处罚法》的有关规定处罚：
违反本条例第十四条第一款规定，伪造、变造或者买卖犬只备案证明、犬牌、电子识别标识，买卖或者使用伪造、变造的犬只备案证明、犬牌、电子识别标识的；
（二）违反本条例第二十五条规定，因饲养犬只产生噪声干扰他人正常生活的；
（三）违反本条例第二十六条第一款规定，驱使犬只伤害他人或者养犬人放任犬只恐吓他人的。
-/

/- 公安机关依治安管理处罚法有关规定处罚的事由。分别识别第十四条第一款所列备案凭证及标识违法行为、犬只噪声干扰他人正常生活以及第二十六条第一款所列伤害或恐吓行为。 -/
def policePenaltyGround (identificationViolation noiseFromKeeping
    disruptsNormalLife directedHarm permittedIntimidation : Bool) : Bool :=
  identificationViolation || (noiseFromKeeping && disruptsNormalLife) ||
    directedHarm || permittedIntimidation

theorem disruptive_dog_noise_triggers (identification harm intimidation : Bool) :
    policePenaltyGround identification true true harm intimidation = true := by
  simp [policePenaltyGround]

example : policePenaltyGround false true true false false = true := by decide
example : policePenaltyGround false true false false false = false := by decide
example : policePenaltyGround false false false false true = true := by decide

end LocalLaw.«广东省».«佛山市».«佛山市养犬管理条例».Extra34
