import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第二条（节选）　营口市人民代表大会（以下简称市人民代表大会）和市人民代表大会常务委员会（以下简称常务委员会）制定、修改、废止、解释地方性法规以及地方立法相关工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_0bcc604ae9f4_2 : Rule :=
  ⟨none, "营口市人民代表大会（以下简称市人民代表大会）和市人民代表大会常务委员会（以下简称常务委员会）制定、修改、废止、解释地方性法规以及地方立法相关工作", .direct, "本条例", false⟩
theorem rule_0bcc604ae9f4_2 (e : Evidence) :
    review check_0bcc604ae9f4_2 e = expected check_0bcc604ae9f4_2 ↔ applies check_0bcc604ae9f4_2 e :=
  conclusion_iff check_0bcc604ae9f4_2 e
example : tests check_0bcc604ae9f4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第六十一条（节选）　办公楼、商场、医院等非住宅物业的管理，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_c3e7ee6c0924_61 : Rule :=
  ⟨none, "办公楼、商场、医院等非住宅物业的管理", .byReference, "本条例执行", false⟩
theorem rule_c3e7ee6c0924_61 (e : Evidence) :
    review check_c3e7ee6c0924_61 e = expected check_c3e7ee6c0924_61 ↔ applies check_c3e7ee6c0924_61 e :=
  conclusion_iff check_c3e7ee6c0924_61 e
example : tests check_c3e7ee6c0924_61 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
