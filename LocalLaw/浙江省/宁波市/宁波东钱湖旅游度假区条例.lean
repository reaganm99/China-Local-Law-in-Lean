import Std

/- 《宁波东钱湖旅游度假区条例》
宁波市人民代表大会常务委员会 · 索引公布日 2008-12-12
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波东钱湖旅游度假区条例»

/- 原文
第十四条　除规划确定的工业区块外，度假区内不得新建、扩建工业项目。
-/

/- 度假区内工业项目。度假区内位于规划确定工业区块以外的新建、扩建工业项目属于本条禁止范围 -/
inductive IndustrialProjectWork where
  | newConstruction | expansion | other
  deriving DecidableEq

def industrialProjectProhibited (inResort inPlannedIndustrialBlock : Bool)
    (work : IndustrialProjectWork) : Prop :=
  inResort = true ∧ inPlannedIndustrialBlock = false ∧
    (work = .newConstruction ∨ work = .expansion)

theorem plannedBlockExcludesArticle14Ban (work : IndustrialProjectWork) :
    ¬ industrialProjectProhibited true true work := by
  intro h
  cases h.2.1

example : industrialProjectProhibited true false .expansion := by
  unfold industrialProjectProhibited
  decide

example : ¬ industrialProjectProhibited true true .newConstruction := by
  unfold industrialProjectProhibited
  decide

example : ¬ industrialProjectProhibited false false .newConstruction := by
  unfold industrialProjectProhibited
  decide

/- 原文
第十七条　度假区应当建设和改造排水设施，将污水管道全部接入城市污水集中处理设施。
度假区内禁止向东钱湖饮用水水源保护区内排放污水，已经设置的排污口，限期拆除。
-/

/- 第二款禁止排放污水。在度假区内向东钱湖饮用水水源保护区排放污水属于本款禁止范围 -/
def sewageDischargeProhibited (inResort intoDrinkingWaterProtectionArea isSewage : Bool) : Prop :=
  inResort = true ∧ intoDrinkingWaterProtectionArea = true ∧ isSewage = true

theorem outsideProtectedAreaExcludesDischargeBan (inResort : Bool) :
    ¬ sewageDischargeProhibited inResort false true := by
  intro h
  cases h.2.1

example : sewageDischargeProhibited true true true := by
  unfold sewageDischargeProhibited
  decide

example : ¬ sewageDischargeProhibited true false true := by
  unfold sewageDischargeProhibited
  decide

end LocalLaw.«浙江省».«宁波市».«宁波东钱湖旅游度假区条例»
