import Std

/- 《浙江省食品安全数字化追溯规定》
浙江省人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
-/

namespace LocalLaw.«浙江省».«本级».«浙江省食品安全数字化追溯规定»

/- 原文
第十五条　食品和食用农产品零售经营者、餐饮服务提供者应当在追溯食品、追溯食用农产品进货后二十四小时内，通过省食品安全追溯系统接收确认供货者推送的追溯信息。
-/

/- 进货后二十四小时内接收确认。食品和食用农产品零售经营者、餐饮服务提供者进货属于追溯范围的食品或食用农产品后，应在二十四小时内通过省系统接收确认供货者推送的信息。按进货后经过的秒数建模。 -/
def receiptConfirmationCompliant
    (coveredOperator traceablePurchase receivedAndConfirmed throughProvincialSystem : Bool)
    (secondsSinceReceipt : Nat) : Bool :=
  !(coveredOperator && traceablePurchase) ||
    (receivedAndConfirmed && throughProvincialSystem && decide (secondsSinceReceipt ≤ 24 * 60 * 60))

theorem offSystemConfirmationCannotFulfillDuty (secondsSinceReceipt : Nat) :
    receiptConfirmationCompliant true true true false secondsSinceReceipt = false := by
  simp [receiptConfirmationCompliant]

example : receiptConfirmationCompliant true true true true 86400 = true := by decide
example : receiptConfirmationCompliant true true true true 86401 = false := by decide
example : receiptConfirmationCompliant true true false true 86400 = false := by decide

/- 原文
第二十八条　本规定所称特大型餐饮服务经营者，是指加工经营场所使用面积超过三千平方米的餐饮服务经营者；大型餐饮服务经营者，是指加工经营场所使用面积在三千平方米以下超过五百平方米的餐饮服务经营者。
本规定所称集体用餐配送单位，是指主要服务于集体用餐单位，根据其订购要求，集中加工、分送食品但不提供就餐场所的餐饮服务提供者。
-/

/- 第一款餐饮服务经营者的面积分类。餐饮服务经营者的加工经营场所面积超过三千平方米为特大型，超过五百平方米且不超过三千平方米为大型。面积以平方米计，可以用分子和正分母表示非整数面积。 -/
inductive CateringSize where
  | large
  | extraLarge
  | belowLargeThreshold
  deriving DecidableEq

def cateringSize (squareMetresNumerator : Nat) (squareMetresDenominator : Nat)
    (_positiveDenominator : 0 < squareMetresDenominator) : CateringSize :=
  if 3000 * squareMetresDenominator < squareMetresNumerator then .extraLarge
  else if 500 * squareMetresDenominator < squareMetresNumerator then .large
  else .belowLargeThreshold

theorem threeThousandSquareMetresIsLarge (denominator : Nat)
    (positive : 0 < denominator) :
    cateringSize (3000 * denominator) denominator positive = .large := by
  have overFiveHundred : 500 * denominator < 3000 * denominator :=
    Nat.mul_lt_mul_of_pos_right (by decide) positive
  simp [cateringSize, overFiveHundred]

example : cateringSize 500 1 (by decide) = .belowLargeThreshold := by decide
example : cateringSize 1001 2 (by decide) = .large := by decide
example : cateringSize 6001 2 (by decide) = .extraLarge := by decide

end LocalLaw.«浙江省».«本级».«浙江省食品安全数字化追溯规定»
