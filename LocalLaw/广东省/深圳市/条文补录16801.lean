import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止、解释法规以及其他立法相关活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_eed50226ea34_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止、解释法规以及其他立法相关活动", .direct, "本条例", false⟩
theorem rule_eed50226ea34_2 (e : Evidence) :
    review check_eed50226ea34_2 e = expected check_eed50226ea34_2 ↔ applies check_eed50226ea34_2 e :=
  conclusion_iff check_eed50226ea34_2 e
example : tests check_eed50226ea34_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第二条（节选）　深圳市行政区域内普通中小学校、中等职业学校（以下简称学校）的安全管理适用本条例。
独立分句的直接适用与事项核对
-/
def check_63f3a9233628_2 : Rule :=
  ⟨none, "深圳市行政区域内普通中小学校、中等职业学校（以下简称学校）的安全管理", .direct, "本条例", false⟩
theorem rule_63f3a9233628_2 (e : Evidence) :
    review check_63f3a9233628_2 e = expected check_63f3a9233628_2 ↔ applies check_63f3a9233628_2 e :=
  conclusion_iff check_63f3a9233628_2 e
example : tests check_63f3a9233628_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第二条（节选）　在深圳市进行涉案物品价格鉴证（以下简称价格鉴证）适用本条例。
独立分句的直接适用与事项核对
-/
def check_ea2de79a9e9e_2 : Rule :=
  ⟨none, "在深圳市进行涉案物品价格鉴证（以下简称价格鉴证）", .direct, "本条例", false⟩
theorem rule_ea2de79a9e9e_2 (e : Evidence) :
    review check_ea2de79a9e9e_2 e = expected check_ea2de79a9e9e_2 ↔ applies check_ea2de79a9e9e_2 e :=
  conclusion_iff check_ea2de79a9e9e_2 e
example : tests check_ea2de79a9e9e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第二条（节选）　在深圳市内与深圳大运会知识产权相关的管理、保护和其他活动，适用本规定；
独立分句的直接适用与事项核对
-/
def check_dfaa6934c8e3_2 : Rule :=
  ⟨none, "在深圳市内与深圳大运会知识产权相关的管理、保护和其他活动", .direct, "本规定", false⟩
theorem rule_dfaa6934c8e3_2 (e : Evidence) :
    review check_dfaa6934c8e3_2 e = expected check_dfaa6934c8e3_2 ↔ applies check_dfaa6934c8e3_2 e :=
  conclusion_iff check_dfaa6934c8e3_2 e
example : tests check_dfaa6934c8e3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
