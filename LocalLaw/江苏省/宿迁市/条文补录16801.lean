import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第二条（节选）　本市行政区域内的养犬行为及其相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_c80d78761488_2 : Rule :=
  ⟨some "本市行政区域内", "的养犬行为及其相关管理活动", .direct, "本条例", false⟩
theorem rule_c80d78761488_2 (e : Evidence) :
    review check_c80d78761488_2 e = expected check_c80d78761488_2 ↔ applies check_c80d78761488_2 e :=
  conclusion_iff check_c80d78761488_2 e
example : tests check_c80d78761488_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第五十三条（节选）　企业事业等单位用地红线范围内的自用管线的规划、建设、维护、信息与档案管理，不适用本条例。
独立分句的排除适用与事项核对
-/
def check_2321b96cf4fd_53 : Rule :=
  ⟨none, "企业事业等单位用地红线范围内的自用管线的规划、建设、维护、信息与档案管理", .exclude, "本条例", false⟩
theorem rule_2321b96cf4fd_53 (e : Evidence) :
    review check_2321b96cf4fd_53 e = expected check_2321b96cf4fd_53 ↔ applies check_2321b96cf4fd_53 e :=
  conclusion_iff check_2321b96cf4fd_53 e
example : tests check_2321b96cf4fd_53 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第二条（节选）　本条例适用于本市行政区域内工业固体废物污染环境的防治。
独立分句的直接适用与事项核对
-/
def check_ba91a7143633_2 : Rule :=
  ⟨some "本市行政区域内", "工业固体废物污染环境的防治", .direct, "本条例", false⟩
theorem rule_ba91a7143633_2 (e : Evidence) :
    review check_ba91a7143633_2 e = expected check_ba91a7143633_2 ↔ applies check_ba91a7143633_2 e :=
  conclusion_iff check_ba91a7143633_2 e
example : tests check_ba91a7143633_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
