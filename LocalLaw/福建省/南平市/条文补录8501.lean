import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第二条（节选）　南平市行政区域内促进科技特派员工作，适用本条例。
直接适用与事项核对
-/
def check_1337f75b0e61_2 : Rule :=
  ⟨none, "南平市行政区域内促进科技特派员工作", .direct, "本条例", false⟩
theorem rule_1337f75b0e61_2 (e : Evidence) :
    review check_1337f75b0e61_2 e = expected check_1337f75b0e61_2 ↔ applies check_1337f75b0e61_2 e :=
  conclusion_iff check_1337f75b0e61_2 e
example : tests check_1337f75b0e61_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第二条（节选）　本市城市规划区内停车场的规划、建设、使用和管理，适用本办法。
直接适用与事项核对
-/
def check_c885bab9d078_2 : Rule :=
  ⟨some "本市城市规划区内", "停车场的规划、建设、使用和管理", .direct, "本办法", false⟩
theorem rule_c885bab9d078_2 (e : Evidence) :
    review check_c885bab9d078_2 e = expected check_c885bab9d078_2 ↔ applies check_c885bab9d078_2 e :=
  conclusion_iff check_c885bab9d078_2 e
example : tests check_c885bab9d078_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第四十条（节选）　城市规划区以外的乡（镇）和旅游景区停车场的规划、建设、使用和管理，可以参照本办法执行。
可选参照与事项核对
-/
def check_c885bab9d078_40 : Rule :=
  ⟨none, "城市规划区以外的乡（镇）和旅游景区停车场的规划、建设、使用和管理", .optional, "本办法执行", false⟩
theorem rule_c885bab9d078_40 (e : Evidence) :
    review check_c885bab9d078_40 e = expected check_c885bab9d078_40 ↔ applies check_c885bab9d078_40 e :=
  conclusion_iff check_c885bab9d078_40 e
example : tests check_c885bab9d078_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第四十一条（节选）　未实现城市化管理的区域可参照本办法执行。
可选参照与事项核对
-/
def check_0d5594b6f57e_41 : Rule :=
  ⟨none, "未实现城市化管理的区域", .optional, "本办法执行", false⟩
theorem rule_0d5594b6f57e_41 (e : Evidence) :
    review check_0d5594b6f57e_41 e = expected check_0d5594b6f57e_41 ↔ applies check_0d5594b6f57e_41 e :=
  conclusion_iff check_0d5594b6f57e_41 e
example : tests check_0d5594b6f57e_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
