import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第二条（节选）　在西沙群岛及其周边海域从事海龟保护及相关活动，适用本规定。
直接适用与事项核对
-/
def check_3158c292a873_2 : Rule :=
  ⟨none, "在西沙群岛及其周边海域从事海龟保护及相关活动", .direct, "本规定", false⟩
theorem rule_3158c292a873_2 (e : Evidence) :
    review check_3158c292a873_2 e = expected check_3158c292a873_2 ↔ applies check_3158c292a873_2 e :=
  conclusion_iff check_3158c292a873_2 e
example : tests check_3158c292a873_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
