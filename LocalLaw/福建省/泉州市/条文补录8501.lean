import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第三十六条（节选）　本市其他具有历史文化价值的骑楼建筑的保护，可以参照本条例执行。
可选参照与事项核对
-/
def check_b690f3e35f83_36 : Rule :=
  ⟨none, "本市其他具有历史文化价值的骑楼建筑的保护", .optional, "本条例执行", false⟩
theorem rule_b690f3e35f83_36 (e : Evidence) :
    review check_b690f3e35f83_36 e = expected check_b690f3e35f83_36 ↔ applies check_b690f3e35f83_36 e :=
  conclusion_iff check_b690f3e35f83_36 e
example : tests check_b690f3e35f83_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第三十五条（节选）　台港澳同胞和外籍华人历史遗存的保护管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_498a603c3610_35 : Rule :=
  ⟨none, "台港澳同胞和外籍华人历史遗存的保护管理", .optional, "本条例执行", false⟩
theorem rule_498a603c3610_35 (e : Evidence) :
    review check_498a603c3610_35 e = expected check_498a603c3610_35 ↔ applies check_498a603c3610_35 e :=
  conclusion_iff check_498a603c3610_35 e
example : tests check_498a603c3610_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第二条（节选）　本条例适用于市区内沟河的规划、保护、整治、利用、监督和管理等活动。
直接适用与事项核对
-/
def check_e0bd56d29013_2 : Rule :=
  ⟨none, "市区内沟河的规划、保护、整治、利用、监督和管理等活动", .direct, "本条例", false⟩
theorem rule_e0bd56d29013_2 (e : Evidence) :
    review check_e0bd56d29013_2 e = expected check_e0bd56d29013_2 ↔ applies check_e0bd56d29013_2 e :=
  conclusion_iff check_e0bd56d29013_2 e
example : tests check_e0bd56d29013_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第三十六条（节选）　本市其他地区内河的保护管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_e0bd56d29013_36 : Rule :=
  ⟨none, "本市其他地区内河的保护管理", .optional, "本条例执行", false⟩
theorem rule_e0bd56d29013_36 (e : Evidence) :
    review check_e0bd56d29013_36 e = expected check_e0bd56d29013_36 ↔ applies check_e0bd56d29013_36 e :=
  conclusion_iff check_e0bd56d29013_36 e
example : tests check_e0bd56d29013_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第五十八条（节选）　本市未实行城市化管理的区域可参照本条例执行。
可选参照与事项核对
-/
def check_b6387b71898a_58 : Rule :=
  ⟨none, "本市未实行城市化管理的区域", .optional, "本条例执行", false⟩
theorem rule_b6387b71898a_58 (e : Evidence) :
    review check_b6387b71898a_58 e = expected check_b6387b71898a_58 ↔ applies check_b6387b71898a_58 e :=
  conclusion_iff check_b6387b71898a_58 e
example : tests check_b6387b71898a_58 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
