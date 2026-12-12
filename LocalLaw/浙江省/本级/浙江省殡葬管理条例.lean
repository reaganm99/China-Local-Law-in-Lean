import Std

/- 《浙江省殡葬管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 1997-09-05
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
-/

namespace LocalLaw.«浙江省».«本级».«浙江省殡葬管理条例»

/- 原文
第十一条　本省行政区域，全面推行火化。人口稀少、交通不便、暂不具备火化条件的乡、村，可以划为逐步推行火化区。其范围的划定，由市（地）人民政府提出，经省民政部门审核，报省人民政府批准。
逐步推行火化区的人民政府应当大力宣传、提倡殡葬改革，积极创造条件，逐步推行火化。
-/

/- 第一款逐步推行火化区的实体条件与划定程序。乡、村同时符合人口稀少、交通不便、暂不具备火化条件时，划定仍须经市（地）政府提出、省民政部门审核和省政府批准。 -/
def gradualCremationDesignationConditions (townshipOrVillage sparsePopulation
    difficultTransport temporarilyLacksFacilities municipalProposal provincialCivilAffairsReview
    provincialGovernmentApproval : Bool) : Bool :=
  townshipOrVillage && sparsePopulation && difficultTransport && temporarilyLacksFacilities &&
    municipalProposal && provincialCivilAffairsReview && provincialGovernmentApproval

theorem designation_requires_provincial_approval (locality sparse transport facilities
    proposal review : Bool) :
    gradualCremationDesignationConditions locality sparse transport facilities proposal review false
      = false := by
  simp [gradualCremationDesignationConditions]

example : gradualCremationDesignationConditions true true true true true true true = true := by decide
example : gradualCremationDesignationConditions true true false true true true true = false := by decide

/- 原文
第二十五条　公墓应当凭火化殡仪馆出具的火化证明出售墓穴和骨灰存放格位。禁止出售寿穴，但为死者的健在配偶留作合葬的寿穴除外。
严禁倒卖墓穴和骨灰存放格位，牟取非法利润。
-/

/- 第一款寿穴出售禁令的合葬例外。寿穴出售原则上受禁止，只有为死者健在配偶留作合葬的寿穴适用此例外。 -/
def advancePlotSaleProhibited (advancePlot reservedForSurvivingSpouse reservedForJointBurial :
    Bool) : Bool :=
  advancePlot && !(reservedForSurvivingSpouse && reservedForJointBurial)

theorem joint_burial_alone_does_not_remove_prohibition :
    advancePlotSaleProhibited true false true = true := by decide

example : advancePlotSaleProhibited true true true = false := by decide
example : advancePlotSaleProhibited true true false = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省殡葬管理条例»
