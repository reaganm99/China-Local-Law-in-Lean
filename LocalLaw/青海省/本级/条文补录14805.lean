import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第四条（节选）　本办法适用于任免省人大常委会、省人民政府、省监察委员会、省高级人民法院、省人民检察院等有关国家机关工作人员。
直接适用与事项核对
-/
def check_68dd06430c95_4 : Rule :=
  ⟨none, "任免省人大常委会、省人民政府、省监察委员会、省高级人民法院、省人民检察院等有关国家机关工作人员", .direct, "本办法", false⟩
theorem rule_68dd06430c95_4 (e : Evidence) :
    review check_68dd06430c95_4 e = expected check_68dd06430c95_4 ↔ applies check_68dd06430c95_4 e :=
  conclusion_iff check_68dd06430c95_4 e
example : tests check_68dd06430c95_4 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第三条（节选）　本条例适用于本省境内生产经营清真食品的企业和个体工商户。
直接适用与事项核对
-/
def check_f4a70640f0d7_3 : Rule :=
  ⟨none, "本省境内生产经营清真食品的企业和个体工商户", .direct, "本条例", false⟩
theorem rule_f4a70640f0d7_3 (e : Evidence) :
    review check_f4a70640f0d7_3 e = expected check_f4a70640f0d7_3 ↔ applies check_f4a70640f0d7_3 e :=
  conclusion_iff check_f4a70640f0d7_3 e
example : tests check_f4a70640f0d7_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
