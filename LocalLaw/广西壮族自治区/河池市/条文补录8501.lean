import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第四十五条（节选）　各县的建筑垃圾管理可以参照本条例执行。
可选参照与事项核对
-/
def check_409349986b61_45 : Rule :=
  ⟨none, "各县的建筑垃圾管理", .optional, "本条例执行", false⟩
theorem rule_409349986b61_45 (e : Evidence) :
    review check_409349986b61_45 e = expected check_409349986b61_45 ↔ applies check_409349986b61_45 e :=
  conclusion_iff check_409349986b61_45 e
example : tests check_409349986b61_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第二条（节选）　本条例适用于本市行政区域内用于或者规划用于包装饮用水产业的天然优质饮用水资源的保护、利用和管理等相关活动。
直接适用与事项核对
-/
def check_74554da5cc20_2 : Rule :=
  ⟨some "本市行政区域内", "用于或者规划用于包装饮用水产业的天然优质饮用水资源的保护、利用和管理等相关活动", .direct, "本条例", false⟩
theorem rule_74554da5cc20_2 (e : Evidence) :
    review check_74554da5cc20_2 e = expected check_74554da5cc20_2 ↔ applies check_74554da5cc20_2 e :=
  conclusion_iff check_74554da5cc20_2 e
example : tests check_74554da5cc20_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第二条（节选）　本市城乡规划区内违法建设的防控和查处适用本条例。
直接适用与事项核对
-/
def check_1160d2022599_2 : Rule :=
  ⟨none, "本市城乡规划区内违法建设的防控和查处", .direct, "本条例", false⟩
theorem rule_1160d2022599_2 (e : Evidence) :
    review check_1160d2022599_2 e = expected check_1160d2022599_2 ↔ applies check_1160d2022599_2 e :=
  conclusion_iff check_1160d2022599_2 e
example : tests check_1160d2022599_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
