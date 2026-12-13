import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《益阳市中心城区资江两岸风貌管控若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d
原文节选
第一条（节选）　本规定适用于本市中心城区资江两岸风貌的规划、建设及相关管理等活动。
直接适用与事项核对
-/
def check_f82e0f3bdfe6_1 : Rule :=
  ⟨none, "本市中心城区资江两岸风貌的规划、建设及相关管理等活动", .direct, "本规定", false⟩
theorem rule_f82e0f3bdfe6_1 (e : Evidence) :
    review check_f82e0f3bdfe6_1 e = expected check_f82e0f3bdfe6_1 ↔ applies check_f82e0f3bdfe6_1 e :=
  conclusion_iff check_f82e0f3bdfe6_1 e
example : tests check_f82e0f3bdfe6_1 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第二条（节选）　本条例适用于本市行政区域内城镇开发边界以外集体土地上农村村民住房的新建、改建、扩建及其监督管理。
直接适用与事项核对
-/
def check_22518f8f11f9_2 : Rule :=
  ⟨some "本市行政区域内", "城镇开发边界以外集体土地上农村村民住房的新建、改建、扩建及其监督管理", .direct, "本条例", false⟩
theorem rule_22518f8f11f9_2 (e : Evidence) :
    review check_22518f8f11f9_2 e = expected check_22518f8f11f9_2 ↔ applies check_22518f8f11f9_2 e :=
  conclusion_iff check_22518f8f11f9_2 e
example : tests check_22518f8f11f9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第三十六条（节选）　大通湖区管理委员会及其他国有农场、林场、渔场的住房建设管理，参照本条例有关规定实施。
参照执行与事项核对
-/
def check_22518f8f11f9_36 : Rule :=
  ⟨none, "大通湖区管理委员会及其他国有农场、林场、渔场的住房建设管理", .byReference, "本条例有关规定实施", true⟩
theorem rule_22518f8f11f9_36 (e : Evidence) :
    review check_22518f8f11f9_36 e = expected check_22518f8f11f9_36 ↔ applies check_22518f8f11f9_36 e :=
  conclusion_iff check_22518f8f11f9_36 e
example : tests check_22518f8f11f9_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第二条（节选）　市城市规划区内山体水体的规划、保护和管理，适用本条例。
直接适用与事项核对
-/
def check_0aa0c0866e5c_2 : Rule :=
  ⟨none, "市城市规划区内山体水体的规划、保护和管理", .direct, "本条例", false⟩
theorem rule_0aa0c0866e5c_2 (e : Evidence) :
    review check_0aa0c0866e5c_2 e = expected check_0aa0c0866e5c_2 ↔ applies check_0aa0c0866e5c_2 e :=
  conclusion_iff check_0aa0c0866e5c_2 e
example : tests check_0aa0c0866e5c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
