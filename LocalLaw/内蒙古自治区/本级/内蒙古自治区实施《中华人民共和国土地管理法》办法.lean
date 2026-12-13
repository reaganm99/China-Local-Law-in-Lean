import Std

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-12-27，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国土地管理法》办法»

/- 原文
第五十八条　农村牧区农牧民因易地搬迁、地质灾害避让搬迁、土地整治、危房改造等原因，确需使用本集体经济组织以外的农牧民集体所有土地建设住宅的，经安置所在地的嘎查村集体经济组织同意，可以依法申请使用安置所在地的集体土地，但应当退出本集体经济组织的原有宅基地。
-/

/- 跨集体建房。符合搬迁等原因且确需跨集体用地的，经安置地集体同意可依法申请，并须退出原宅基地。 -/
def mayApplyRelocationLand (qualifyingReason necessary destinationConsent : Bool) : Bool :=
  qualifyingReason && necessary && destinationConsent

def relocationLandRequirementsMet
    (qualifyingReason necessary destinationConsent originalHomesteadExited : Bool) : Bool :=
  mayApplyRelocationLand qualifyingReason necessary destinationConsent && originalHomesteadExited

theorem relocationWithoutExitFails (reason necessary consent : Bool) :
    relocationLandRequirementsMet reason necessary consent false = false := by
  simp [relocationLandRequirementsMet]

example : relocationLandRequirementsMet true true true true = true := by decide
example : relocationLandRequirementsMet true true false true = false := by decide
example : relocationLandRequirementsMet true true true false = false := by decide

/- 原文
第六十九条　违法占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等，破坏种植条件，依法给予罚款处罚的，按照下列标准执行；构成犯罪的，依法追究刑事责任：
（一）违法占用永久基本农田或者黑土地等优质耕地以外的耕地的，罚款额为耕地开垦费的五倍以上八倍以下；
（二）违法占用永久基本农田或者黑土地等优质耕地的，罚款额为耕地开垦费的八倍以上十倍以下。
-/

/- 已依法给予罚款时的金额区间。永久基本农田或者黑土地等优质耕地按开垦费八倍至十倍，其他耕地按五倍至八倍，两端均含。 -/
def fineAmountInRange (protectedFarmland : Bool) (reclamationFee amount : Nat) : Prop :=
  if protectedFarmland then
    8 * reclamationFee ≤ amount ∧ amount ≤ 10 * reclamationFee
  else
    5 * reclamationFee ≤ amount ∧ amount ≤ 8 * reclamationFee

theorem eightfoldInEitherRange (protectedFarmland : Bool) (fee : Nat) :
    fineAmountInRange protectedFarmland fee (8 * fee) := by
  cases protectedFarmland <;> simp [fineAmountInRange] <;> omega

example : fineAmountInRange true 100 1000 := by unfold fineAmountInRange; decide
example : ¬ fineAmountInRange true 100 799 := by unfold fineAmountInRange; decide
example : fineAmountInRange false 100 500 := by unfold fineAmountInRange; decide
example : ¬ fineAmountInRange false 100 801 := by unfold fineAmountInRange; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国土地管理法》办法»
