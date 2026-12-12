import Std

/- 《浙江省大气污染防治条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
-/

namespace LocalLaw.«浙江省».«本级».«浙江省大气污染防治条例»

/- 原文
第四十一条　运输和装卸煤炭、垃圾、渣土、砂石、土方、水泥、混凝土、砂浆等散装、流体物料的车辆，应当采取密闭或者其他措施，防止扬尘污染，并按照规定时间和路线行驶。
公安机关交通管理、交通运输、市容环境卫生等部门应当加强对运输散装、流体物料车辆的监管，依法查处违反前款规定的行为。
-/

/- 散装、流体物料运输车辆扬尘措施和通行要求。运输散装、流体物料的车辆应采取密闭或其他防扬尘措施，并按规定时间和路线行驶。 -/
def materialTransportComplies
    (sealed otherDustControl scheduledTime prescribedRoute : Bool) : Bool :=
  (sealed || otherDustControl) && scheduledTime && prescribedRoute

theorem materialTransportRequiresDustControlTimeAndRoute
    (sealed otherDustControl scheduledTime prescribedRoute : Bool) :
    materialTransportComplies sealed otherDustControl scheduledTime prescribedRoute = true ↔
      ((sealed = true ∨ otherDustControl = true) ∧ scheduledTime = true) ∧
        prescribedRoute = true := by
  simp [materialTransportComplies, Bool.and_eq_true, Bool.or_eq_true]

example : materialTransportComplies false true true true = true := rfl
example : materialTransportComplies true false true false = false := rfl
example : materialTransportComplies false false true true = false := rfl

/- 原文
第四十三条　配套设立专用烟道的居民住宅楼、商住综合楼，居民家庭和有关单位应当通过专用烟道排放油烟，不得封堵、改变专用烟道，不得直接向大气排放油烟。
未配套设立专用烟道的居民住宅楼，鼓励居民家庭安装油烟净化装置或者采取其他油烟净化措施，减少油烟排放。
-/

/- 配备专用烟道建筑的油烟排放。配有专用烟道的居民住宅楼和商住综合楼中，居民家庭和有关单位应经专用烟道排放油烟，且不得封堵或改变烟道、不得直接向大气排放。 -/
def flueDischargeComplies (usesFlue blocked altered directDischarge : Bool) : Bool :=
  usesFlue && !blocked && !altered && !directDischarge

theorem directDischargePrecludesFlueCompliance (usesFlue blocked altered : Bool) :
    flueDischargeComplies usesFlue blocked altered true = false := by
  simp [flueDischargeComplies]

example : flueDischargeComplies true false false false = true := rfl
example : flueDischargeComplies true false true false = false := rfl
example : flueDischargeComplies true false false true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省大气污染防治条例»
