import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《嘉兴市住房租赁管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
原文节选
第二条（节选）　本市行政区域内的住房租赁及其监督管理，适用本规定。
独立分句的直接适用与事项核对
-/
def check_9ec12d692b17_2 : Rule :=
  ⟨some "本市行政区域内", "的住房租赁及其监督管理", .direct, "本规定", false⟩
theorem rule_9ec12d692b17_2 (e : Evidence) :
    review check_9ec12d692b17_2 e = expected check_9ec12d692b17_2 ↔ applies check_9ec12d692b17_2 e :=
  conclusion_iff check_9ec12d692b17_2 e
example : tests check_9ec12d692b17_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第二条（节选）　本市行政区域内的养犬行为以及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_9afbb6882797_2 : Rule :=
  ⟨some "本市行政区域内", "的养犬行为以及相关管理活动", .direct, "本条例", false⟩
theorem rule_9afbb6882797_2 (e : Evidence) :
    review check_9afbb6882797_2 e = expected check_9afbb6882797_2 ↔ applies check_9afbb6882797_2 e :=
  conclusion_iff check_9afbb6882797_2 e
example : tests check_9afbb6882797_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_75f964af02f9_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_75f964af02f9_2 (e : Evidence) :
    review check_75f964af02f9_2 e = expected check_75f964af02f9_2 ↔ applies check_75f964af02f9_2 e :=
  conclusion_iff check_75f964af02f9_2 e
example : tests check_75f964af02f9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
