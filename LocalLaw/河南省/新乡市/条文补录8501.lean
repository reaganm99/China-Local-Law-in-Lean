import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第二条（节选）　本条例适用于本市卫辉市、辉县市、凤泉区行政区域内露天矿山的保护管理、修复治理及其监督管理活动。
直接适用与事项核对
-/
def check_01f1c77c94f8_2 : Rule :=
  ⟨none, "本市卫辉市、辉县市、凤泉区行政区域内露天矿山的保护管理、修复治理及其监督管理活动", .direct, "本条例", false⟩
theorem rule_01f1c77c94f8_2 (e : Evidence) :
    review check_01f1c77c94f8_2 e = expected check_01f1c77c94f8_2 ↔ applies check_01f1c77c94f8_2 e :=
  conclusion_iff check_01f1c77c94f8_2 e
example : tests check_01f1c77c94f8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第二条（节选）　本市城市化管理区域外建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理，参照本条例执行。
参照执行与事项核对
-/
def check_fc7c392e9bd1_2 : Rule :=
  ⟨none, "本市城市化管理区域外建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理", .byReference, "本条例执行", false⟩
theorem rule_fc7c392e9bd1_2 (e : Evidence) :
    review check_fc7c392e9bd1_2 e = expected check_fc7c392e9bd1_2 ↔ applies check_fc7c392e9bd1_2 e :=
  conclusion_iff check_fc7c392e9bd1_2 e
example : tests check_fc7c392e9bd1_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第二条（节选）　本条例适用于本市城市化管理区域内绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_bb090d543ca6_2 : Rule :=
  ⟨none, "本市城市化管理区域内绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_bb090d543ca6_2 (e : Evidence) :
    review check_bb090d543ca6_2 e = expected check_bb090d543ca6_2 ↔ applies check_bb090d543ca6_2 e :=
  conclusion_iff check_bb090d543ca6_2 e
example : tests check_bb090d543ca6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
