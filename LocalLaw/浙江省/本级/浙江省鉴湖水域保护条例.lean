import Std

/- 《浙江省鉴湖水域保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2009-04-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
-/

namespace LocalLaw.«浙江省».«本级».«浙江省鉴湖水域保护条例»

/- 原文
第二条　鉴湖水域的保护范围分特别保护区和一般保护区：
（一）特别保护区：东起绍兴市市区东跨湖桥，西至绍兴县湖塘西跨湖桥之间的鉴湖主体水域，及其南侧一千米、北侧五百米内的水域，以及西郭水厂取水口与柯桥水厂取水口上游一千米、下游五百米内的水域。
（二）一般保护区：南池江、坡塘江、娄宫江、漓渚江、秋湖江、项里江、型塘江、夏履江、西小江等鉴湖上游水域；特别保护区北侧边界至萧甬铁路之间的下游水域；绍兴市城市建成区和绍兴县人民政府所在地镇建成区范围内属于鉴湖水系除特别保护区外的河道水域。
鉴湖水域沿岸的部分陆地列入一般保护区，其范围由省环境保护部门会同绍兴市人民政府和杭州市萧山区人民政府划定。
-/

/- 第一款第一项，两个水厂取水口周边水域。沿相应水道从取水口量起，上游不超过一千米或者下游不超过五百米的水域列入特别保护区 -/
inductive IntakeDirection where
  | upstream
  | downstream

def intakeWaterInSpecialZone (direction : IntakeDirection) (distanceMetres : Nat) : Prop :=
  match direction with
  | .upstream => distanceMetres ≤ 1000
  | .downstream => distanceMetres ≤ 500

theorem downstreamEligibleDistanceAlsoQualifiesUpstream (distanceMetres : Nat)
    (downstreamEligible : intakeWaterInSpecialZone .downstream distanceMetres) :
    intakeWaterInSpecialZone .upstream distanceMetres := by
  change distanceMetres ≤ 500 at downstreamEligible
  change distanceMetres ≤ 1000
  exact Nat.le_trans downstreamEligible (by decide)

example : intakeWaterInSpecialZone .upstream 1000 := by
  unfold intakeWaterInSpecialZone
  decide

example : ¬ intakeWaterInSpecialZone .downstream 501 := by
  unfold intakeWaterInSpecialZone
  decide

/- 原文
第三条　鉴湖特别保护区内的水质，应当达到国家规定的地面水环境质量标准的二类（含二类）水质以上标准；一般保护区内的水质应当达到国家规定的地面水环境质量标准的三类（含三类）水质以上标准。
-/

/- 两类保护区内水质标准。将国家地面水环境质量标准按从优到劣排序，特别保护区须达到二类及以上，一般保护区须达到三类及以上 -/
inductive ProtectionZone where
  | special
  | general

inductive WaterQualityClass where
  | classI
  | classII
  | classIII
  | classIV
  | classV
  | worseThanClassV

def meetsZoneWaterStandard (zone : ProtectionZone) (quality : WaterQualityClass) : Bool :=
  match zone, quality with
  | _, .classI | _, .classII | .general, .classIII => true
  | _, _ => false

theorem specialQualityMeetsGeneralStandard (quality : WaterQualityClass)
    (meetsSpecial : meetsZoneWaterStandard .special quality = true) :
    meetsZoneWaterStandard .general quality = true := by
  cases quality <;> simp [meetsZoneWaterStandard] at *

example : meetsZoneWaterStandard .special .classII = true := rfl
example : meetsZoneWaterStandard .special .classIII = false := rfl
example : meetsZoneWaterStandard .general .classIII = true := rfl

end LocalLaw.«浙江省».«本级».«浙江省鉴湖水域保护条例»
