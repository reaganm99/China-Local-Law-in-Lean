import Std

/- 《河北省种业条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-05-28，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
-/

namespace LocalLaw.«河北省».«本级».«河北省种业条例»

/- 原文
第二十五条　鼓励选育者、品种权人对未列入非主要农作物登记目录的非主要农作物品种，向省人民政府农业农村主管部门申请认定。
应当审定的林木品种未经审定通过的，不得作为良种推广、销售，但生产确需使用的，应当经省林木品种审定委员会认定。同一林木品种只能认定一次。
-/

/- 第二款未通过审定的应审林木品种。生产确需使用时须经省林木品种审定委员会认定，同一品种只能认定一次 -/
def recognitionConditions (neededForProduction : Bool) (priorRecognitions : Nat) : Bool :=
  neededForProduction && (priorRecognitions == 0)

theorem priorRecognitionBlocksRepeat (neededForProduction : Bool) (priorRecognitions : Nat) :
    recognitionConditions neededForProduction (priorRecognitions + 1) = false := by
  cases neededForProduction <;> rfl

example : recognitionConditions true 0 = true := by decide
example : recognitionConditions true 1 = false := by decide
example : recognitionConditions false 0 = false := by decide

/- 原文
第三十七条　生产经营林木种子应当依法取得生产经营许可证。
农民个人自繁自用常规种子有剩余，在当地集贸市场上出售、串换或者只从事非主要林木种子生产的，不需要办理许可证。
林木种子生产经营者在许可证载明的有效区域设立分支机构的，专门经营不再分装的包装种子的，或者受具有许可证的生产经营者以书面委托生产、代销其种子的，不需要办理许可证，但应当向所在地县级人民政府林业草原主管部门备案。
-/

/- 第三款林木种子生产经营许可例外及备案。许可区域内设分支、专营不再分装的包装种子、受持证经营者书面委托生产或代销其种子，任一情形适用免办许可证但须向所在地县级林业草原主管部门备案的规定 -/
inductive ForestSeedLicensingRoute where
  | generalRule
  | exemptWithCountyForestryFiling
  deriving DecidableEq

def forestSeedOperatorRoute
    (branchInLicensedArea packagedOnlyWithoutRepacking writtenEntrustmentByLicensee : Bool) :
    ForestSeedLicensingRoute :=
  if branchInLicensedArea || packagedOnlyWithoutRepacking || writtenEntrustmentByLicensee then
    .exemptWithCountyForestryFiling
  else
    .generalRule

theorem writtenEntrustmentSufficesForFiling (branch packagedOnly : Bool) :
    forestSeedOperatorRoute branch packagedOnly true = .exemptWithCountyForestryFiling := by
  cases branch <;> cases packagedOnly <;> rfl

example : forestSeedOperatorRoute true false false = .exemptWithCountyForestryFiling := by decide
example : forestSeedOperatorRoute false false false = .generalRule := by decide

end LocalLaw.«河北省».«本级».«河北省种业条例»
