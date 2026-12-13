import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第二条（节选）　大同土林的规划、保护、利用和管理活动，适用本条例。
直接适用与事项核对
-/
def check_441f4910760c_2 : Rule :=
  ⟨none, "大同土林的规划、保护、利用和管理活动", .direct, "本条例", false⟩
theorem rule_441f4910760c_2 (e : Evidence) :
    review check_441f4910760c_2 e = expected check_441f4910760c_2 ↔ applies check_441f4910760c_2 e :=
  conclusion_iff check_441f4910760c_2 e
example : tests check_441f4910760c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第二条（节选）　本市中心城区城镇开发边界范围内地下空间的规划及其监督管理适用本条例。
直接适用与事项核对
-/
def check_d8950c058a24_2 : Rule :=
  ⟨none, "本市中心城区城镇开发边界范围内地下空间的规划及其监督管理", .direct, "本条例", false⟩
theorem rule_d8950c058a24_2 (e : Evidence) :
    review check_d8950c058a24_2 e = expected check_d8950c058a24_2 ↔ applies check_d8950c058a24_2 e :=
  conclusion_iff check_d8950c058a24_2 e
example : tests check_d8950c058a24_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第五十四条（节选）　地方性法规的修改和废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_96651660d287_54 : Rule :=
  ⟨none, "地方性法规的修改和废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_96651660d287_54 (e : Evidence) :
    review check_96651660d287_54 e = expected check_96651660d287_54 ↔ applies check_96651660d287_54 e :=
  conclusion_iff check_96651660d287_54 e
example : tests check_96651660d287_54 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第二条（节选）　本市城市规划区和其他实行城市化管理的区域的市容和环境卫生管理活动，适用本办法。
直接适用与事项核对
-/
def check_c4f271ab3711_2 : Rule :=
  ⟨none, "本市城市规划区和其他实行城市化管理的区域的市容和环境卫生管理活动", .direct, "本办法", false⟩
theorem rule_c4f271ab3711_2 (e : Evidence) :
    review check_c4f271ab3711_2 e = expected check_c4f271ab3711_2 ↔ applies check_c4f271ab3711_2 e :=
  conclusion_iff check_c4f271ab3711_2 e
example : tests check_c4f271ab3711_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第三条（节选）　本市城镇开发边界内市政设施的规划、建设、养护、维修、管理和使用，适用本条例。
直接适用与事项核对
-/
def check_945a181b61ed_3 : Rule :=
  ⟨none, "本市城镇开发边界内市政设施的规划、建设、养护、维修、管理和使用", .direct, "本条例", false⟩
theorem rule_945a181b61ed_3 (e : Evidence) :
    review check_945a181b61ed_3 e = expected check_945a181b61ed_3 ↔ applies check_945a181b61ed_3 e :=
  conclusion_iff check_945a181b61ed_3 e
example : tests check_945a181b61ed_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
