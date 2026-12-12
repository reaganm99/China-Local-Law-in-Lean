import Std

/- 《凉山彝族自治州优化营商环境条例》
凉山彝族自治州人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州优化营商环境条例»

/- 原文
第十四条　自治州、县（市）人民政府及其有关部门不得向市场主体作出违法违规的优惠政策承诺。
向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿。
-/

/- 依法作出的承诺和依法订立的合同因公共利益需要变更的程序。国家利益或社会公共利益所需变更须遵循法定权限和程序，并补偿由此造成的损失。 -/
def publicInterestChangeCompliant (nationalInterest socialPublicInterest lawfulAuthority lawfulProcedure sufferedLoss compensated : Bool) : Bool :=
  (nationalInterest || socialPublicInterest) && lawfulAuthority && lawfulProcedure &&
    (!sufferedLoss || compensated)

theorem lossRequiresCompensation (n s a p c : Bool)
    (h : publicInterestChangeCompliant n s a p true c = true) : c = true := by
  cases c <;> simp [publicInterestChangeCompliant] at h ⊢

example : publicInterestChangeCompliant false true true true true true = true := by decide
example : publicInterestChangeCompliant true false true true true false = false := by decide

/- 原文
第二十八条　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
在优化营商环境探索创新中出现失误偏差或者未能实现预期目标，但未违反法律、法规的强制性规定，符合国家、省、自治州发展改革方向，且勤勉尽责、未谋取私利的，可以予以免责或者减轻责任。
-/

/- 优化营商环境探索创新失误偏差或未能实现预期目标的免责或减责条件。同时满足未违反强制性规定、符合发展改革方向、勤勉尽责且未谋取私利时，可以免责或减轻责任。 -/
def explorationReliefAvailable (errorDeviation missedGoal violatedMandatoryRule
    meetsReformDirection diligent soughtPrivateGain : Bool) : Bool :=
  (errorDeviation || missedGoal) && !violatedMandatoryRule &&
    meetsReformDirection && diligent && !soughtPrivateGain

theorem privateGainDisqualifiesRelief (e m v r d : Bool) :
    explorationReliefAvailable e m v r d true = false := by
  simp [explorationReliefAvailable]

example : explorationReliefAvailable false true false true true false = true := by decide
example : explorationReliefAvailable true false true true true false = false := by decide

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州优化营商环境条例»
