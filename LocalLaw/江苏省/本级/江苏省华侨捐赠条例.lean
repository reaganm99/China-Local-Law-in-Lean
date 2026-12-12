import Std

/- 《江苏省华侨捐赠条例》
江苏省人民代表大会常务委员会 · 索引公布日 2000-03-03，施行日 2000-04-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
-/

namespace LocalLaw.«江苏省».«本级».«江苏省华侨捐赠条例»

/- 原文
第十六条　对华侨捐赠的外汇或者人民币，受赠人应当按照用途，在所在地有关银行专户储存，专款专用。
-/

/- 捐赠资金管理。华侨捐赠的外汇或人民币须按用途在所在地有关银行专户储存，并专款专用。 -/
def article16FundsCompliant (foreignCurrency renminbi localSpecialAccount dedicatedUse : Bool) : Bool :=
  !(foreignCurrency || renminbi) || (localSpecialAccount && dedicatedUse)

theorem segregatedDonationFunds (foreignCurrency renminbi : Bool) :
    article16FundsCompliant foreignCurrency renminbi true true = true := by
  simp [article16FundsCompliant]

example : article16FundsCompliant true false true true = true := by decide
example : article16FundsCompliant false true true false = false := by decide

/- 原文
第二十三条　受赠人未征得捐赠人的许可，擅自改变捐赠财产的性质、用途的，由县级以上地方人民政府有关部门责令改正，给予警告。拒不改正的，经征求捐赠人的意见，由县级以上地方人民政府将捐赠财产交由与其宗旨相同或者相似的公益性社会团体、公益性非营利的事业单位使用和管理。
-/

/- 拒不改正后的捐赠财产移交。未经许可擅自改变捐赠财产性质或用途、拒不改正且征求捐赠人意见后，财产交由宗旨相同或相似的公益性社会团体或公益性非营利事业单位管理和使用。 -/
def article23Transfer (changedNature changedUse permission refusedCorrection consulted
    samePurpose similarPurpose publicInterestGroup nonprofitPublicInstitution : Bool) : Bool :=
  (changedNature || changedUse) && !permission && refusedCorrection && consulted &&
    (samePurpose || similarPurpose) && (publicInterestGroup || nonprofitPublicInstitution)

theorem transferRequiresDonorConsultation (nature use permission refused same similar group institution : Bool) :
    article23Transfer nature use permission refused false same similar group institution = false := by
  simp [article23Transfer]

example : article23Transfer false true false true true false true true false = true := by decide
example : article23Transfer true false true true true true false false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省华侨捐赠条例»
