import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第五十条（节选）　非住宅小区物业管理，参照本条例执行。
参照执行与事项核对
-/
def check_9f9e3262f5df_50 : Rule :=
  ⟨none, "非住宅小区物业管理", .byReference, "本条例执行", false⟩
theorem rule_9f9e3262f5df_50 (e : Evidence) :
    review check_9f9e3262f5df_50 e = expected check_9f9e3262f5df_50 ↔ applies check_9f9e3262f5df_50 e :=
  conclusion_iff check_9f9e3262f5df_50 e
example : tests check_9f9e3262f5df_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第二条（节选）　本条例适用于本行政区域内饮用水水源的保护和监督管理活动。
直接适用与事项核对
-/
def check_2700e951775a_2 : Rule :=
  ⟨none, "本行政区域内饮用水水源的保护和监督管理活动", .direct, "本条例", false⟩
theorem rule_2700e951775a_2 (e : Evidence) :
    review check_2700e951775a_2 e = expected check_2700e951775a_2 ↔ applies check_2700e951775a_2 e :=
  conclusion_iff check_2700e951775a_2 e
example : tests check_2700e951775a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
