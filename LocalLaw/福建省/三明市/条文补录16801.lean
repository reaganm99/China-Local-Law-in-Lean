import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，常务委员会审查市人民政府报请备案规章，适用本条例。
独立分句的直接适用与事项核对
-/
def check_098a6b3f1848_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，常务委员会审查市人民政府报请备案规章", .direct, "本条例", false⟩
theorem rule_098a6b3f1848_2 (e : Evidence) :
    review check_098a6b3f1848_2 e = expected check_098a6b3f1848_2 ↔ applies check_098a6b3f1848_2 e :=
  conclusion_iff check_098a6b3f1848_2 e
example : tests check_098a6b3f1848_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第二条（节选）　本条例适用于泰宁县（以下简称县）行政区域内名城的保护、利用等活动，具体保护范围由名城保护规划确定并公布。
独立分句的直接适用与事项核对
-/
def check_f75aaeb10db0_2 : Rule :=
  ⟨none, "泰宁县（以下简称县）行政区域内名城的保护、利用等活动，具体保护范围由名城保护规划确定并公布", .direct, "本条例", false⟩
theorem rule_f75aaeb10db0_2 (e : Evidence) :
    review check_f75aaeb10db0_2 e = expected check_f75aaeb10db0_2 ↔ applies check_f75aaeb10db0_2 e :=
  conclusion_iff check_f75aaeb10db0_2 e
example : tests check_f75aaeb10db0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
