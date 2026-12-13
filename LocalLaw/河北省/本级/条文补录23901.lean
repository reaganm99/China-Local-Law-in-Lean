import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第二条（节选）　本条例适用于经国务院批准设立的中国（河北）自由贸易试验区（以下简称自贸试验区），包括雄安片区、正定片区、曹妃甸片区和大兴机场片区（廊坊区域），以及根据自贸试验区建设和发展需要，报经国务院批准的自贸试验区扩展区域。
本地文件明列的适用事项或地域
-/
def check_655c23a0381a_2 : Rule :=
  ⟨none, "经国务院批准设立的中国（河北）自由贸易试验区（以下简称自贸试验区），包括雄安片区、正定片区、曹妃甸片区和大兴机场片区（廊坊区域），以及根据自贸试验区建设和发展需要，报经国务院批准的自贸试验区扩展区域", .direct, "本条例", false⟩
theorem rule_655c23a0381a_2 (e : Evidence) :
    review check_655c23a0381a_2 e = expected check_655c23a0381a_2 ↔ applies check_655c23a0381a_2 e :=
  conclusion_iff check_655c23a0381a_2 e
example : tests check_655c23a0381a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第二十五条（节选）　群众举报并经省人民政府审定以及省人民政府认为确需稽察的建设项目，适用本条例。
本地文件明列的适用事项或地域
-/
def check_a0af615bae36_25 : Rule :=
  ⟨none, "群众举报并经省人民政府审定以及省人民政府认为确需稽察的建设项目", .direct, "本条例", false⟩
theorem rule_a0af615bae36_25 (e : Evidence) :
    review check_a0af615bae36_25 e = expected check_a0af615bae36_25 ↔ applies check_a0af615bae36_25 e :=
  conclusion_iff check_a0af615bae36_25 e
example : tests check_a0af615bae36_25 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
