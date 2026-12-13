import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第五十四条（节选）　本市城市建成区外的地下管线管理，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_34d68d0bc6cb_54 : Rule :=
  ⟨none, "本市城市建成区外的地下管线管理", .byReference, "本条例执行", false⟩
theorem rule_34d68d0bc6cb_54 (e : Evidence) :
    review check_34d68d0bc6cb_54 e = expected check_34d68d0bc6cb_54 ↔ applies check_34d68d0bc6cb_54 e :=
  conclusion_iff check_34d68d0bc6cb_54 e
example : tests check_34d68d0bc6cb_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第二条（节选）　本市行政区域内生产经营单位的安全生产及其监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_4731334622b0_2 : Rule :=
  ⟨some "本市行政区域内", "生产经营单位的安全生产及其监督管理活动", .direct, "本条例", false⟩
theorem rule_4731334622b0_2 (e : Evidence) :
    review check_4731334622b0_2 e = expected check_4731334622b0_2 ↔ applies check_4731334622b0_2 e :=
  conclusion_iff check_4731334622b0_2 e
example : tests check_4731334622b0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第二条（节选）　本市行政区域内国有土地上合法建造并投入使用的房屋使用安全管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b95c3b1f5bf4_2 : Rule :=
  ⟨some "本市行政区域内", "国有土地上合法建造并投入使用的房屋使用安全管理", .direct, "本条例", false⟩
theorem rule_b95c3b1f5bf4_2 (e : Evidence) :
    review check_b95c3b1f5bf4_2 e = expected check_b95c3b1f5bf4_2 ↔ applies check_b95c3b1f5bf4_2 e :=
  conclusion_iff check_b95c3b1f5bf4_2 e
example : tests check_b95c3b1f5bf4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第二条（节选）　本市行政区域内机动车和非道路移动机械排放大气污染物的防治适用本规定。
独立分句的直接适用与事项核对
-/
def check_f786fecdf63c_2 : Rule :=
  ⟨some "本市行政区域内", "机动车和非道路移动机械排放大气污染物的防治", .direct, "本规定", false⟩
theorem rule_f786fecdf63c_2 (e : Evidence) :
    review check_f786fecdf63c_2 e = expected check_f786fecdf63c_2 ↔ applies check_f786fecdf63c_2 e :=
  conclusion_iff check_f786fecdf63c_2 e
example : tests check_f786fecdf63c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
