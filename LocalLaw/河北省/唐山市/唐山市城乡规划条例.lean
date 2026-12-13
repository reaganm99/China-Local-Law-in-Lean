import Std

/- 《唐山市城乡规划条例》
唐山市人民代表大会常务委员会 · 施行日 2013-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市城乡规划条例»

/- 原文
第五十九条　村民在乡、村庄规划区内自己原有的宅基地上建设住宅的，应当符合乡规划、村庄规划，不得超出原有宅基地四至范围，不得妨碍相邻权利人的合法权益，并经本村村民委员会或者村民代表会议同意。
-/

/- 原有宅基地建房条件。在乡、村庄规划区内于原有宅基地建住宅，须符合相应规划、不越界、不妨碍相邻权利，且村委会或村民代表会议同意 -/
def homesteadHousingComplies
    (fitsPlan withinBoundary respectsNeighborRights committeeAgrees representativesAgree : Bool) :
    Bool :=
  withinBoundary && fitsPlan && respectsNeighborRights &&
    (committeeAgrees || representativesAgree)

theorem exceedingHomesteadBoundaryFails
    (fitsPlan respectsNeighborRights committeeAgrees representativesAgree : Bool) :
    homesteadHousingComplies fitsPlan false respectsNeighborRights
      committeeAgrees representativesAgree = false := by
  rfl

example : homesteadHousingComplies true true true false true = true := by decide
example : homesteadHousingComplies true true true false false = false := by decide

/- 原文
第七十一条　监督检查城乡规划实施情况和处理结果，除涉及国家秘密、商业秘密、个人隐私的以外，公众可以查阅。
-/

/- 公众查阅的例外。城乡规划实施的监督检查情况和处理结果可公开查阅，涉及国家秘密、商业秘密或个人隐私的除外 -/
def publicInspectionAllowed (stateSecret tradeSecret personalPrivacy : Bool) : Bool :=
  !(stateSecret || tradeSecret || personalPrivacy)

theorem tradeSecretBarsPublicInspection (stateSecret personalPrivacy : Bool) :
    publicInspectionAllowed stateSecret true personalPrivacy = false := by
  cases stateSecret <;> cases personalPrivacy <;> decide

example : publicInspectionAllowed false false false = true := by decide
example : publicInspectionAllowed false false true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市城乡规划条例»
