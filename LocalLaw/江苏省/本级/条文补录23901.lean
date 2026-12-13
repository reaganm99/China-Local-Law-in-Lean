import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第二条（节选）　本条例适用于经国务院批准设立的中国（江苏）自由贸易试验区（以下简称自贸试验区），包括南京片区、苏州片区和连云港片区（以下简称片区）。
本地文件明列的适用事项或地域
-/
def check_3add263d9e0c_2 : Rule :=
  ⟨none, "经国务院批准设立的中国（江苏）自由贸易试验区（以下简称自贸试验区），包括南京片区、苏州片区和连云港片区（以下简称片区）", .direct, "本条例", false⟩
theorem rule_3add263d9e0c_2 (e : Evidence) :
    review check_3add263d9e0c_2 e = expected check_3add263d9e0c_2 ↔ applies check_3add263d9e0c_2 e :=
  conclusion_iff check_3add263d9e0c_2 e
example : tests check_3add263d9e0c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第四十五条（节选）　本条例关于沿江地区设区的市人民政府及其生态环境等主管部门职责和行为规范的规定适用于无锡、苏州市人民政府及其生态环境等主管部门。
本地文件明列的适用事项或地域
-/
def check_d9f6219c5c9a_45 : Rule :=
  ⟨none, "无锡、苏州市人民政府及其生态环境等主管部门", .direct, "本条例关于沿江地区设区的市人民政府及其生态环境等主管部门职责和行为规范的规定", false⟩
theorem rule_d9f6219c5c9a_45 (e : Evidence) :
    review check_d9f6219c5c9a_45 e = expected check_d9f6219c5c9a_45 ↔ applies check_d9f6219c5c9a_45 e :=
  conclusion_iff check_d9f6219c5c9a_45 e
example : tests check_d9f6219c5c9a_45 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
