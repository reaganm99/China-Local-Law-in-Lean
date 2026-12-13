import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第二条（节选）　本市海洋经济及其管理和服务等活动，适用本条例。
直接适用与事项核对
-/
def check_a50627bafb6b_2 : Rule :=
  ⟨none, "本市海洋经济及其管理和服务等活动", .direct, "本条例", false⟩
theorem rule_a50627bafb6b_2 (e : Evidence) :
    review check_a50627bafb6b_2 e = expected check_a50627bafb6b_2 ↔ applies check_a50627bafb6b_2 e :=
  conclusion_iff check_a50627bafb6b_2 e
example : tests check_a50627bafb6b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯，不适用本条例。
排除适用与事项核对
-/
def check_47ce0af61449_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本条例", false⟩
theorem rule_47ce0af61449_2 (e : Evidence) :
    review check_47ce0af61449_2 e = expected check_47ce0af61449_2 ↔ applies check_47ce0af61449_2 e :=
  conclusion_iff check_47ce0af61449_2 e
example : tests check_47ce0af61449_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第三十九条（节选）　短期饲养从外地调入的畜禽的，参照本条例执行。
参照执行与事项核对
-/
def check_7429da386683_39 : Rule :=
  ⟨none, "短期饲养从外地调入的畜禽的", .byReference, "本条例执行", false⟩
theorem rule_7429da386683_39 (e : Evidence) :
    review check_7429da386683_39 e = expected check_7429da386683_39 ↔ applies check_7429da386683_39 e :=
  conclusion_iff check_7429da386683_39 e
example : tests check_7429da386683_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第四十三条（节选）　本市行政区域内黄海湿地以外的其他湿地的保护、利用和管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_621d53efe274_43 : Rule :=
  ⟨some "本市行政区域内", "黄海湿地以外的其他湿地的保护、利用和管理", .optional, "本条例执行", false⟩
theorem rule_621d53efe274_43 (e : Evidence) :
    review check_621d53efe274_43 e = expected check_621d53efe274_43 ↔ applies check_621d53efe274_43 e :=
  conclusion_iff check_621d53efe274_43 e
example : tests check_621d53efe274_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
