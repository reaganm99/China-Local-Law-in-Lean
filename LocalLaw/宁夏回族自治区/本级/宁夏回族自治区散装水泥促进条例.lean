import Std

/- 《宁夏回族自治区散装水泥促进条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2013-11-27，施行日 2014-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区散装水泥促进条例»

/- 原文
第十条　新建、扩建、改建水泥生产项目，应当按照散装水泥发放能力不低于百分之七十的标准进行设计和建设。
-/

/- 水泥生产项目设计与建设。对新建、扩建和改建项目分别检查散装水泥发放能力下限。 -/
inductive CementProjectKind where
  | newBuild | expansion | renovation | other

def meetsDispatchStandard (kind : CementProjectKind) (dispatchPercent : Nat) : Prop :=
  match kind with
  | .newBuild | .expansion | .renovation => 70 ≤ dispatchPercent
  | .other => True

theorem below_threshold_fails (kind : CementProjectKind) (dispatchPercent : Nat)
    (covered : kind ≠ .other) (below : dispatchPercent < 70) :
    ¬ meetsDispatchStandard kind dispatchPercent := by
  cases kind with
  | newBuild => exact Nat.not_le_of_lt below
  | expansion => exact Nat.not_le_of_lt below
  | renovation => exact Nat.not_le_of_lt below
  | other => exact False.elim (covered rfl)

example : meetsDispatchStandard .expansion 70 := by unfold meetsDispatchStandard; decide
example : ¬ meetsDispatchStandard .renovation 69 := by unfold meetsDispatchStandard; decide

/- 原文
第十六条　违反本条例第十一条规定，预拌混凝土和预拌砂浆生产企业使用袋装水泥进行生产的，由县级以上人民政府散装水泥主管部门责令限期改正；逾期不改正的，按照使用袋装水泥量处以每吨一百元罚款。
-/

/- 预拌混凝土和预拌砂浆生产企业违规使用袋装水泥。按违规、逾期未改正两个条件区分限期改正和罚款，金额按整吨用量计算。 -/
def cementEnforcement (coveredProducer usedBagged overdueUncorrected : Bool)
    (baggedTonnes : Nat) : Bool × Option Nat :=
  let violation := coveredProducer && usedBagged
  (violation, if violation && overdueUncorrected then some (100 * baggedTonnes) else none)

theorem timely_correction_avoids_fine (baggedTonnes : Nat) :
    cementEnforcement true true false baggedTonnes = (true, none) := rfl

example : cementEnforcement true true true 6 = (true, some 600) := rfl
example : cementEnforcement true false true 6 = (false, none) := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区散装水泥促进条例»
