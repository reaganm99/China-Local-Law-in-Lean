import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第二条（节选）　本条例适用于本市供水、用水及相关管理活动。
独立分句的直接适用与事项核对
-/
def check_4e2181b9fd90_2 : Rule :=
  ⟨none, "本市供水、用水及相关管理活动", .direct, "本条例", false⟩
theorem rule_4e2181b9fd90_2 (e : Evidence) :
    review check_4e2181b9fd90_2 e = expected check_4e2181b9fd90_2 ↔ applies check_4e2181b9fd90_2 e :=
  conclusion_iff check_4e2181b9fd90_2 e
example : tests check_4e2181b9fd90_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第二条（节选）　本市行政区域内的养犬行为以及对养犬的管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_c559b71113f0_2 : Rule :=
  ⟨some "本市行政区域内", "的养犬行为以及对养犬的管理活动", .direct, "本条例", false⟩
theorem rule_c559b71113f0_2 (e : Evidence) :
    review check_c559b71113f0_2 e = expected check_c559b71113f0_2 ↔ applies check_c559b71113f0_2 e :=
  conclusion_iff check_c559b71113f0_2 e
example : tests check_c559b71113f0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第二条（节选）　本办法适用于本市地方性法规的制定、修改、废止和相关活动。
独立分句的直接适用与事项核对
-/
def check_c864b564e634_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、废止和相关活动", .direct, "本办法", false⟩
theorem rule_c864b564e634_2 (e : Evidence) :
    review check_c864b564e634_2 e = expected check_c864b564e634_2 ↔ applies check_c864b564e634_2 e :=
  conclusion_iff check_c864b564e634_2 e
example : tests check_c864b564e634_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第二条（节选）　本规定适用于本市行政区域内烟花爆竹制品的生产、经营、储存、运输、携带、燃放等安全管理活动。
独立分句的直接适用与事项核对
-/
def check_f869bbc21598_2 : Rule :=
  ⟨some "本市行政区域内", "烟花爆竹制品的生产、经营、储存、运输、携带、燃放等安全管理活动", .direct, "本规定", false⟩
theorem rule_f869bbc21598_2 (e : Evidence) :
    review check_f869bbc21598_2 e = expected check_f869bbc21598_2 ↔ applies check_f869bbc21598_2 e :=
  conclusion_iff check_f869bbc21598_2 e
example : tests check_f869bbc21598_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广州市野生动物放生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8
原文节选
第二条（节选）　本规定适用于本市行政区域内野生动物的放生行为及其监督管理活动。
独立分句的直接适用与事项核对
-/
def check_6e6f504ab947_2 : Rule :=
  ⟨some "本市行政区域内", "野生动物的放生行为及其监督管理活动", .direct, "本规定", false⟩
theorem rule_6e6f504ab947_2 (e : Evidence) :
    review check_6e6f504ab947_2 e = expected check_6e6f504ab947_2 ↔ applies check_6e6f504ab947_2 e :=
  conclusion_iff check_6e6f504ab947_2 e
example : tests check_6e6f504ab947_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
