import Std

/- 《邯郸市基本农田保护管理规定》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287cba7f3839
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市基本农田保护管理规定»

/- 原文
第十七条　缴纳占用基本农田保护区耕地造地费标准为：
（一）三级基本农田缴纳征占土地实际价格的30％至60％；
（二）二级基本农田缴纳征占土地实际价格的60％至80％；
（三）一级基本农田缴纳征占土地实际价格的80％至100％。
征占土地实际价格是指土地补偿费、安置补助费、地面附着物补偿费、青苗补偿费之和。
-/

/- 造地费的实际价格基数和分级费率。实际价格等于四项补偿及补助费用之和；一、二、三级的费率区间依次为80%至100%、60%至80%、30%至60%，均含端点 -/
inductive FarmlandGrade where
  | first | second | third

def actualLandPrice (land resettlement attachments seedlings : Nat) : Nat :=
  land + resettlement + attachments + seedlings

def landCreationRateBounds : FarmlandGrade → Nat × Nat
  | .first => (80, 100)
  | .second => (60, 80)
  | .third => (30, 60)

def feeWithinBounds (grade : FarmlandGrade) (price feeTimes100 : Nat) : Prop :=
  let (low, high) := landCreationRateBounds grade
  low * price ≤ feeTimes100 ∧ feeTimes100 ≤ high * price

theorem eightyPercentAppliesToFirstAndSecondGrades (price : Nat) (positive : 0 < price) :
    feeWithinBounds .first price (80 * price) ∧
    feeWithinBounds .second price (80 * price) ∧
    ¬ feeWithinBounds .third price (80 * price) := by
  simp only [feeWithinBounds, landCreationRateBounds]
  omega

example : feeWithinBounds .second (actualLandPrice 40 20 30 10) 8000 := by
  unfold feeWithinBounds landCreationRateBounds actualLandPrice
  decide
example : ¬ feeWithinBounds .third (actualLandPrice 40 20 30 10) 8000 := by
  unfold feeWithinBounds landCreationRateBounds actualLandPrice
  decide

/- 原文
第十八条　不能开垦同等数量和质量的基本农田、又不缴纳占用基本农田保护区耕地造地费的，不予办理建设用地批准手续。
-/

/- 建设用地批准手续的不予办理条件。只有无法开垦同等数量和质量的基本农田且未缴纳造地费时，本条所列障碍成立 -/
def article18ApprovalBar (canMatchQuantity canMatchQuality paidFee : Bool) : Bool :=
  !(canMatchQuantity && canMatchQuality) && !paidFee

theorem paymentRemovesArticle18Bar (quantity quality : Bool) :
    article18ApprovalBar quantity quality true = false := by
  simp [article18ApprovalBar]

example : article18ApprovalBar true false false = true := by decide
example : article18ApprovalBar false false true = false := by decide
example : article18ApprovalBar true true false = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市基本农田保护管理规定»
