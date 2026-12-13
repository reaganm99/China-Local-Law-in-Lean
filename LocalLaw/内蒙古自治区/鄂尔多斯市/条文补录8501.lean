import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第二条（节选）　公共汽车、道路旅客运输、道路货物运输等车辆停车场的规划、建设、使用和管理等活动，不适用本条例。
排除适用与事项核对
-/
def check_445459cded0a_2 : Rule :=
  ⟨none, "公共汽车、道路旅客运输、道路货物运输等车辆停车场的规划、建设、使用和管理等活动", .exclude, "本条例", false⟩
theorem rule_445459cded0a_2 (e : Evidence) :
    review check_445459cded0a_2 e = expected check_445459cded0a_2 ↔ applies check_445459cded0a_2 e :=
  conclusion_iff check_445459cded0a_2 e
example : tests check_445459cded0a_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第二条（节选）　本条例适用于市中心城区、各旗区人民政府所在地及各开发区（园区）建成区以外的农村牧区。
直接适用与事项核对
-/
def check_1a31f5ffe9b1_2 : Rule :=
  ⟨none, "市中心城区、各旗区人民政府所在地及各开发区（园区）建成区以外的农村牧区", .direct, "本条例", false⟩
theorem rule_1a31f5ffe9b1_2 (e : Evidence) :
    review check_1a31f5ffe9b1_2 e = expected check_1a31f5ffe9b1_2 ↔ applies check_1a31f5ffe9b1_2 e :=
  conclusion_iff check_1a31f5ffe9b1_2 e
example : tests check_1a31f5ffe9b1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第二条（节选）　本条例适用于本市城市规划区和各旗区城市规划区内城市园林绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_0e45be31b32d_2 : Rule :=
  ⟨none, "本市城市规划区和各旗区城市规划区内城市园林绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_0e45be31b32d_2 (e : Evidence) :
    review check_0e45be31b32d_2 e = expected check_0e45be31b32d_2 ↔ applies check_0e45be31b32d_2 e :=
  conclusion_iff check_0e45be31b32d_2 e
example : tests check_0e45be31b32d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第四十一条（节选）　市、旗区城市规划区以外的园林绿化建设管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_0e45be31b32d_41 : Rule :=
  ⟨none, "市、旗区城市规划区以外的园林绿化建设管理", .optional, "本条例执行", false⟩
theorem rule_0e45be31b32d_41 (e : Evidence) :
    review check_0e45be31b32d_41 e = expected check_0e45be31b32d_41 ↔ applies check_0e45be31b32d_41 e :=
  conclusion_iff check_0e45be31b32d_41 e
example : tests check_0e45be31b32d_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
