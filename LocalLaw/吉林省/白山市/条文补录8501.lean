import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第二条（节选）　各县（市）参照本条例的规定执行。
参照执行与事项核对
-/
def check_7c72b167ed04_2 : Rule :=
  ⟨none, "各县（市）", .byReference, "本条例的规定执行", false⟩
theorem rule_7c72b167ed04_2 (e : Evidence) :
    review check_7c72b167ed04_2 e = expected check_7c72b167ed04_2 ↔ applies check_7c72b167ed04_2 e :=
  conclusion_iff check_7c72b167ed04_2 e
example : tests check_7c72b167ed04_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第二条（节选）　各县（市）可以参照本条例的规定执行。
可选参照与事项核对
-/
def check_d2c355d8f302_2 : Rule :=
  ⟨none, "各县（市）", .optional, "本条例的规定执行", false⟩
theorem rule_d2c355d8f302_2 (e : Evidence) :
    review check_d2c355d8f302_2 e = expected check_d2c355d8f302_2 ↔ applies check_d2c355d8f302_2 e :=
  conclusion_iff check_d2c355d8f302_2 e
example : tests check_d2c355d8f302_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第二条（节选）　各县（市）可以参照本条例的规定执行。
可选参照与事项核对
-/
def check_042c20f82110_2 : Rule :=
  ⟨none, "各县（市）", .optional, "本条例的规定执行", false⟩
theorem rule_042c20f82110_2 (e : Evidence) :
    review check_042c20f82110_2 e = expected check_042c20f82110_2 ↔ applies check_042c20f82110_2 e :=
  conclusion_iff check_042c20f82110_2 e
example : tests check_042c20f82110_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第二条（节选）　本条例适用于浑江区、江源区行政区域内市政设施的建设、维护和管理。
直接适用与事项核对
-/
def check_d42ab9f75bbe_2 : Rule :=
  ⟨none, "浑江区、江源区行政区域内市政设施的建设、维护和管理", .direct, "本条例", false⟩
theorem rule_d42ab9f75bbe_2 (e : Evidence) :
    review check_d42ab9f75bbe_2 e = expected check_d42ab9f75bbe_2 ↔ applies check_d42ab9f75bbe_2 e :=
  conclusion_iff check_d42ab9f75bbe_2 e
example : tests check_d42ab9f75bbe_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《白山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475
原文节选
第二条（节选）　各县（市）可以参照本条例的规定执行。
可选参照与事项核对
-/
def check_4dbe3a627dbe_2 : Rule :=
  ⟨none, "各县（市）", .optional, "本条例的规定执行", false⟩
theorem rule_4dbe3a627dbe_2 (e : Evidence) :
    review check_4dbe3a627dbe_2 e = expected check_4dbe3a627dbe_2 ↔ applies check_4dbe3a627dbe_2 e :=
  conclusion_iff check_4dbe3a627dbe_2 e
example : tests check_4dbe3a627dbe_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第二条（节选）　杨靖宇将军殉国地的保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_a37af1cb31b6_2 : Rule :=
  ⟨none, "杨靖宇将军殉国地的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_a37af1cb31b6_2 (e : Evidence) :
    review check_a37af1cb31b6_2 e = expected check_a37af1cb31b6_2 ↔ applies check_a37af1cb31b6_2 e :=
  conclusion_iff check_a37af1cb31b6_2 e
example : tests check_a37af1cb31b6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第二条（节选）　本条例适用于石人血泪山的保护、管理和利用。
直接适用与事项核对
-/
def check_97fb5d52596e_2 : Rule :=
  ⟨none, "石人血泪山的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_97fb5d52596e_2 (e : Evidence) :
    review check_97fb5d52596e_2 e = expected check_97fb5d52596e_2 ↔ applies check_97fb5d52596e_2 e :=
  conclusion_iff check_97fb5d52596e_2 e
example : tests check_97fb5d52596e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第二条（节选）　本条例适用于西北岔水库饮用水水源的保护和管理。
直接适用与事项核对
-/
def check_4c3cfbd4396d_2 : Rule :=
  ⟨none, "西北岔水库饮用水水源的保护和管理", .direct, "本条例", false⟩
theorem rule_4c3cfbd4396d_2 (e : Evidence) :
    review check_4c3cfbd4396d_2 e = expected check_4c3cfbd4396d_2 ↔ applies check_4c3cfbd4396d_2 e :=
  conclusion_iff check_4c3cfbd4396d_2 e
example : tests check_4c3cfbd4396d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第二条（节选）　白山市行政区域内餐厨垃圾的产生、收运、处理及其监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_807655db570e_2 : Rule :=
  ⟨none, "白山市行政区域内餐厨垃圾的产生、收运、处理及其监督管理活动", .direct, "本条例", false⟩
theorem rule_807655db570e_2 (e : Evidence) :
    review check_807655db570e_2 e = expected check_807655db570e_2 ↔ applies check_807655db570e_2 e :=
  conclusion_iff check_807655db570e_2 e
example : tests check_807655db570e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
