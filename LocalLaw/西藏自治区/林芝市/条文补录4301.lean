import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第三十一条（节选）　禁止下列影响环境卫生的行为：（一）随地吐痰、便溺，乱扔果皮、纸屑和烟头等废弃物;（二）不按规定的时间、地点、方式处理垃圾；（三）运输垃圾、砂石、渣土、土方及灰浆等散装、流体物料的车辆，未采取密闭、遮盖或者其他措施防止物料遗撒；（四）将生活污水、油类等直接排入城市雨水管网；（五）其他可能影响市容环境卫生的行为。
逐项禁令核对
-/
def check_c6fdfacb15a4_31 : Rule := ⟨.prohibition, "禁止下列影响环境卫生的行为：", ["随地吐痰、便溺，乱扔果皮、纸屑和烟头等废弃物", "不按规定的时间、地点、方式处理垃圾", "运输垃圾、砂石、渣土、土方及灰浆等散装、流体物料的车辆，未采取密闭、遮盖或者其他措施防止物料遗撒", "将生活污水、油类等直接排入城市雨水管网", "其他可能影响市容环境卫生的行为"]⟩
theorem rule_c6fdfacb15a4_31 (e : Evidence) (k : Nat) (s : String) (h : check_c6fdfacb15a4_31.items[k]? = some s) :
    (review check_c6fdfacb15a4_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c6fdfacb15a4_31 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c6fdfacb15a4_31 e k s h, applicable check_c6fdfacb15a4_31 e k s h⟩
example : probes check_c6fdfacb15a4_31 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
