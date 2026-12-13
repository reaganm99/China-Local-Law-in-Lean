import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第三十九条（节选）　本市行政区域内非政府投资建设和管理的公园，参照本条例执行。
参照执行与事项核对
-/
def check_ef5102b19337_39 : Rule :=
  ⟨some "本市行政区域内", "非政府投资建设和管理的公园", .byReference, "本条例执行", false⟩
theorem rule_ef5102b19337_39 (e : Evidence) :
    review check_ef5102b19337_39 e = expected check_ef5102b19337_39 ↔ applies check_ef5102b19337_39 e :=
  conclusion_iff check_ef5102b19337_39 e
example : tests check_ef5102b19337_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第八十八条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_8f14e4ea4198_88 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_8f14e4ea4198_88 (e : Evidence) :
    review check_8f14e4ea4198_88 e = expected check_8f14e4ea4198_88 ↔ applies check_8f14e4ea4198_88 e :=
  conclusion_iff check_8f14e4ea4198_88 e
example : tests check_8f14e4ea4198_88 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第二条（节选）　本市赤坎区、霞山区、麻章区、坡头区、湛江经济技术开发区的行政街、镇人民政府所在地建成区和其他实行城市化管理的区域的市容和环境卫生管理，适用本条例。
直接适用与事项核对
-/
def check_da9342de2aa1_2 : Rule :=
  ⟨none, "本市赤坎区、霞山区、麻章区、坡头区、湛江经济技术开发区的行政街、镇人民政府所在地建成区和其他实行城市化管理的区域的市容和环境卫生管理", .direct, "本条例", false⟩
theorem rule_da9342de2aa1_2 (e : Evidence) :
    review check_da9342de2aa1_2 e = expected check_da9342de2aa1_2 ↔ applies check_da9342de2aa1_2 e :=
  conclusion_iff check_da9342de2aa1_2 e
example : tests check_da9342de2aa1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第二条（节选）　湖光岩景区的保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_d16a7ba4c34c_2 : Rule :=
  ⟨none, "湖光岩景区的保护、利用和管理", .direct, "本条例", false⟩
theorem rule_d16a7ba4c34c_2 (e : Evidence) :
    review check_d16a7ba4c34c_2 e = expected check_d16a7ba4c34c_2 ↔ applies check_d16a7ba4c34c_2 e :=
  conclusion_iff check_d16a7ba4c34c_2 e
example : tests check_d16a7ba4c34c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
