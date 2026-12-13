import Std

/- 《山西省实施《中华人民共和国森林法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2021-07-29，施行日 2021-07-29
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国森林法》办法»

/- 原文
第十三条　下列森林、林木和林地使用权不得转让:
（一）权属不清的;
（二）名胜古迹和革命纪念地内的;
（三）自然保护区核心区、缓冲区内的;
（四）属于珍贵、稀有、古老树木的;
（五）其他依法禁止转让的。
除前款规定以外的森林、林木和林地使用权可以依法转让，也可以依法作价入股或者作为合资、合作造林、经营林木的出资、合作条件，但不得将林地改为非林地。
森林、林木和林地使用权的转让，按照国家有关规定执行。
-/

/- 森林、林木和林地使用权转让。将五类转让禁限情形与国家规定及不得改变林地用途的要求列入转让条件。 -/
def transferPermitted (unclearTitle historicSite reserveCoreOrBuffer protectedTrees
    otherLegalBan followsNationalRules preservesForestland : Bool) : Bool :=
  !(unclearTitle || historicSite || reserveCoreOrBuffer || protectedTrees || otherLegalBan) &&
    followsNationalRules && preservesForestland

theorem unclearTitleBarsTransfer (historicSite reserveCoreOrBuffer protectedTrees
    otherLegalBan followsNationalRules preservesForestland : Bool) :
    transferPermitted true historicSite reserveCoreOrBuffer protectedTrees otherLegalBan
      followsNationalRules preservesForestland = false := by
  rfl

example : transferPermitted false false false false false true true = true := by decide
example : transferPermitted false false true false false true true = false := by decide

/- 原文
第十六条　森林覆盖率达20%以上的县（市、区），经省人民政府批准，可以划为林区县（市、区）。
-/

/- 县、市、区划为林区的条件。用万分比表达森林覆盖率的输入，将达到百分之二十与省人民政府批准并列建模。 -/
def forestDistrictEligible (coverageBasisPoints : Nat) (provincialApproval : Bool) : Bool :=
  decide (2000 ≤ coverageBasisPoints) && provincialApproval

theorem designationNeedsProvincialApproval (coverageBasisPoints : Nat) :
    forestDistrictEligible coverageBasisPoints false = false := by
  unfold forestDistrictEligible
  simp

example : forestDistrictEligible 2000 true = true := by decide
example : forestDistrictEligible 1999 true = false := by decide
example : forestDistrictEligible 2100 false = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国森林法》办法»
