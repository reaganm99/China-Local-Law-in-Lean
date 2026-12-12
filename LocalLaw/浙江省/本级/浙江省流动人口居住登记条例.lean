import Std

/- 《浙江省流动人口居住登记条例》
浙江省人民代表大会常务委员会 · 索引公布日 2016-03-31
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
-/

namespace LocalLaw.«浙江省».«本级».«浙江省流动人口居住登记条例»

/- 原文
第十六条　流动人口在居住地居住半年以上，符合有合法稳定就业、合法稳定住所、连续就读条件之一的，可以依照本条例规定申领《浙江省居住证》。
前款规定的居住时间自申报居住登记之日起计算。属于居住地县级以上人民政府规定的投资创业、引进人才的，申领《浙江省居住证》不受前款规定限制。
-/

/- 居住证普通申领条件及例外。自申报居住登记之日起居住满半年，并具备合法稳定就业、合法稳定住所或连续就读之一；符合居住地县级以上人民政府所定投资创业或引进人才情形的免受上述限制 -/
def permitEligible (months : Nat) (employment housing study exceptionApplies : Bool) : Bool :=
  exceptionApplies || (decide (6 ≤ months) && (employment || housing || study))

theorem eligibilityUnderSixMonths (months : Nat) (short : months < 6)
    (employment housing study exceptionApplies : Bool) :
    permitEligible months employment housing study exceptionApplies = exceptionApplies := by
  simp [permitEligible, Nat.not_le_of_gt short]

example : permitEligible 6 false true false false = true := by decide
example : permitEligible 5 true true true false = false := by decide
example : permitEligible 0 false false false true = true := by decide

/- 原文
第十七条　申领《浙江省居住证》，应当向居住地公安派出所或者受公安机关委托的服务管理机构提交本人有效身份证件或者身份证明、相片，就业、居住或者就读的证明材料。
-/

/- 居住证申请提交材料。提交有效身份证件或者身份证明、相片，以及就业、居住或者就读的证明材料 -/
def permitMaterials (identityDocument identityProof photo employment housing study : Bool) : Bool :=
  (identityDocument || identityProof) && photo && (employment || housing || study)

theorem materialsWithIdentityProofAndPhoto (employment housing study : Bool) :
    permitMaterials false true true employment housing study = true ↔
      employment = true ∨ housing = true ∨ study = true := by
  cases employment <;> cases housing <;> cases study <;> decide

example : permitMaterials false true true false false true = true := by decide
example : permitMaterials true false false true true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省流动人口居住登记条例»
