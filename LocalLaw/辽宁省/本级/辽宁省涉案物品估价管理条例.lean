import Std

/- 《辽宁省涉案物品估价管理条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128690f0f27b4
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省涉案物品估价管理条例»

/- 原文
第十条　估价机构受理委托后，应当指定3名以上估价人员组成估价小组，根据涉案物品的类别，可以聘请有关专业人员参与估价。
-/

/- 估价委托受理后的人员指定。受理后应指定至少三名估价人员，另可按物品类别聘请有关专业人员 -/
def meetsGroupMinimum (designatedAppraisers : Nat) : Prop :=
  3 ≤ designatedAppraisers

theorem twoAppraisersInsufficient {designatedAppraisers : Nat}
    (few : designatedAppraisers ≤ 2) : ¬ meetsGroupMinimum designatedAppraisers := by
  unfold meetsGroupMinimum
  omega

example : meetsGroupMinimum 3 := by
  unfold meetsGroupMinimum
  decide
example : ¬ meetsGroupMinimum 2 := by
  unfold meetsGroupMinimum
  decide

/- 原文
第十三条　估价机构对涉案物品必须根据作案时和罚没物收缴时以及纠纷物委托估价时的当地同类物价格、质量状况和新旧程度，按质估价。
-/

/- 同类物当地价格的取时。案发物品取作案时，罚没物取收缴时，纠纷物取委托估价时 -/
inductive ItemContext where
  | offense
  | confiscation
  | dispute

inductive PriceReferenceTime where
  | offense
  | collection
  | appraisalCommission
  deriving DecidableEq

def priceReferenceTime : ItemContext → PriceReferenceTime
  | .offense => .offense
  | .confiscation => .collection
  | .dispute => .appraisalCommission

theorem collectionTimeExactlyForConfiscated (context : ItemContext) :
    priceReferenceTime context = .collection ↔ context = .confiscation := by
  cases context <;> simp [priceReferenceTime]

example : priceReferenceTime .dispute = .appraisalCommission := rfl
example : priceReferenceTime .offense ≠ .collection := by
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省涉案物品估价管理条例»
