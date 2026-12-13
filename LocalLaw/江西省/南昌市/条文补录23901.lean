import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第四十条（节选）　高新区内的高等院校、科研机构适用本条例第三十七条、第三十八条、第三十九条的规定；
本地文件明列的适用事项或地域
-/
def check_047e107cf487_40 : Rule :=
  ⟨none, "高新区内的高等院校、科研机构", .direct, "本条例第三十七条、第三十八条、第三十九条的规定", false⟩
theorem rule_047e107cf487_40 (e : Evidence) :
    review check_047e107cf487_40 e = expected check_047e107cf487_40 ↔ applies check_047e107cf487_40 e :=
  conclusion_iff check_047e107cf487_40 e
example : tests check_047e107cf487_40 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
