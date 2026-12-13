import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《阜新市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3
原文节选
第二条（节选）　本条例适用于本市城市建成区内的市容和环境卫生管理。
直接适用与事项核对
-/
def check_7e4537d1923e_2 : Rule :=
  ⟨some "本市城市建成区内", "的市容和环境卫生管理", .direct, "本条例", false⟩
theorem rule_7e4537d1923e_2 (e : Evidence) :
    review check_7e4537d1923e_2 e = expected check_7e4537d1923e_2 ↔ applies check_7e4537d1923e_2 e :=
  conclusion_iff check_7e4537d1923e_2 e
example : tests check_7e4537d1923e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第二十七条（节选）　阜新蒙古族自治县、彰武县人民政府参照本条例执行。
参照执行与事项核对
-/
def check_51a6279df315_27 : Rule :=
  ⟨none, "阜新蒙古族自治县、彰武县人民政府", .byReference, "本条例执行", false⟩
theorem rule_51a6279df315_27 (e : Evidence) :
    review check_51a6279df315_27 e = expected check_51a6279df315_27 ↔ applies check_51a6279df315_27 e :=
  conclusion_iff check_51a6279df315_27 e
example : tests check_51a6279df315_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第二条（节选）　查海文化遗址的保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_f1358fea9ff0_2 : Rule :=
  ⟨none, "查海文化遗址的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_f1358fea9ff0_2 (e : Evidence) :
    review check_f1358fea9ff0_2 e = expected check_f1358fea9ff0_2 ↔ applies check_f1358fea9ff0_2 e :=
  conclusion_iff check_f1358fea9ff0_2 e
example : tests check_f1358fea9ff0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
