import Std

/- 《茂名市高州水库水质保护条例》
茂名市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市高州水库水质保护条例»

/- 原文
第十三条　饮用水水源一级保护区、二级保护区、准保护区的水质，适用《地表水环境质量标准》Ⅱ类水质标准；集雨区域保护区的水质，适用《地表水环境质量标准》Ⅲ类水质标准。
-/

/- 分区适用地表水水质类别。饮用水水源一级、二级及准保护区适用Ⅱ类标准，集雨区域保护区适用Ⅲ类标准 -/
inductive ProtectionZone where
  | primary | secondary | quasi | catchment
  deriving DecidableEq

inductive WaterStandard where
  | classII | classIII
  deriving DecidableEq

def applicableStandard (zone : ProtectionZone) : WaterStandard :=
  match zone with
  | .primary | .secondary | .quasi => .classII
  | .catchment => .classIII

theorem catchmentAndPrimaryStandardsDiffer :
    applicableStandard .catchment ≠ applicableStandard .primary := by decide

example : applicableStandard .quasi = .classII := by decide
example : applicableStandard .catchment ≠ .classII := by decide

/- 原文
第四十一条　条例自2017年3月1日起施行。
-/

/- 施行日。按公历日期的年月日顺序核对原文规定的2017年3月1日起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachedCommencement (date : Nat) : Prop :=
  20170301 ≤ date

theorem commencementBoundary :
    reachedCommencement 20170301 ∧ ¬ reachedCommencement 20170228 := by
  unfold reachedCommencement
  decide

example : reachedCommencement 20170301 := by unfold reachedCommencement; decide
example : ¬ reachedCommencement 20170228 := by unfold reachedCommencement; decide

end LocalLaw.«广东省».«茂名市».«茂名市高州水库水质保护条例»
