import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第八十六条（节选）　非住宅物业或者业主自行管理、委托其他管理人管理物业的，参照本条例执行。
参照执行与事项核对
-/
def check_fce4f4cb8ec2_86 : Rule :=
  ⟨none, "非住宅物业或者业主自行管理、委托其他管理人管理物业的", .byReference, "本条例执行", false⟩
theorem rule_fce4f4cb8ec2_86 (e : Evidence) :
    review check_fce4f4cb8ec2_86 e = expected check_fce4f4cb8ec2_86 ↔ applies check_fce4f4cb8ec2_86 e :=
  conclusion_iff check_fce4f4cb8ec2_86 e
example : tests check_fce4f4cb8ec2_86 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第七十三条（节选）　市人民代表大会及其常务委员会作出的法规性决定，适用本条例有关规定。
直接适用与事项核对
-/
def check_00137d7bc0d4_73 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的法规性决定", .direct, "本条例有关规定", true⟩
theorem rule_00137d7bc0d4_73 (e : Evidence) :
    review check_00137d7bc0d4_73 e = expected check_00137d7bc0d4_73 ↔ applies check_00137d7bc0d4_73 e :=
  conclusion_iff check_00137d7bc0d4_73 e
example : tests check_00137d7bc0d4_73 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
