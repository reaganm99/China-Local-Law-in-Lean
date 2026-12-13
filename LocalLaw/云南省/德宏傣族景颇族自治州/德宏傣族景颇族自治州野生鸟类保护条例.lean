import Std

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
德宏傣族景颇族自治州人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州野生鸟类保护条例»

/- 原文
第八条　县（市）人民政府可以根据有关法律、法规的规定，将本行政区域内野生鸟类的主要栖息地、集中分布区划定为野生鸟类保护小区，设置保护界桩、标志或者标牌并予以公告。
野生鸟类保护小区实行动态管理，根据保护工作实际需要，适时划定、调整、取消。
-/

/- 第一款保护小区的划定范围及划定后的标识和公告。县（市）政府可依法划定本行政区域内的主要栖息地或集中分布区，划定后应设置保护界桩、标志或标牌并公告。 -/
def compliantProtectionAreaDesignation (withinJurisdiction mainHabitat
    concentratedDistribution followsApplicableLaw boundaryStake sign plaque
    announced : Bool) : Bool :=
  (withinJurisdiction && (mainHabitat || concentratedDistribution) &&
    followsApplicableLaw && (boundaryStake || sign || plaque)) && announced

theorem designationRequiresAnnouncement (withinJurisdiction mainHabitat
    concentratedDistribution followsApplicableLaw boundaryStake sign plaque announced : Bool)
    (h : compliantProtectionAreaDesignation withinJurisdiction mainHabitat
      concentratedDistribution followsApplicableLaw boundaryStake sign plaque announced = true) :
    announced = true := (Bool.and_eq_true_iff.mp h).2

example : compliantProtectionAreaDesignation true false true true false false true true = true :=
  by decide
example : compliantProtectionAreaDesignation true true false true true false false false = false :=
  by decide
example : compliantProtectionAreaDesignation true true false true false false false true = false :=
  by decide

/- 原文
第十七条　违反本条例第十四条第二款规定的，由县（市）林业草原主管部门责令改正，可以处500元以上2000元以下罚款。
-/

/- 第十四条第二款违法行为的责令改正与罚款区间。县（市）林业草原主管部门对违反第十四条第二款的行为责令改正，可以并处五百元以上二千元以下罚款。 -/
def compliantAdministrativeResponse (violatedArt14Para2 correctionOrdered : Bool)
    (fine : Option Nat) : Bool :=
  violatedArt14Para2 && correctionOrdered &&
    match fine with
    | none => true
    | some yuan => decide (500 ≤ yuan ∧ yuan ≤ 2000)

theorem imposedFineWithinRange (violation correctionOrdered : Bool) (yuan : Nat)
    (h : compliantAdministrativeResponse violation correctionOrdered (some yuan) = true) :
    500 ≤ yuan ∧ yuan ≤ 2000 := by
  exact of_decide_eq_true ((Bool.and_eq_true_iff.mp h).2)

example : compliantAdministrativeResponse true true none = true := by decide
example : compliantAdministrativeResponse true true (some 500) = true := by decide
example : compliantAdministrativeResponse true true (some 2000) = true := by decide
example : compliantAdministrativeResponse true true (some 2001) = false := by decide
example : compliantAdministrativeResponse true false (some 500) = false := by decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州野生鸟类保护条例»


/- 《德宏傣族景颇族自治州野生鸟类保护条例》
德宏傣族景颇族自治州人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州野生鸟类保护条例».Extra3

/- 原文
第三条　本条例所称野生鸟类，是指在自治州行政区域内野外环境中自然生存繁殖的犀鸟、河燕鸥、灰孔雀雉、绿孔雀、红腿小隼等鸟类个体或者群体，包括野生鸟类的蛋、幼体和成体。
野生鸟类资源是指自然界中的鸟类物种，包括各种鸟类的个体、种群及其生态系统，以及与之相关的各种生物多样性。
-/

/- 野生鸟类的术语范围。辖区野外自然生存繁殖的鸟类个体或者群体，包括蛋、幼体和成体 -/
def dehongWildBirdScope (withinPrefecture naturallyLivingAndBreedingInWild egg juvenile adult : Bool) : Bool :=
  withinPrefecture && naturallyLivingAndBreedingInWild && (egg || juvenile || adult)

theorem dehongWildBirdScopeBoundary :
    dehongWildBirdScope true true true true true = true ∧ dehongWildBirdScope true false true true true = false := by decide

example : dehongWildBirdScope true true true true true = true := by decide
example : dehongWildBirdScope true false true true true = false := by decide

/- 原文
第四条　野生鸟类按照国家、省级重点保护和国家制定的有重要生态、科学、社会价值保护名录实行分类分级保护。
-/

/- 野生鸟类分级保护依据。按国家省级重点保护和国家有重要生态科学社会价值名录实行分类分级保护 -/
def wildBirdListedProtection (wildBird nationalKeyList provincialKeyList otherNationalValueList : Bool) : Bool :=
  wildBird && (nationalKeyList || provincialKeyList || otherNationalValueList)

theorem wildBirdListedProtectionBoundary :
    wildBirdListedProtection true true true true = true ∧ wildBirdListedProtection false true true true = false := by decide

example : wildBirdListedProtection true true true true = true := by decide
example : wildBirdListedProtection false true true true = false := by decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州野生鸟类保护条例».Extra3
