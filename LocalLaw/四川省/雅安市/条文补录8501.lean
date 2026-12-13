import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第二条（节选）　本市行政区域内基地的保护工作，适用本规定。
直接适用与事项核对
-/
def check_93b4615cd526_2 : Rule :=
  ⟨some "本市行政区域内", "基地的保护工作", .direct, "本规定", false⟩
theorem rule_93b4615cd526_2 (e : Evidence) :
    review check_93b4615cd526_2 e = expected check_93b4615cd526_2 ↔ applies check_93b4615cd526_2 e :=
  conclusion_iff check_93b4615cd526_2 e
example : tests check_93b4615cd526_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
