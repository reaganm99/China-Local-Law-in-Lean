import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第五十五条（节选）　本市行政区域内的经济开发区、工业园区、科技园区等，以及未设镇建制的城市型居民区可以参照本条例执行。
可选参照与事项核对
-/
def check_70b5883bd33c_55 : Rule :=
  ⟨some "本市行政区域内", "的经济开发区、工业园区、科技园区等，以及未设镇建制的城市型居民区", .optional, "本条例执行", false⟩
theorem rule_70b5883bd33c_55 (e : Evidence) :
    review check_70b5883bd33c_55 e = expected check_70b5883bd33c_55 ↔ applies check_70b5883bd33c_55 e :=
  conclusion_iff check_70b5883bd33c_55 e
example : tests check_70b5883bd33c_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第三十八条（节选）　城区以及建制镇所在地以外实行城市化管理的区域可以参照本条例执行。
可选参照与事项核对
-/
def check_640436e9e365_38 : Rule :=
  ⟨none, "城区以及建制镇所在地以外实行城市化管理的区域", .optional, "本条例执行", false⟩
theorem rule_640436e9e365_38 (e : Evidence) :
    review check_640436e9e365_38 e = expected check_640436e9e365_38 ↔ applies check_640436e9e365_38 e :=
  conclusion_iff check_640436e9e365_38 e
example : tests check_640436e9e365_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
