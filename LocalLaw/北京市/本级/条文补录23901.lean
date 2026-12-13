import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第二条（节选）　本条例适用于本市行政区域内居住的由国家正式认定的除汉族以外的各民族。
本地文件明列的适用事项或地域
-/
def check_3a418b23f3a3_2 : Rule :=
  ⟨some "本市行政区域内", "居住的由国家正式认定的除汉族以外的各民族", .direct, "本条例", false⟩
theorem rule_3a418b23f3a3_2 (e : Evidence) :
    review check_3a418b23f3a3_2 e = expected check_3a418b23f3a3_2 ↔ applies check_3a418b23f3a3_2 e :=
  conclusion_iff check_3a418b23f3a3_2 e
example : tests check_3a418b23f3a3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第二条（节选）　本条例适用于经国务院批准设立的北京经济技术开发区（以下简称开发区）。
本地文件明列的适用事项或地域
-/
def check_a4db9d566f2a_2 : Rule :=
  ⟨none, "经国务院批准设立的北京经济技术开发区（以下简称开发区）", .direct, "本条例", false⟩
theorem rule_a4db9d566f2a_2 (e : Evidence) :
    review check_a4db9d566f2a_2 e = expected check_a4db9d566f2a_2 ↔ applies check_a4db9d566f2a_2 e :=
  conclusion_iff check_a4db9d566f2a_2 e
example : tests check_a4db9d566f2a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
