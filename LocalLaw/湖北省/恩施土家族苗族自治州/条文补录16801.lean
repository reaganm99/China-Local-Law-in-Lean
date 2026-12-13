import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第二条（节选）　本办法适用于本州行政区域内茶种质资源保护、品种选育、种植加工、质量管控、品牌建设、文化推广、产业扶持与服务等茶产业发展的相关活动。
独立分句的直接适用与事项核对
-/
def check_da81aaf6bfe0_2 : Rule :=
  ⟨some "本州行政区域内", "茶种质资源保护、品种选育、种植加工、质量管控、品牌建设、文化推广、产业扶持与服务等茶产业发展的相关活动", .direct, "本办法", false⟩
theorem rule_da81aaf6bfe0_2 (e : Evidence) :
    review check_da81aaf6bfe0_2 e = expected check_da81aaf6bfe0_2 ↔ applies check_da81aaf6bfe0_2 e :=
  conclusion_iff check_da81aaf6bfe0_2 e
example : tests check_da81aaf6bfe0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第二条（节选）　本条例适用于本州行政区域内硒资源保护与利用工作。
独立分句的直接适用与事项核对
-/
def check_8aceb647e993_2 : Rule :=
  ⟨some "本州行政区域内", "硒资源保护与利用工作", .direct, "本条例", false⟩
theorem rule_8aceb647e993_2 (e : Evidence) :
    review check_8aceb647e993_2 e = expected check_8aceb647e993_2 ↔ applies check_8aceb647e993_2 e :=
  conclusion_iff check_8aceb647e993_2 e
example : tests check_8aceb647e993_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
