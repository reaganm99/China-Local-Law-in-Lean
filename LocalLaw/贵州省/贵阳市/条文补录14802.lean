import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第二条（节选）　常务委员会讨论、决定本行政区域的重大事项适用本规定。
直接适用与事项核对
-/
def check_632d27a5ca05_2 : Rule :=
  ⟨none, "常务委员会讨论、决定本行政区域的重大事项", .direct, "本规定", false⟩
theorem rule_632d27a5ca05_2 (e : Evidence) :
    review check_632d27a5ca05_2 e = expected check_632d27a5ca05_2 ↔ applies check_632d27a5ca05_2 e :=
  conclusion_iff check_632d27a5ca05_2 e
example : tests check_632d27a5ca05_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市城镇居住区配套养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75
原文节选
第二条（节选）　本规定适用于本市行政区域城镇范围和县级人民政府根据管理需要确定的区域范围内居住区配套建设养老服务设施的规划、建设、移交等管理工作和相关活动。
直接适用与事项核对
-/
def check_f8a46b64dcfa_2 : Rule :=
  ⟨none, "本市行政区域城镇范围和县级人民政府根据管理需要确定的区域范围内居住区配套建设养老服务设施的规划、建设、移交等管理工作和相关活动", .direct, "本规定", false⟩
theorem rule_f8a46b64dcfa_2 (e : Evidence) :
    review check_f8a46b64dcfa_2 e = expected check_f8a46b64dcfa_2 ↔ applies check_f8a46b64dcfa_2 e :=
  conclusion_iff check_f8a46b64dcfa_2 e
example : tests check_f8a46b64dcfa_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
