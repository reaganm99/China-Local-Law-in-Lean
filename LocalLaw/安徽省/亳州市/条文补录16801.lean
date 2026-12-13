import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第二条（节选）　本规定适用于市人民代表大会及其常务委员会对城乡建设与管理、环境保护、历史文化保护等方面的事项制定、修改、解释和废止法规的活动。
独立分句的直接适用与事项核对
-/
def check_e7a6107746f6_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会对城乡建设与管理、环境保护、历史文化保护等方面的事项制定、修改、解释和废止法规的活动", .direct, "本规定", false⟩
theorem rule_e7a6107746f6_2 (e : Evidence) :
    review check_e7a6107746f6_2 e = expected check_e7a6107746f6_2 ↔ applies check_e7a6107746f6_2 e :=
  conclusion_iff check_e7a6107746f6_2 e
example : tests check_e7a6107746f6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
