import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第二条（节选）　省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会（以下简称常务委员会）批准设区的市、自治州的地方性法规和自治州、自治县的自治条例、单行条例以及相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e847b4816944_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，省人民代表大会常务委员会（以下简称常务委员会）批准设区的市、自治州的地方性法规和自治州、自治县的自治条例、单行条例以及相关立法活动", .direct, "本条例", false⟩
theorem rule_e847b4816944_2 (e : Evidence) :
    review check_e847b4816944_2 e = expected check_e847b4816944_2 ↔ applies check_e847b4816944_2 e :=
  conclusion_iff check_e847b4816944_2 e
example : tests check_e847b4816944_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第二条（节选）　本办法适用于本省行政区域内的产品生产、销售活动。
独立分句的直接适用与事项核对
-/
def check_21f017c20b8f_2 : Rule :=
  ⟨some "本省行政区域内", "的产品生产、销售活动", .direct, "本办法", false⟩
theorem rule_21f017c20b8f_2 (e : Evidence) :
    review check_21f017c20b8f_2 e = expected check_21f017c20b8f_2 ↔ applies check_21f017c20b8f_2 e :=
  conclusion_iff check_21f017c20b8f_2 e
example : tests check_21f017c20b8f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第二条（节选）　本省行政区域内湿地的保护、利用、修复及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_5b2da4494e73_2 : Rule :=
  ⟨some "本省行政区域内", "湿地的保护、利用、修复及相关管理活动", .direct, "本条例", false⟩
theorem rule_5b2da4494e73_2 (e : Evidence) :
    review check_5b2da4494e73_2 e = expected check_5b2da4494e73_2 ↔ applies check_5b2da4494e73_2 e :=
  conclusion_iff check_5b2da4494e73_2 e
example : tests check_5b2da4494e73_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第六十七条（节选）　城市公共汽车客运不适用本条例。
独立分句的排除适用与事项核对
-/
def check_2b44766a6920_67 : Rule :=
  ⟨none, "城市公共汽车客运", .exclude, "本条例", false⟩
theorem rule_2b44766a6920_67 (e : Evidence) :
    review check_2b44766a6920_67 e = expected check_2b44766a6920_67 ↔ applies check_2b44766a6920_67 e :=
  conclusion_iff check_2b44766a6920_67 e
example : tests check_2b44766a6920_67 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第二条（节选）　本省行政区域内从事野生动物保护及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_3080f840915f_2 : Rule :=
  ⟨some "本省行政区域内", "从事野生动物保护及相关活动", .direct, "本条例", false⟩
theorem rule_3080f840915f_2 (e : Evidence) :
    review check_3080f840915f_2 e = expected check_3080f840915f_2 ↔ applies check_3080f840915f_2 e :=
  conclusion_iff check_3080f840915f_2 e
example : tests check_3080f840915f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
