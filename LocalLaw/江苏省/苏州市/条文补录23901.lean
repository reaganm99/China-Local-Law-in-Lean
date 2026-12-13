import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第二条（节选）　本条例适用于本市行政区域内已投入使用房屋的安全管理，包括房屋使用安全责任认定、房屋使用安全防范、房屋安全鉴定、危险房屋治理和应急处置等管理。
本地文件明列的适用事项或地域
-/
def check_5d58f81c4c83_2 : Rule :=
  ⟨some "本市行政区域内", "已投入使用房屋的安全管理，包括房屋使用安全责任认定、房屋使用安全防范、房屋安全鉴定、危险房屋治理和应急处置等管理", .direct, "本条例", false⟩
theorem rule_5d58f81c4c83_2 (e : Evidence) :
    review check_5d58f81c4c83_2 e = expected check_5d58f81c4c83_2 ↔ applies check_5d58f81c4c83_2 e :=
  conclusion_iff check_5d58f81c4c83_2 e
example : tests check_5d58f81c4c83_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
