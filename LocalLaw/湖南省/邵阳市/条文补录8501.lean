import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第二条（节选）　本条例适用于本行政区域内地方特色食品的文化传承、生产经营、产业发展及相关监督管理等活动。
直接适用与事项核对
-/
def check_94c339873187_2 : Rule :=
  ⟨none, "本行政区域内地方特色食品的文化传承、生产经营、产业发展及相关监督管理等活动", .direct, "本条例", false⟩
theorem rule_94c339873187_2 (e : Evidence) :
    review check_94c339873187_2 e = expected check_94c339873187_2 ↔ applies check_94c339873187_2 e :=
  conclusion_iff check_94c339873187_2 e
example : tests check_94c339873187_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第三十条（节选）　本市行政区域内乡、镇公园、广场及非政府投资建设管理的城市公园、广场的管理与服务，参照本条例执行。
参照执行与事项核对
-/
def check_fce4dcc2ca80_30 : Rule :=
  ⟨some "本市行政区域内", "乡、镇公园、广场及非政府投资建设管理的城市公园、广场的管理与服务", .byReference, "本条例执行", false⟩
theorem rule_fce4dcc2ca80_30 (e : Evidence) :
    review check_fce4dcc2ca80_30 e = expected check_fce4dcc2ca80_30 ↔ applies check_fce4dcc2ca80_30 e :=
  conclusion_iff check_fce4dcc2ca80_30 e
example : tests check_fce4dcc2ca80_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第二条（节选）　本条例适用于本市城市、县城规划区内种植和养护树木花草等城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_20e99a3c1324_2 : Rule :=
  ⟨none, "本市城市、县城规划区内种植和养护树木花草等城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_20e99a3c1324_2 (e : Evidence) :
    review check_20e99a3c1324_2 e = expected check_20e99a3c1324_2 ↔ applies check_20e99a3c1324_2 e :=
  conclusion_iff check_20e99a3c1324_2 e
example : tests check_20e99a3c1324_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《邵阳市崀山脐橙产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193249a62c238fe
原文节选
第一条（节选）　本条例适用于本市行政区域内崀山脐橙的种质资源开发与利用，种植、加工、销售，品牌建设、服务保障等及其监督管理活动。
直接适用与事项核对
-/
def check_225c2b875bbf_1 : Rule :=
  ⟨some "本市行政区域内", "崀山脐橙的种质资源开发与利用，种植、加工、销售，品牌建设、服务保障等及其监督管理活动", .direct, "本条例", false⟩
theorem rule_225c2b875bbf_1 (e : Evidence) :
    review check_225c2b875bbf_1 e = expected check_225c2b875bbf_1 ↔ applies check_225c2b875bbf_1 e :=
  conclusion_iff check_225c2b875bbf_1 e
example : tests check_225c2b875bbf_1 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
