import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第四十二条（节选）　村民委员会成员的选举、辞职、罢免、职务终止以及补选，适用《四川省村民委员会选举条例》的规定。
文内指定范围与直接适用
-/
def check_e485c6895669_42 : Rule :=
  ⟨none, "村民委员会成员的选举、辞职、罢免、职务终止以及补选", .direct, "《四川省村民委员会选举条例》的规定", false⟩
theorem rule_e485c6895669_42 (e : Evidence) :
    review check_e485c6895669_42 e = expected check_e485c6895669_42 ↔ applies check_e485c6895669_42 e :=
  conclusion_iff check_e485c6895669_42 e
example : tests check_e485c6895669_42 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第八十六条（节选）　自治条例和单行条例的批准程序，适用《四川省民族自治地方自治条例和单行条例报批程序规定》的规定。
文内指定范围与直接适用
-/
def check_1760ab9b4aa8_86 : Rule :=
  ⟨none, "自治条例和单行条例的批准程序", .direct, "《四川省民族自治地方自治条例和单行条例报批程序规定》的规定", false⟩
theorem rule_1760ab9b4aa8_86 (e : Evidence) :
    review check_1760ab9b4aa8_86 e = expected check_1760ab9b4aa8_86 ↔ applies check_1760ab9b4aa8_86 e :=
  conclusion_iff check_1760ab9b4aa8_86 e
example : tests check_1760ab9b4aa8_86 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
