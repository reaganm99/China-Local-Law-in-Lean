import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第五十四条（节选）　区域性投资公司、开展信用互助的农民专业合作社、社会众筹机构、地方各类交易场所参照适用本条例。
文内指定范围与参照适用
-/
def check_4f44de9d7fdf_54 : Rule :=
  ⟨none, "区域性投资公司、开展信用互助的农民专业合作社、社会众筹机构、地方各类交易场所", .byReference, "本条例", false⟩
theorem rule_4f44de9d7fdf_54 (e : Evidence) :
    review check_4f44de9d7fdf_54 e = expected check_4f44de9d7fdf_54 ↔ applies check_4f44de9d7fdf_54 e :=
  conclusion_iff check_4f44de9d7fdf_54 e
example : tests check_4f44de9d7fdf_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
