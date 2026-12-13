import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第六十四条（节选）　抢险救灾及其他临时性房屋建筑和农民自建低层住宅的建筑装饰装修活动，不适用本条例。
独立分句的排除适用与事项核对
-/
def check_f4013dba9c85_64 : Rule :=
  ⟨none, "抢险救灾及其他临时性房屋建筑和农民自建低层住宅的建筑装饰装修活动", .exclude, "本条例", false⟩
theorem rule_f4013dba9c85_64 (e : Evidence) :
    review check_f4013dba9c85_64 e = expected check_f4013dba9c85_64 ↔ applies check_f4013dba9c85_64 e :=
  conclusion_iff check_f4013dba9c85_64 e
example : tests check_f4013dba9c85_64 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第二条（节选）　本市行政区域内特种行业的治安管理适用本条例。
独立分句的直接适用与事项核对
-/
def check_89ac5b2ca3da_2 : Rule :=
  ⟨some "本市行政区域内", "特种行业的治安管理", .direct, "本条例", false⟩
theorem rule_89ac5b2ca3da_2 (e : Evidence) :
    review check_89ac5b2ca3da_2 e = expected check_89ac5b2ca3da_2 ↔ applies check_89ac5b2ca3da_2 e :=
  conclusion_iff check_89ac5b2ca3da_2 e
example : tests check_89ac5b2ca3da_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
