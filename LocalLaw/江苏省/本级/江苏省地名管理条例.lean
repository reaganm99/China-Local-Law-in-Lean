import Std

/- 《江苏省地名管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
-/

namespace LocalLaw.«江苏省».«本级».«江苏省地名管理条例»

/- 原文
第十六条　一地多名的地名应当确定一个标准地名，一名多写、一字多音的地名应当确定统一的用字和读音。地名中的异读音和特殊字应当按照地名的用字读音审定规范审定。
-/

/- 一地多名、一名多写、一字多音及异读音和特殊字的地名。一地多名需选定一个标准名称，一名多写或一字多音需统一用字和读音，有异读音或特殊字还需依规范审定。 -/
def nameNormalizationCompliant
    (multipleNames multipleSpellings multipleReadings variantReading specialCharacter
      singleStandardName unifiedFormAndReading reviewedUnderStandard : Bool) : Bool :=
  (!multipleNames || singleStandardName) &&
    (!(multipleSpellings || multipleReadings) || unifiedFormAndReading) &&
    (!(variantReading || specialCharacter) || reviewedUnderStandard)

theorem multipleNamesWithSpecialCharactersRequireBoth
    (multipleSpellings multipleReadings variantReading singleStandardName unifiedFormAndReading reviewedUnderStandard : Bool)
    (compliant : nameNormalizationCompliant true multipleSpellings multipleReadings variantReading true
      singleStandardName unifiedFormAndReading reviewedUnderStandard = true) :
    singleStandardName = true ∧ reviewedUnderStandard = true := by
  simp [nameNormalizationCompliant, Bool.and_eq_true] at compliant
  exact ⟨compliant.1.1, compliant.2⟩

example : nameNormalizationCompliant true false true false true true true true = true := rfl
example : nameNormalizationCompliant true false true false true true false true = false := rfl

/- 原文
第十九条　门牌标准地址的编制以及标志设置按照省有关规定执行。
门牌标注的地址信息，应当以民政部门依法向社会公告的标准地名为依据。
-/

/- 门牌标注的地址信息。门牌标注地址应以民政部门依法向社会公告的标准地名为依据。 -/
def doorplateAddressBasis
    (standardName announcedByCivilAffairs lawfullyAnnounced publiclyAnnounced addressBasedOnName : Bool) : Bool :=
  standardName && announcedByCivilAffairs && lawfullyAnnounced && publiclyAnnounced && addressBasedOnName

theorem unannouncedNameFailsDoorplateBasis
    (announcedByCivilAffairs lawfullyAnnounced addressBasedOnName : Bool) :
    doorplateAddressBasis true announcedByCivilAffairs lawfullyAnnounced false addressBasedOnName = false := by
  simp [doorplateAddressBasis]

example : doorplateAddressBasis true true true true true = true := rfl
example : doorplateAddressBasis true false true true true = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省地名管理条例»
