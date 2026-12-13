import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第七十条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_2a8025cadf57_70 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_2a8025cadf57_70 (e : Evidence) :
    review check_2a8025cadf57_70 e = expected check_2a8025cadf57_70 ↔ applies check_2a8025cadf57_70 e :=
  conclusion_iff check_2a8025cadf57_70 e
example : tests check_2a8025cadf57_70 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第二条（节选）　本条例适用于城镇开发边界外村庄的规划建设管理活动。
直接适用与事项核对
-/
def check_598401ebae92_2 : Rule :=
  ⟨none, "城镇开发边界外村庄的规划建设管理活动", .direct, "本条例", false⟩
theorem rule_598401ebae92_2 (e : Evidence) :
    review check_598401ebae92_2 e = expected check_598401ebae92_2 ↔ applies check_598401ebae92_2 e :=
  conclusion_iff check_598401ebae92_2 e
example : tests check_598401ebae92_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第二条（节选）　石材采掘的污染防治，不适用本条例。
排除适用与事项核对
-/
def check_4f588c050059_2 : Rule :=
  ⟨none, "石材采掘的污染防治", .exclude, "本条例", false⟩
theorem rule_4f588c050059_2 (e : Evidence) :
    review check_4f588c050059_2 e = expected check_4f588c050059_2 ↔ applies check_4f588c050059_2 e :=
  conclusion_iff check_4f588c050059_2 e
example : tests check_4f588c050059_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第二条（节选）　本条例适用于磨刀山遗址的保护、管理、利用以及相关监督管理等活动。
直接适用与事项核对
-/
def check_ff5339fdfd24_2 : Rule :=
  ⟨none, "磨刀山遗址的保护、管理、利用以及相关监督管理等活动", .direct, "本条例", false⟩
theorem rule_ff5339fdfd24_2 (e : Evidence) :
    review check_ff5339fdfd24_2 e = expected check_ff5339fdfd24_2 ↔ applies check_ff5339fdfd24_2 e :=
  conclusion_iff check_ff5339fdfd24_2 e
example : tests check_ff5339fdfd24_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第二条（节选）　郁南无核黄皮种质资源保护、种植、贮藏、运输、加工、销售、品牌建设与保护、产业扶持与服务等活动，适用本条例。
直接适用与事项核对
-/
def check_1f38f23d24cc_2 : Rule :=
  ⟨none, "郁南无核黄皮种质资源保护、种植、贮藏、运输、加工、销售、品牌建设与保护、产业扶持与服务等活动", .direct, "本条例", false⟩
theorem rule_1f38f23d24cc_2 (e : Evidence) :
    review check_1f38f23d24cc_2 e = expected check_1f38f23d24cc_2 ↔ applies check_1f38f23d24cc_2 e :=
  conclusion_iff check_1f38f23d24cc_2 e
example : tests check_1f38f23d24cc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
