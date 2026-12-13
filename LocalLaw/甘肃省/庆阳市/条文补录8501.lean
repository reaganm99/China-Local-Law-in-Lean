import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第四十五条（节选）　本市行政区域内其他塬保护的各类活动，参照本条例执行。
参照执行与事项核对
-/
def check_56798317ad8d_45 : Rule :=
  ⟨some "本市行政区域内", "其他塬保护的各类活动", .byReference, "本条例执行", false⟩
theorem rule_56798317ad8d_45 (e : Evidence) :
    review check_56798317ad8d_45 e = expected check_56798317ad8d_45 ↔ applies check_56798317ad8d_45 e :=
  conclusion_iff check_56798317ad8d_45 e
example : tests check_56798317ad8d_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
