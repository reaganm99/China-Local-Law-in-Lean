import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第五十六条（节选）　地方性法规的修改和废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_a839ff582847_56 : Rule :=
  ⟨none, "地方性法规的修改和废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_a839ff582847_56 (e : Evidence) :
    review check_a839ff582847_56 e = expected check_a839ff582847_56 ↔ applies check_a839ff582847_56 e :=
  conclusion_iff check_a839ff582847_56 e
example : tests check_a839ff582847_56 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯不适用本条例。
排除适用与事项核对
-/
def check_43edd8188fe4_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本条例", false⟩
theorem rule_43edd8188fe4_2 (e : Evidence) :
    review check_43edd8188fe4_2 e = expected check_43edd8188fe4_2 ↔ applies check_43edd8188fe4_2 e :=
  conclusion_iff check_43edd8188fe4_2 e
example : tests check_43edd8188fe4_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第二条（节选）　蒙山的规划、建设、保护和管理，适用本条例。
直接适用与事项核对
-/
def check_211ac0401dbe_2 : Rule :=
  ⟨none, "蒙山的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_211ac0401dbe_2 (e : Evidence) :
    review check_211ac0401dbe_2 e = expected check_211ac0401dbe_2 ↔ applies check_211ac0401dbe_2 e :=
  conclusion_iff check_211ac0401dbe_2 e
example : tests check_211ac0401dbe_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
