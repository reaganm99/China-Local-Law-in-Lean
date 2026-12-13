import Std

/- 《邢台市工业企业大气污染防治条例》
邢台市人民代表大会常务委员会 · 索引公布日 2019-12-18，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市工业企业大气污染防治条例»

/- 原文
第十条　市、县级人民政府根据本行政区域内环境容量，可制定重点企业大气污染物排污总量控制方案，将重点大气污染物排污总量控制指标分配到排污单位，控制或逐步削减大气污染物的排放量，满足区域环境容量要求，并逐步达到环境空气质量标准。排污单位不得超过分配的总量控制指标排放大气污染物。
-/

/- 排污单位获分配总量控制指标后的排放上限。使用相同计量单位记录实际排放总量和已分配的总量控制指标，排放总量不得超过该指标 -/
def meetsAllocatedLimit (emitted allocated : Nat) : Prop := emitted ≤ allocated

theorem additional_emissions_exceed_limit {emitted additional allocated : Nat}
    (h : allocated - emitted < additional) :
    ¬ meetsAllocatedLimit (emitted + additional) allocated := by
  unfold meetsAllocatedLimit
  omega

example : meetsAllocatedLimit 40 40 := by
  unfold meetsAllocatedLimit
  decide

example : ¬ meetsAllocatedLimit 41 40 := by
  unfold meetsAllocatedLimit
  decide

/- 原文
第十四条　城市建成区、生态红线控制区内的高排放、高污染企业，应当逐步进行搬迁、改造或者转型、退出,加快破解重化围城。
-/

/- 城市建成区或生态红线控制区内高排放、高污染企业的措施义务。属于条文所指高排放、高污染企业且位于任一区域时，应逐步搬迁、改造、转型或退出 -/
def transitionMeasureMet (builtUp redLine coveredEnterprise relocated upgraded
    transformed exited : Bool) : Prop :=
  (builtUp = true ∨ redLine = true) → coveredEnterprise = true →
    relocated = true ∨ upgraded = true ∨ transformed = true ∨ exited = true

theorem covered_enterprise_requires_measure {builtUp redLine : Bool}
    (location : builtUp = true ∨ redLine = true) :
    ¬ transitionMeasureMet builtUp redLine true false false false false := by
  intro h
  have measures := h location rfl
  simp at measures

example : transitionMeasureMet false true true false false true false := by
  unfold transitionMeasureMet
  decide

example : ¬ transitionMeasureMet true false true false false false false := by
  unfold transitionMeasureMet
  decide

example : transitionMeasureMet false false true false false false false := by
  unfold transitionMeasureMet
  decide

end LocalLaw.«河北省».«邢台市».«邢台市工业企业大气污染防治条例»
