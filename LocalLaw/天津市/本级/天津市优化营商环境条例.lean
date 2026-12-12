import Std

/- 《天津市优化营商环境条例》
天津市人民代表大会常务委员会 · 索引公布日 2019-07-31，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
-/

namespace LocalLaw.«天津市».«天津市优化营商环境条例»

/- 原文
第二十五条　工业和信息化、财政等部门应当按照规定清理规范涉企保证金，及时向社会公布涉企保证金目录清单，并实行动态管理。
除国家另有规定的以外，任何单位不得收取目录清单之外的涉企保证金。涉企保证金已经取消的、逾期未返还或者超额收取的，应当及时清退返还。
本市推行以银行保函替代现金缴纳保证金。对于信用记录良好的企业，可以按照规定降低保证金比例或者分期收缴。
-/

/- 目录外涉企保证金与国家例外。目录外保证金原则上不得收取，国家另有规定的除外 -/
def depositCollectionProhibited (listed nationalException : Bool) : Bool :=
  !listed && !nationalException

theorem unlistedDepositProhibitedWithoutNationalException (nationalException : Bool) :
    depositCollectionProhibited false nationalException = !nationalException := by
  simp [depositCollectionProhibited]

example : depositCollectionProhibited false false = true := by decide
example : depositCollectionProhibited false true = false := by decide

/- 原文
第七十一条　在优化营商环境工作中推进改革、探索试验、敢于担当，但未能实现预期目标或者出现偏差失误，其工作未违反法律、法规中的禁止性、义务性规定，符合国家和本市确定的改革方向，决策程序符合规定，未谋取私利且未损害公共利益的，按照有关规定对其不作负面评价，免除相关责任。
-/

/- 改革试验未达预期或偏差失误的责任处理。方向、程序、禁止性及义务性规定、私利和公共利益条件均符合时，按规定不作负面评价并免除相关责任 -/
def reformProtectionApplies
    (missedTarget mistake legalCompliance reformDirection procedure privateGain publicHarm : Bool) :
    Bool :=
  (missedTarget || mistake) && legalCompliance && reformDirection && procedure &&
    !privateGain && !publicHarm

theorem privateGainPrecludesReformProtection
    (missedTarget mistake legalCompliance reformDirection procedure publicHarm : Bool) :
    reformProtectionApplies missedTarget mistake legalCompliance reformDirection procedure
      true publicHarm = false := by
  simp [reformProtectionApplies]

example : reformProtectionApplies false true true true true false false = true := by decide
example : reformProtectionApplies true false true true true false true = false := by decide

end LocalLaw.«天津市».«天津市优化营商环境条例»
