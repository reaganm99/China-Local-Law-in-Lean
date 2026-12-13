import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第二条（节选）　本条例适用于本市城市规划区内种植和养护树木花草等绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_31bf17b1427c_2 : Rule :=
  ⟨some "本市城市规划区内", "种植和养护树木花草等绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_31bf17b1427c_2 (e : Evidence) :
    review check_31bf17b1427c_2 e = expected check_31bf17b1427c_2 ↔ applies check_31bf17b1427c_2 e :=
  conclusion_iff check_31bf17b1427c_2 e
example : tests check_31bf17b1427c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第二条（节选）　本条例适用于本市城市建成区和县（区）实行城市化管理的区域。
直接适用与事项核对
-/
def check_aca150766727_2 : Rule :=
  ⟨none, "本市城市建成区和县（区）实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_aca150766727_2 (e : Evidence) :
    review check_aca150766727_2 e = expected check_aca150766727_2 ↔ applies check_aca150766727_2 e :=
  conclusion_iff check_aca150766727_2 e
example : tests check_aca150766727_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第六十八条（节选）　未实现城市化管理的区域可参照本办法执行。
可选参照与事项核对
-/
def check_aca150766727_68 : Rule :=
  ⟨none, "未实现城市化管理的区域", .optional, "本办法执行", false⟩
theorem rule_aca150766727_68 (e : Evidence) :
    review check_aca150766727_68 e = expected check_aca150766727_68 ↔ applies check_aca150766727_68 e :=
  conclusion_iff check_aca150766727_68 e
example : tests check_aca150766727_68 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
