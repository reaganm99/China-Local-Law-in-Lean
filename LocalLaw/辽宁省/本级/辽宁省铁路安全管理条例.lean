import Std

/- 《辽宁省铁路安全管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-11-25，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省铁路安全管理条例»

/- 原文
第三十条　在道路与铁路并行路段，道路与铁路同步建设的，安全防撞等设施和警示标志的设置、管理和维护，由道路管理部门或者道路经营企业与铁路建设单位或者铁路运输企业按照公平合理的原则协商确定；道路建设在后的，安全防撞等设施和警示标志由道路管理部门或者道路经营企业负责设置、管理和维护；铁路建设在后的，安全防撞等设施和警示标志由铁路建设单位或者铁路运输企业负责设置，并按照规定移交道路管理部门或者道路经营企业管理和维护。
-/

/- 仅核对并行路段按建设先后的责任分配，协商内容、移交手续另核。同步建设由双方协商。道路后建由道路方负责。铁路后建由铁路方设置后移交道路方管理维护。 -/
inductive Timing where
  | simultaneous | roadLater | railLater
inductive Party where
  | negotiate | road | rail
  deriving DecidableEq

def parties (parallel : Bool) (timing : Timing) : Option (Party × Party) :=
  if !parallel then none else
    match timing with
    | .simultaneous => some (.negotiate, .negotiate)
    | .roadLater => some (.road, .road)
    | .railLater => some (.rail, .road)

theorem laterRailHandover (x y : Party) (h : parties true .railLater = some (x,y)) :
    x ≠ y := by
  cases x <;> cases y <;> simp_all [parties]
example : parties true .roadLater = some (.road, .road) := rfl
example : parties true .simultaneous = some (.negotiate, .negotiate) := rfl
example : parties false .railLater = none := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省铁路安全管理条例»
