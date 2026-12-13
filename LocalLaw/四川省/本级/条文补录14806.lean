import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第二条（节选）　四川省人民代表大会常务委员会讨论、决定四川省行政区域内政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族、宗教等工作的重大事项，适用本规定。
直接适用与事项核对
-/
def check_efa39aeb7dc5_2 : Rule :=
  ⟨none, "四川省人民代表大会常务委员会讨论、决定四川省行政区域内政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族、宗教等工作的重大事项", .direct, "本规定", false⟩
theorem rule_efa39aeb7dc5_2 (e : Evidence) :
    review check_efa39aeb7dc5_2 e = expected check_efa39aeb7dc5_2 ↔ applies check_efa39aeb7dc5_2 e :=
  conclusion_iff check_efa39aeb7dc5_2 e
example : tests check_efa39aeb7dc5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第二条（节选）　四川省行政区域内的安全生产监督管理和生产经营单位及其从业人员在生产经营活动过程中的安全生产适用本条例。
直接适用与事项核对
-/
def check_57de30009e03_2 : Rule :=
  ⟨none, "四川省行政区域内的安全生产监督管理和生产经营单位及其从业人员在生产经营活动过程中的安全生产", .direct, "本条例", false⟩
theorem rule_57de30009e03_2 (e : Evidence) :
    review check_57de30009e03_2 e = expected check_57de30009e03_2 ↔ applies check_57de30009e03_2 e :=
  conclusion_iff check_57de30009e03_2 e
example : tests check_57de30009e03_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
