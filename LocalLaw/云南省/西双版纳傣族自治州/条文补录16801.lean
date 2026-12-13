import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第二条（节选）　自治州行政区域内病媒生物的预防控制及其监督管理等活动，适用本办法。
独立分句的直接适用与事项核对
-/
def check_060b251a21fb_2 : Rule :=
  ⟨some "自治州行政区域内", "病媒生物的预防控制及其监督管理等活动", .direct, "本办法", false⟩
theorem rule_060b251a21fb_2 (e : Evidence) :
    review check_060b251a21fb_2 e = expected check_060b251a21fb_2 ↔ applies check_060b251a21fb_2 e :=
  conclusion_iff check_060b251a21fb_2 e
example : tests check_060b251a21fb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
