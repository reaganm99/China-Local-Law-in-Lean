import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第二条（节选）　本条例适用于本市县（市、区）人民政府所在地城市建成区的环境卫生管理活动。
直接适用与事项核对
-/
def check_d7c4982696b7_2 : Rule :=
  ⟨none, "本市县（市、区）人民政府所在地城市建成区的环境卫生管理活动", .direct, "本条例", false⟩
theorem rule_d7c4982696b7_2 (e : Evidence) :
    review check_d7c4982696b7_2 e = expected check_d7c4982696b7_2 ↔ applies check_d7c4982696b7_2 e :=
  conclusion_iff check_d7c4982696b7_2 e
example : tests check_d7c4982696b7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第二条（节选）　在昌宁田园城市保护范围内从事田园城市规划、建设、保护和管理活动适用本条例。
直接适用与事项核对
-/
def check_d7ca7bd1ef78_2 : Rule :=
  ⟨none, "在昌宁田园城市保护范围内从事田园城市规划、建设、保护和管理活动", .direct, "本条例", false⟩
theorem rule_d7ca7bd1ef78_2 (e : Evidence) :
    review check_d7ca7bd1ef78_2 e = expected check_d7ca7bd1ef78_2 ↔ applies check_d7ca7bd1ef78_2 e :=
  conclusion_iff check_d7ca7bd1ef78_2 e
example : tests check_d7ca7bd1ef78_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第三条（节选）　在松山战役战场遗址保护范围和建设控制地带内从事保护、管理、建设、生产、生活、考察、游览、祭奠等活动，适用本条例。
直接适用与事项核对
-/
def check_43f55ebdc6cc_3 : Rule :=
  ⟨none, "在松山战役战场遗址保护范围和建设控制地带内从事保护、管理、建设、生产、生活、考察、游览、祭奠等活动", .direct, "本条例", false⟩
theorem rule_43f55ebdc6cc_3 (e : Evidence) :
    review check_43f55ebdc6cc_3 e = expected check_43f55ebdc6cc_3 ↔ applies check_43f55ebdc6cc_3 e :=
  conclusion_iff check_43f55ebdc6cc_3 e
example : tests check_43f55ebdc6cc_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
