import Std

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-05-26，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区查处生产和销售假冒伪劣商品行为的规定»

/- 原文
第十三条　市场监督管理部门依法查处生产、销售假冒伪劣商品行为时，应当有两名以上行政执法人员在场，并出示行政执法证件（含电子行政执法证），对不出示行政执法证件的，被检查者有权拒绝接受调查或者检查。
-/

/- 市场监督管理部门依法查处生产、销售假冒伪劣商品时的执法程序和拒绝权。在场执法人员至少两名，并出示纸质或电子行政执法证件。不出示证件时，被检查者可以拒绝调查或检查。 -/
def enforcementProcedureMet (officers : Nat) (paperCredential electronicCredential : Bool) : Bool :=
  decide (2 ≤ officers) && (paperCredential || electronicCredential)

def mayRefuseInspection (paperCredential electronicCredential : Bool) : Bool :=
  !(paperCredential || electronicCredential)

theorem missingCredentialAllowsRefusal (officers : Nat) :
    enforcementProcedureMet officers false false = false ∧
      mayRefuseInspection false false = true := by
  simp [enforcementProcedureMet, mayRefuseInspection]

example : enforcementProcedureMet 2 false true = true := by decide
example : enforcementProcedureMet 1 true false = false := by decide
example : mayRefuseInspection false true = false := by decide
example : mayRefuseInspection false false = true := by decide

/- 原文
第十四条　旗县级以上市场监督管理部门查处生产、销售假冒伪劣商品行为的罚没收入，应当全部上缴财政。
-/

/- 旗县级以上市场监督管理部门查处相关行为所得罚没收入。罚没收入须全部上缴财政。金额采用同一最小货币单位记录。 -/
def remittanceMeetsRule (atOrAboveBannerCounty : Bool) (proceeds remitted : Nat) : Bool :=
  atOrAboveBannerCounty && decide (remitted = proceeds)

theorem partialRemittanceFails {proceeds remitted : Nat} (shortfall : remitted < proceeds) :
    remittanceMeetsRule true proceeds remitted = false := by
  simp [remittanceMeetsRule, Nat.ne_of_lt shortfall]

example : remittanceMeetsRule true 100 100 = true := by decide
example : remittanceMeetsRule true 100 99 = false := by decide
example : remittanceMeetsRule false 100 100 = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区查处生产和销售假冒伪劣商品行为的规定»
