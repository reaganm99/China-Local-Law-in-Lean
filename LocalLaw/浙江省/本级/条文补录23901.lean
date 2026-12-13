import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第二条（节选）　本条例适用于经国务院批准设立的中国（浙江）自由贸易试验区（以下简称自贸试验区），包括舟山片区、宁波片区、杭州片区和金义片区。
本地文件明列的适用事项或地域
-/
def check_908c937e56f6_2 : Rule :=
  ⟨none, "经国务院批准设立的中国（浙江）自由贸易试验区（以下简称自贸试验区），包括舟山片区、宁波片区、杭州片区和金义片区", .direct, "本条例", false⟩
theorem rule_908c937e56f6_2 (e : Evidence) :
    review check_908c937e56f6_2 e = expected check_908c937e56f6_2 ↔ applies check_908c937e56f6_2 e :=
  conclusion_iff check_908c937e56f6_2 e
example : tests check_908c937e56f6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第八十条（节选）　本条例关于研究开发机构、高等学校的规定，适用于政府设立的医疗卫生机构。
本地文件明列的适用事项或地域
-/
def check_84498656d85e_80 : Rule :=
  ⟨none, "政府设立的医疗卫生机构", .direct, "本条例关于研究开发机构、高等学校的规定", false⟩
theorem rule_84498656d85e_80 (e : Evidence) :
    review check_84498656d85e_80 e = expected check_84498656d85e_80 ↔ applies check_84498656d85e_80 e :=
  conclusion_iff check_84498656d85e_80 e
example : tests check_84498656d85e_80 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
