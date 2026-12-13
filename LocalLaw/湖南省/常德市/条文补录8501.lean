import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第二条（节选）　本条例适用于本市行政区域内城镇开发边界以外集体土地上农村村民住房的新建、改建、扩建及其监督管理。
直接适用与事项核对
-/
def check_b4cd5f3e43f3_2 : Rule :=
  ⟨some "本市行政区域内", "城镇开发边界以外集体土地上农村村民住房的新建、改建、扩建及其监督管理", .direct, "本条例", false⟩
theorem rule_b4cd5f3e43f3_2 (e : Evidence) :
    review check_b4cd5f3e43f3_2 e = expected check_b4cd5f3e43f3_2 ↔ applies check_b4cd5f3e43f3_2 e :=
  conclusion_iff check_b4cd5f3e43f3_2 e
example : tests check_b4cd5f3e43f3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第三十六条（节选）　本市街道办事处辖区内农村村民以及国有农场、林场、渔场职工住房建设的监督管理，参照本条例的相关规定执行。
参照执行与事项核对
-/
def check_b4cd5f3e43f3_36 : Rule :=
  ⟨none, "本市街道办事处辖区内农村村民以及国有农场、林场、渔场职工住房建设的监督管理", .byReference, "本条例的相关规定执行", true⟩
theorem rule_b4cd5f3e43f3_36 (e : Evidence) :
    review check_b4cd5f3e43f3_36 e = expected check_b4cd5f3e43f3_36 ↔ applies check_b4cd5f3e43f3_36 e :=
  conclusion_iff check_b4cd5f3e43f3_36 e
example : tests check_b4cd5f3e43f3_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第二条（节选）　本条例适用于常德市国土空间总体规划确定的中心城区范围内的江、河、湖、库、渠、湿地等地表水体的环境保护。
直接适用与事项核对
-/
def check_9be2a5f6bec0_2 : Rule :=
  ⟨none, "常德市国土空间总体规划确定的中心城区范围内的江、河、湖、库、渠、湿地等地表水体的环境保护", .direct, "本条例", false⟩
theorem rule_9be2a5f6bec0_2 (e : Evidence) :
    review check_9be2a5f6bec0_2 e = expected check_9be2a5f6bec0_2 ↔ applies check_9be2a5f6bec0_2 e :=
  conclusion_iff check_9be2a5f6bec0_2 e
example : tests check_9be2a5f6bec0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
