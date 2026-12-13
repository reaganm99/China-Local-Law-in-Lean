import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第二条（节选）　本市中心城区山体的规划、管理、保护和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_aa4f062b9e25_2 : Rule :=
  ⟨none, "本市中心城区山体的规划、管理、保护和利用等活动", .direct, "本条例", false⟩
theorem rule_aa4f062b9e25_2 (e : Evidence) :
    review check_aa4f062b9e25_2 e = expected check_aa4f062b9e25_2 ↔ applies check_aa4f062b9e25_2 e :=
  conclusion_iff check_aa4f062b9e25_2 e
example : tests check_aa4f062b9e25_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第四十一条（节选）　住宅小区内非住宅的物业管理参照本条例执行。
参照执行与事项核对
-/
def check_adebd5adb14a_41 : Rule :=
  ⟨none, "住宅小区内非住宅的物业管理", .byReference, "本条例执行", false⟩
theorem rule_adebd5adb14a_41 (e : Evidence) :
    review check_adebd5adb14a_41 e = expected check_adebd5adb14a_41 ↔ applies check_adebd5adb14a_41 e :=
  conclusion_iff check_adebd5adb14a_41 e
example : tests check_adebd5adb14a_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第三十二条（节选）　集镇供水管理可以参照本条例执行。
可选参照与事项核对
-/
def check_d65ba0f938fb_32 : Rule :=
  ⟨none, "集镇供水管理", .optional, "本条例执行", false⟩
theorem rule_d65ba0f938fb_32 (e : Evidence) :
    review check_d65ba0f938fb_32 e = expected check_d65ba0f938fb_32 ↔ applies check_d65ba0f938fb_32 e :=
  conclusion_iff check_d65ba0f938fb_32 e
example : tests check_d65ba0f938fb_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会作出的有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_dfa8fd5d6c45_54 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_dfa8fd5d6c45_54 (e : Evidence) :
    review check_dfa8fd5d6c45_54 e = expected check_dfa8fd5d6c45_54 ↔ applies check_dfa8fd5d6c45_54 e :=
  conclusion_iff check_dfa8fd5d6c45_54 e
example : tests check_dfa8fd5d6c45_54 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第二条（节选）　本市行政区域内电动摩托车的销售、登记、通行、停放等相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_a1ac5bac45f4_2 : Rule :=
  ⟨some "本市行政区域内", "电动摩托车的销售、登记、通行、停放等相关管理活动", .direct, "本条例", false⟩
theorem rule_a1ac5bac45f4_2 (e : Evidence) :
    review check_a1ac5bac45f4_2 e = expected check_a1ac5bac45f4_2 ↔ applies check_a1ac5bac45f4_2 e :=
  conclusion_iff check_a1ac5bac45f4_2 e
example : tests check_a1ac5bac45f4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第二条（节选）　锦江干流大江沿岸的规划、建设、管理和保护等活动，适用本条例。
直接适用与事项核对
-/
def check_fb2863c7aff1_2 : Rule :=
  ⟨none, "锦江干流大江沿岸的规划、建设、管理和保护等活动", .direct, "本条例", false⟩
theorem rule_fb2863c7aff1_2 (e : Evidence) :
    review check_fb2863c7aff1_2 e = expected check_fb2863c7aff1_2 ↔ applies check_fb2863c7aff1_2 e :=
  conclusion_iff check_fb2863c7aff1_2 e
example : tests check_fb2863c7aff1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
