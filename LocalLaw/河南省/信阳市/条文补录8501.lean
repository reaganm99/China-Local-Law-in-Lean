import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第二条（节选）　本条例适用于本市城市建成区以及其他实行城市化管理区域的市容和环境卫生管理活动。
直接适用与事项核对
-/
def check_e96b4b3ef705_2 : Rule :=
  ⟨none, "本市城市建成区以及其他实行城市化管理区域的市容和环境卫生管理活动", .direct, "本条例", false⟩
theorem rule_e96b4b3ef705_2 (e : Evidence) :
    review check_e96b4b3ef705_2 e = expected check_e96b4b3ef705_2 ↔ applies check_e96b4b3ef705_2 e :=
  conclusion_iff check_e96b4b3ef705_2 e
example : tests check_e96b4b3ef705_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第二条（节选）　本市行政区域城镇开发边界内城市绿化的规划、建设、保护和管理，适用本条例。
直接适用与事项核对
-/
def check_413eaeab29a8_2 : Rule :=
  ⟨none, "本市行政区域城镇开发边界内城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_413eaeab29a8_2 (e : Evidence) :
    review check_413eaeab29a8_2 e = expected check_413eaeab29a8_2 ↔ applies check_413eaeab29a8_2 e :=
  conclusion_iff check_413eaeab29a8_2 e
example : tests check_413eaeab29a8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第二条（节选）　本市城市建成区以及其他实行城市化管理区域内道路交通安全设施的规划、设计、建设、管理和维护适用本条例。
直接适用与事项核对
-/
def check_946462194ae8_2 : Rule :=
  ⟨none, "本市城市建成区以及其他实行城市化管理区域内道路交通安全设施的规划、设计、建设、管理和维护", .direct, "本条例", false⟩
theorem rule_946462194ae8_2 (e : Evidence) :
    review check_946462194ae8_2 e = expected check_946462194ae8_2 ↔ applies check_946462194ae8_2 e :=
  conclusion_iff check_946462194ae8_2 e
example : tests check_946462194ae8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第二条（节选）　鲇鱼山水库饮用水水源的保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_d080b10cadfd_2 : Rule :=
  ⟨none, "鲇鱼山水库饮用水水源的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_d080b10cadfd_2 (e : Evidence) :
    review check_d080b10cadfd_2 e = expected check_d080b10cadfd_2 ↔ applies check_d080b10cadfd_2 e :=
  conclusion_iff check_d080b10cadfd_2 e
example : tests check_d080b10cadfd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
