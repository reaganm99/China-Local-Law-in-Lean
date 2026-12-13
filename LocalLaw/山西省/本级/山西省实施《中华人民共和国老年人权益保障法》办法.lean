import Std

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2016-09-30
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国老年人权益保障法》办法»

/- 原文
第十五条　赡养人不履行赡养义务，经劝导、调解拒不改正的，县级以上人民政府负责老龄工作的机构可以帮助老年人申请法律援助，还可以向赡养人所在单位通报。
-/

/- 协助申请法律援助及向单位通报的条件。以未履行赡养义务以及经劝导、调解仍拒不改正为判断条件。 -/
def assistanceAllowed (failedDuty refusedAfterCounselingAndMediation : Bool) : Bool :=
  failedDuty && refusedAfterCounselingAndMediation

theorem failureRequiredForAssistance (refused : Bool) :
    assistanceAllowed false refused = false := rfl

example : assistanceAllowed true true = true := by decide
example : assistanceAllowed true false = false := by decide

/- 原文
第二十九条　养老机构的建设和运营依法享受税收优惠。
除法律、行政法规另有规定外，公益性养老机构建设免征有关行政事业性收费，对经营性养老机构建设减半征收有关行政事业性收费。养老机构用水、用电、用气、用热按居民生活类价格执行，使用电信、邮政、广播电视有线传输业务应当给予优惠。
-/

/- 养老机构建设中的行政事业性收费。以收费减免比例及上位法例外建模，比例为相对于原应缴收费的百分数。 -/
def constructionFeePercent (hasLegalException isPublicBenefit : Bool) : Option Nat :=
  if hasLegalException then none else if isPublicBenefit then some 0 else some 50

theorem exceptionOverridesFeeRates (isPublicBenefit : Bool) :
    constructionFeePercent true isPublicBenefit = none := rfl

example : constructionFeePercent false true = some 0 := by decide
example : constructionFeePercent false false = some 50 := by decide
example : constructionFeePercent true true ≠ some 0 := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国老年人权益保障法》办法»
