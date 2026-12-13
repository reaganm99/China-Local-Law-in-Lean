import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第二条（节选）　本市人才引进、培养、评价、使用、激励和保障等工作，适用本条例。
直接适用与事项核对
-/
def check_dc288d5eb02b_2 : Rule :=
  ⟨none, "本市人才引进、培养、评价、使用、激励和保障等工作", .direct, "本条例", false⟩
theorem rule_dc288d5eb02b_2 (e : Evidence) :
    review check_dc288d5eb02b_2 e = expected check_dc288d5eb02b_2 ↔ applies check_dc288d5eb02b_2 e :=
  conclusion_iff check_dc288d5eb02b_2 e
example : tests check_dc288d5eb02b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第二条（节选）　本市产品质量、工程质量、服务质量的促进活动，适用本条例。
直接适用与事项核对
-/
def check_e331550be6ae_2 : Rule :=
  ⟨none, "本市产品质量、工程质量、服务质量的促进活动", .direct, "本条例", false⟩
theorem rule_e331550be6ae_2 (e : Evidence) :
    review check_e331550be6ae_2 e = expected check_e331550be6ae_2 ↔ applies check_e331550be6ae_2 e :=
  conclusion_iff check_e331550be6ae_2 e
example : tests check_e331550be6ae_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第二条（节选）　本市轨道交通的规划、建设、运营、安全及其相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_512384e65fdf_2 : Rule :=
  ⟨none, "本市轨道交通的规划、建设、运营、安全及其相关管理活动", .direct, "本条例", false⟩
theorem rule_512384e65fdf_2 (e : Evidence) :
    review check_512384e65fdf_2 e = expected check_512384e65fdf_2 ↔ applies check_512384e65fdf_2 e :=
  conclusion_iff check_512384e65fdf_2 e
example : tests check_512384e65fdf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
