import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第二条（节选）　本条例适用于市中心城区河道及其附属设施的规划、建设、保护、管理等活动。
直接适用与事项核对
-/
def check_dc52aa856450_2 : Rule :=
  ⟨none, "市中心城区河道及其附属设施的规划、建设、保护、管理等活动", .direct, "本条例", false⟩
theorem rule_dc52aa856450_2 (e : Evidence) :
    review check_dc52aa856450_2 e = expected check_dc52aa856450_2 ↔ applies check_dc52aa856450_2 e :=
  conclusion_iff check_dc52aa856450_2 e
example : tests check_dc52aa856450_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第二十五条（节选）　在开发区、产业领域等建立的人大代表联络站的相关工作，参照本条例执行。
参照执行与事项核对
-/
def check_b7bcab7ca50f_25 : Rule :=
  ⟨none, "在开发区、产业领域等建立的人大代表联络站的相关工作", .byReference, "本条例执行", false⟩
theorem rule_b7bcab7ca50f_25 (e : Evidence) :
    review check_b7bcab7ca50f_25 e = expected check_b7bcab7ca50f_25 ↔ applies check_b7bcab7ca50f_25 e :=
  conclusion_iff check_b7bcab7ca50f_25 e
example : tests check_b7bcab7ca50f_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第三十六条（节选）　城乡一体化示范区管委会、各县（市、区）产业集聚区管委会的优化营商环境工作，参照本条例执行。
参照执行与事项核对
-/
def check_fb1d9cc573bc_36 : Rule :=
  ⟨none, "城乡一体化示范区管委会、各县（市、区）产业集聚区管委会的优化营商环境工作", .byReference, "本条例执行", false⟩
theorem rule_fb1d9cc573bc_36 (e : Evidence) :
    review check_fb1d9cc573bc_36 e = expected check_fb1d9cc573bc_36 ↔ applies check_fb1d9cc573bc_36 e :=
  conclusion_iff check_fb1d9cc573bc_36 e
example : tests check_fb1d9cc573bc_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第二条（节选）　本条例适用于本市行政区内实行城市化管理区域的市容和环境卫生管理活动。
直接适用与事项核对
-/
def check_a6c9aa1e22f1_2 : Rule :=
  ⟨none, "本市行政区内实行城市化管理区域的市容和环境卫生管理活动", .direct, "本条例", false⟩
theorem rule_a6c9aa1e22f1_2 (e : Evidence) :
    review check_a6c9aa1e22f1_2 e = expected check_a6c9aa1e22f1_2 ↔ applies check_a6c9aa1e22f1_2 e :=
  conclusion_iff check_a6c9aa1e22f1_2 e
example : tests check_a6c9aa1e22f1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第二条（节选）　本条例适用于本市市区饮用水水源的保护。
直接适用与事项核对
-/
def check_da10778a139f_2 : Rule :=
  ⟨none, "本市市区饮用水水源的保护", .direct, "本条例", false⟩
theorem rule_da10778a139f_2 (e : Evidence) :
    review check_da10778a139f_2 e = expected check_da10778a139f_2 ↔ applies check_da10778a139f_2 e :=
  conclusion_iff check_da10778a139f_2 e
example : tests check_da10778a139f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第二十九条（节选）　省人民政府批准调整确认的其他水源、本市所属其他县（市）城区饮用水水源的保护参照本条例执行。
参照执行与事项核对
-/
def check_da10778a139f_29 : Rule :=
  ⟨none, "省人民政府批准调整确认的其他水源、本市所属其他县（市）城区饮用水水源的保护", .byReference, "本条例执行", false⟩
theorem rule_da10778a139f_29 (e : Evidence) :
    review check_da10778a139f_29 e = expected check_da10778a139f_29 ↔ applies check_da10778a139f_29 e :=
  conclusion_iff check_da10778a139f_29 e
example : tests check_da10778a139f_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第四十六条（节选）　本市其他红色资源的保护管理、传承弘扬等活动及其保障监督，参照本条例执行。
参照执行与事项核对
-/
def check_797cf8e6ff6f_46 : Rule :=
  ⟨none, "本市其他红色资源的保护管理、传承弘扬等活动及其保障监督", .byReference, "本条例执行", false⟩
theorem rule_797cf8e6ff6f_46 (e : Evidence) :
    review check_797cf8e6ff6f_46 e = expected check_797cf8e6ff6f_46 ↔ applies check_797cf8e6ff6f_46 e :=
  conclusion_iff check_797cf8e6ff6f_46 e
example : tests check_797cf8e6ff6f_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
