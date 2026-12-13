import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第二条（节选）　万寿岩遗址的保护、管理和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_c289e5bf08d1_2 : Rule :=
  ⟨none, "万寿岩遗址的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_c289e5bf08d1_2 (e : Evidence) :
    review check_c289e5bf08d1_2 e = expected check_c289e5bf08d1_2 ↔ applies check_c289e5bf08d1_2 e :=
  conclusion_iff check_c289e5bf08d1_2 e
example : tests check_c289e5bf08d1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第二条（节选）　本条例适用于本市市区及所辖县（市）城市规划区内的扬尘污染防治及其监督管理。
直接适用与事项核对
-/
def check_51ba0741494a_2 : Rule :=
  ⟨none, "本市市区及所辖县（市）城市规划区内的扬尘污染防治及其监督管理", .direct, "本条例", false⟩
theorem rule_51ba0741494a_2 (e : Evidence) :
    review check_51ba0741494a_2 e = expected check_51ba0741494a_2 ↔ applies check_51ba0741494a_2 e :=
  conclusion_iff check_51ba0741494a_2 e
example : tests check_51ba0741494a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《三明市杂交水稻种子生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
原文节选
第二条（节选）　科研机构因科研活动需要进行的种子生产不适用本规定。
排除适用与事项核对
-/
def check_a9d9939181bd_2 : Rule :=
  ⟨none, "科研机构因科研活动需要进行的种子生产", .exclude, "本规定", false⟩
theorem rule_a9d9939181bd_2 (e : Evidence) :
    review check_a9d9939181bd_2 e = expected check_a9d9939181bd_2 ↔ applies check_a9d9939181bd_2 e :=
  conclusion_iff check_a9d9939181bd_2 e
example : tests check_a9d9939181bd_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
