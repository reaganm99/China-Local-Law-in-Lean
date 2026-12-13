import Std

/- 《呼和浩特市地名管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市地名管理条例»

/- 原文
第十一条　新建住宅区、建筑物的门牌、楼牌、户牌号应当按照下列规定编排：
（一）门牌号码，东西走向的以东端为起点编排，南北走向的以北端为起点编排，其他走向偏东的以东端为起点，偏北的以北端为起点编排；西与北侧为单号，东与南侧为双号；
（二）楼牌号码，按自东向西或者自北向南的顺序编排。建筑物、住宅楼的单元门号按自东向西或者自北向南的顺序编排。户排号按楼层从下到上编排，同楼层从左到右编排。
-/

/- 第一项门牌编号。按道路走向决定起点，并按所在侧检查号码奇偶 -/
inductive Cardinal where
  | east | north | west | south
  deriving DecidableEq
inductive Alignment where
  | eastWest | northSouth | eastBiased | northBiased
def numberingStart : Alignment → Cardinal
  | .eastWest | .eastBiased => .east
  | .northSouth | .northBiased => .north
def doorNumberFits (alignment : Alignment) (start side : Cardinal) (number : Nat) : Prop :=
  start = numberingStart alignment ∧
    number % 2 = (match side with | .north | .west => 1 | .east | .south => 0)
theorem northSideEvenFails (alignment : Alignment) (start : Cardinal) (number : Nat)
    (even : number % 2 = 0) : ¬ doorNumberFits alignment start .north number := by
  intro fits
  have impossible : (0 : Nat) = 1 := even.symm.trans fits.2
  cases impossible
example : doorNumberFits .eastBiased .east .west 11 := by unfold doorNumberFits numberingStart; decide
example : ¬ doorNumberFits .northSouth .east .west 11 := by unfold doorNumberFits numberingStart; decide

/- 原文
第二十四条　下列地名标志应当按照规定位置设置：
（一）街、路、巷地名标志，在起止点及交叉处20米以内设置，相邻交叉处距离较长的，可以在中间增设路名标志。街、路地名标志应当设置在距地面3米处，巷地名标志应当设置在距地面2.4至2.6米处；
（二）门牌应当设置在门右侧墙上、距地面2米处；
（三）楼牌应当设置在楼外墙两侧、距地面4米处。
前款规定以外的其他地名标志，可以根据实际需要和环境条件，在适当的位置设置。
-/

/- 第一项常规设置位置。以厘米计量，街路巷基本设置点距离上限均为二十米，街路高度三米，巷标志高度二百四十至二百六十厘米 -/
inductive SignKind where
  | street | road | alley
def regularSignPlacement (kind : SignKind) (distanceCm heightCm : Nat) : Prop :=
  distanceCm ≤ 2000 ∧
    (match kind with | .street | .road => heightCm = 300
                     | .alley => 240 ≤ heightCm ∧ heightCm ≤ 260)
theorem distantAlleySignFails (distanceCm heightCm : Nat) (far : 2000 < distanceCm) :
    ¬ regularSignPlacement .alley distanceCm heightCm := by
  intro fits
  exact Nat.not_le_of_gt far fits.1
example : regularSignPlacement .alley 2000 260 := by unfold regularSignPlacement; decide
example : ¬ regularSignPlacement .alley 2000 261 := by unfold regularSignPlacement; decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市地名管理条例»


/- 《呼和浩特市地名管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市地名管理条例».Extra18

/- 原文
第十八条　符合本条例规定，经市和旗县区人民政府地名行政主管部门和专业部门公布的地名为标准地名。
-/

/- 标准地名公布条件。符合条例且经市与旗县区相关地名行政主管部门和专业部门公布的地名属标准地名。 -/
def hohhotStandardPlaceName (compliesWithRegulation publishedByRelevantPlaceNameAuthoritiesAndProfessionalDepartments : Bool) : Bool :=
  compliesWithRegulation && publishedByRelevantPlaceNameAuthoritiesAndProfessionalDepartments

theorem hohhotStandardPlaceNameIff (compliesWithRegulation publishedByRelevantPlaceNameAuthoritiesAndProfessionalDepartments : Bool) :
    hohhotStandardPlaceName compliesWithRegulation publishedByRelevantPlaceNameAuthoritiesAndProfessionalDepartments = true ↔ compliesWithRegulation = true ∧ publishedByRelevantPlaceNameAuthoritiesAndProfessionalDepartments = true := by
  simp [hohhotStandardPlaceName, Bool.and_eq_true]

example : hohhotStandardPlaceName true true = true := by decide
example : hohhotStandardPlaceName false true = false := by decide
example : hohhotStandardPlaceName true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市地名管理条例».Extra18
