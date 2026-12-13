import Std

/- 《辽宁省道路运输管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-11-17，施行日 2023-11-17
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省道路运输管理条例»

/- 原文
第二十五条　旅游客运按照营运方式分为定线旅游客运和非定线旅游客运。
定线旅游客运按照客运班车管理，并按照批准的线路行驶，在核定的发车点、旅游点停靠。非定线旅游客运按照客运包车管理。
-/

/- 仅核对旅游客运管理类别及定线客运行驶停靠条件。定线按班车管理，线路须经批准并在核定点停靠。非定线按包车管理。 -/
inductive Management where
  | regular | chartered
  deriving DecidableEq

def tourRouteOK (fixed : Bool) (kind : Management) (approvedRoute approvedStops : Bool) : Bool :=
  if fixed then decide (kind = .regular) && approvedRoute && approvedStops
  else decide (kind = .chartered)

theorem lineNeedsApprovedRoute (kind : Management) : tourRouteOK true kind false true = false := by
  simp [tourRouteOK]
example : tourRouteOK true .regular true true = true := rfl
example : tourRouteOK true .chartered true true = false := rfl
example : tourRouteOK false .chartered false false = true := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省道路运输管理条例»
