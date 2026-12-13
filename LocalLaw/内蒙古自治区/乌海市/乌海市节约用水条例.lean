import Std

/- 《乌海市节约用水条例》
乌海市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市节约用水条例»

/- 原文
第二十三条　城镇生态绿化应当选用与气候条件相适应的耐旱型树木、花草，优先选育适生灌木。
生态绿化应当科学调控灌溉面积，采用滴灌、微灌等高效节水灌溉方式，不得采用漫灌等高耗水灌溉方式，普及智能化灌溉管理，推广智能化精准灌溉。
-/

/- 生态绿化灌溉方式。灌溉须采用高效节水方式，并禁止高耗水方式。 -/
def irrigationMethodConforms (waterEfficient highConsumption : Bool) : Bool :=
  waterEfficient && !highConsumption

theorem highConsumptionBarsIrrigation (efficient : Bool) :
    irrigationMethodConforms efficient true = false := by
  cases efficient <;> rfl

example : irrigationMethodConforms true false = true := by decide
example : irrigationMethodConforms false false = false := by decide

/- 原文
第三十六条　违反本条例第三十一条第二款的规定，用水实行包费制的，由市、区人民政府水行政主管部门责令责任单位限期改正；逾期未改正的，按照每包费一户二百元以上五百元以下的标准处以罚款。
-/

/- 包费制超期未整改的罚款。实行包费制且经责令限期改正而逾期未改正时，罚款按包费户数计，每户二百至五百元。 -/
def validPackageFeeFine (packageFee correctionOverdue : Bool)
    (households rate total : Nat) : Prop :=
  packageFee = true ∧ correctionOverdue = true ∧
    200 ≤ rate ∧ rate ≤ 500 ∧ total = households * rate

theorem packageFeeRateMinimum {packageFee overdue : Bool} {households rate total : Nat}
    (valid : validPackageFeeFine packageFee overdue households rate total) :
    200 ≤ rate := valid.2.2.1

example : validPackageFeeFine true true 4 500 2000 := by
  unfold validPackageFeeFine
  decide
example : ¬ validPackageFeeFine true false 4 500 2000 := by
  unfold validPackageFeeFine
  decide
example : ¬ validPackageFeeFine true true 4 501 2004 := by
  unfold validPackageFeeFine
  decide

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市节约用水条例»
