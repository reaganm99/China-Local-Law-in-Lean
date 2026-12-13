import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第六十六条（节选）　非住宅的物业管理及其监督可以参照本条例有关规定执行。
可选参照与事项核对
-/
def check_c919c7221288_66 : Rule :=
  ⟨none, "非住宅的物业管理及其监督", .optional, "本条例有关规定执行", true⟩
theorem rule_c919c7221288_66 (e : Evidence) :
    review check_c919c7221288_66 e = expected check_c919c7221288_66 ↔ applies check_c919c7221288_66 e :=
  conclusion_iff check_c919c7221288_66 e
example : tests check_c919c7221288_66 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .unused, .pending] := by rfl

end LocalLaw.Supplement
