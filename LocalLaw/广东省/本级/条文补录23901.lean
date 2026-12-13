import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第二条（节选）　本条例适用于经国务院批准设立的中国（广东）自由贸易试验区（以下简称自贸试验区）。
本地文件明列的适用事项或地域
-/
def check_15853e7aa7af_2 : Rule :=
  ⟨none, "经国务院批准设立的中国（广东）自由贸易试验区（以下简称自贸试验区）", .direct, "本条例", false⟩
theorem rule_15853e7aa7af_2 (e : Evidence) :
    review check_15853e7aa7af_2 e = expected check_15853e7aa7af_2 ↔ applies check_15853e7aa7af_2 e :=
  conclusion_iff check_15853e7aa7af_2 e
example : tests check_15853e7aa7af_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第三条（节选）　本条例适用在本省行政区域内依法开发的商品房的预售行为及其管理。
本地文件明列的适用事项或地域
-/
def check_104061040fa4_3 : Rule :=
  ⟨some "在本省行政区域内", "依法开发的商品房的预售行为及其管理", .direct, "本条例", false⟩
theorem rule_104061040fa4_3 (e : Evidence) :
    review check_104061040fa4_3 e = expected check_104061040fa4_3 ↔ applies check_104061040fa4_3 e :=
  conclusion_iff check_104061040fa4_3 e
example : tests check_104061040fa4_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第二十六条（节选）　本条例第十条第二款、第十一条第一款、第十五条和第十九条的规定，适用于经营性文化设施。
本地文件明列的适用事项或地域
-/
def check_296539ecca20_26 : Rule :=
  ⟨none, "经营性文化设施", .direct, "本条例第十条第二款、第十一条第一款、第十五条和第十九条的规定", false⟩
theorem rule_296539ecca20_26 (e : Evidence) :
    review check_296539ecca20_26 e = expected check_296539ecca20_26 ↔ applies check_296539ecca20_26 e :=
  conclusion_iff check_296539ecca20_26 e
example : tests check_296539ecca20_26 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
