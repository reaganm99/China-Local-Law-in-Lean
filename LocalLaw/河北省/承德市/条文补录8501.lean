import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第四十三条（节选）　地方性法规的修改和废止程序，适用本条例有关规定。
直接适用与事项核对
-/
def check_76f97ed2bf2d_43 : Rule :=
  ⟨none, "地方性法规的修改和废止程序", .direct, "本条例有关规定", true⟩
theorem rule_76f97ed2bf2d_43 (e : Evidence) :
    review check_76f97ed2bf2d_43 e = expected check_76f97ed2bf2d_43 ↔ applies check_76f97ed2bf2d_43 e :=
  conclusion_iff check_76f97ed2bf2d_43 e
example : tests check_76f97ed2bf2d_43 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第二条（节选）　本行政区域内从事快递业务经营、接受快递服务以及对快递业实施监督管理，适用本条例。
直接适用与事项核对
-/
def check_ac6330a8d3fd_2 : Rule :=
  ⟨none, "本行政区域内从事快递业务经营、接受快递服务以及对快递业实施监督管理", .direct, "本条例", false⟩
theorem rule_ac6330a8d3fd_2 (e : Evidence) :
    review check_ac6330a8d3fd_2 e = expected check_ac6330a8d3fd_2 ↔ applies check_ac6330a8d3fd_2 e :=
  conclusion_iff check_ac6330a8d3fd_2 e
example : tests check_ac6330a8d3fd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第二条（节选）　本行政区域内的爱国卫生工作及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_aab4eb1745e5_2 : Rule :=
  ⟨none, "本行政区域内的爱国卫生工作及其监督管理", .direct, "本条例", false⟩
theorem rule_aab4eb1745e5_2 (e : Evidence) :
    review check_aab4eb1745e5_2 e = expected check_aab4eb1745e5_2 ↔ applies check_aab4eb1745e5_2 e :=
  conclusion_iff check_aab4eb1745e5_2 e
example : tests check_aab4eb1745e5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第三条（节选）　本行政区域内非物质文化遗产的保护、保存、传承、利用以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_e1996166b936_3 : Rule :=
  ⟨none, "本行政区域内非物质文化遗产的保护、保存、传承、利用以及相关管理活动", .direct, "本条例", false⟩
theorem rule_e1996166b936_3 (e : Evidence) :
    review check_e1996166b936_3 e = expected check_e1996166b936_3 ↔ applies check_e1996166b936_3 e :=
  conclusion_iff check_e1996166b936_3 e
example : tests check_e1996166b936_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
