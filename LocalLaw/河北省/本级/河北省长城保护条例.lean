import Std

/- 《河北省长城保护条例》
河北省人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
-/

namespace LocalLaw.«河北省».«本级».«河北省长城保护条例»

/- 原文
第十二条　省人民政府应当确定"河北省长城保护日"。
长城所在地县级以上人民政府及其文物主管部门应当在长城保护日开展主题宣传教育活动。
-/

/- 第二款。长城所在地县级以上人民政府及其文物主管部门应在长城保护日开展主题宣传教育 -/
def owesProtectionDayOutreach (inGreatWallLocality countyLevelOrHigher
    isGovernment isItsHeritageAuthority isProtectionDay : Bool) : Bool :=
  inGreatWallLocality && countyLevelOrHigher &&
    (isGovernment || isItsHeritageAuthority) && isProtectionDay

theorem outreachOnProtectionDay (isGovernment isItsHeritageAuthority : Bool)
    (h : (isGovernment || isItsHeritageAuthority) = true) :
    owesProtectionDayOutreach true true isGovernment isItsHeritageAuthority true = true := by
  simp [owesProtectionDayOutreach, h]

example : owesProtectionDayOutreach true true false true true = true := by decide
example : owesProtectionDayOutreach true true true false false = false := by decide

/- 原文
第二十条　长城所在地县级人民政府或者其文物主管部门应当为聘请的长城保护员提供必要的巡查、看护工具，给予适当补助，办理意外伤害保险。补助标准可参考当地最低工资标准。有条件的地方可以将长城保护员纳入当地社会公益性岗位管理。
-/

/- 第一句。长城所在地县政府或者其文物主管部门聘请长城保护员时应提供必要工具、适当补助并办理意外伤害保险 -/
def guardSupportSatisfied (responsibleCountyBody guardHired hasTools
    hasSubsidy hasAccidentInsurance : Bool) : Bool :=
  !(responsibleCountyBody && guardHired) ||
    (hasTools && hasSubsidy && hasAccidentInsurance)

theorem insuranceRequiredForHiredGuard (hasTools hasSubsidy : Bool) :
    guardSupportSatisfied true true hasTools hasSubsidy false = false := by
  simp [guardSupportSatisfied]

example : guardSupportSatisfied true true true true true = true := by decide
example : guardSupportSatisfied true true false true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省长城保护条例»
