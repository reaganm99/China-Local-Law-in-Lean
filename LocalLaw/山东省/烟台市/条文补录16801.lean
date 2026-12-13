import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第二条（节选）　本市行政区域内停车设施的规划、建设、使用以及与停车有关的监督管理和服务活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_1bd7a1e7e2e0_2 : Rule :=
  ⟨some "本市行政区域内", "停车设施的规划、建设、使用以及与停车有关的监督管理和服务活动", .direct, "本条例", false⟩
theorem rule_1bd7a1e7e2e0_2 (e : Evidence) :
    review check_1bd7a1e7e2e0_2 e = expected check_1bd7a1e7e2e0_2 ↔ applies check_1bd7a1e7e2e0_2 e :=
  conclusion_iff check_1bd7a1e7e2e0_2 e
example : tests check_1bd7a1e7e2e0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第二条（节选）　本条例适用于本市行政区域内合法建造且已投入使用房屋的使用、检查、维护、安全鉴定、危险治理等安全管理活动。
独立分句的直接适用与事项核对
-/
def check_07aa9b60418a_2 : Rule :=
  ⟨some "本市行政区域内", "合法建造且已投入使用房屋的使用、检查、维护、安全鉴定、危险治理等安全管理活动", .direct, "本条例", false⟩
theorem rule_07aa9b60418a_2 (e : Evidence) :
    review check_07aa9b60418a_2 e = expected check_07aa9b60418a_2 ↔ applies check_07aa9b60418a_2 e :=
  conclusion_iff check_07aa9b60418a_2 e
example : tests check_07aa9b60418a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
