import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第二条（节选）　迪庆藏族自治州（以下简称“自治州”）行政区域内非物质文化遗产的保护，适用本条例。
文内指定范围与直接适用
-/
def check_5ec0b2def8e8_2 : Rule :=
  ⟨none, "迪庆藏族自治州（以下简称“自治州”）行政区域内非物质文化遗产的保护", .direct, "本条例", false⟩
theorem rule_5ec0b2def8e8_2 (e : Evidence) :
    review check_5ec0b2def8e8_2 e = expected check_5ec0b2def8e8_2 ↔ applies check_5ec0b2def8e8_2 e :=
  conclusion_iff check_5ec0b2def8e8_2 e
example : tests check_5ec0b2def8e8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
