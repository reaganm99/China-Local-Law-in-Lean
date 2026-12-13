import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第六十三条（节选）　本市行政区域内农（林）场居民点的规划管理，参照本条例执行。
参照执行与事项核对
-/
def check_d03d68c0bed9_63 : Rule :=
  ⟨some "本市行政区域内", "农（林）场居民点的规划管理", .byReference, "本条例执行", false⟩
theorem rule_d03d68c0bed9_63 (e : Evidence) :
    review check_d03d68c0bed9_63 e = expected check_d03d68c0bed9_63 ↔ applies check_d03d68c0bed9_63 e :=
  conclusion_iff check_d03d68c0bed9_63 e
example : tests check_d03d68c0bed9_63 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
