import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第二条（节选）　本条例适用于本市行政区域内机动车停车场的规划、建设、使用、管理等活动。
独立分句的直接适用与事项核对
-/
def check_526414e6e088_2 : Rule :=
  ⟨some "本市行政区域内", "机动车停车场的规划、建设、使用、管理等活动", .direct, "本条例", false⟩
theorem rule_526414e6e088_2 (e : Evidence) :
    review check_526414e6e088_2 e = expected check_526414e6e088_2 ↔ applies check_526414e6e088_2 e :=
  conclusion_iff check_526414e6e088_2 e
example : tests check_526414e6e088_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第二条（节选）　本条例适用于本市城市建成区，县人民政府所在地镇建成区，以及市、县（市、区）人民政府（含黄石经济技术开发区管委会，下同）划定并公布实行城市化管理的其他区域内的养犬行为及其相关活动。
独立分句的直接适用与事项核对
-/
def check_10b47653f684_2 : Rule :=
  ⟨none, "本市城市建成区，县人民政府所在地镇建成区，以及市、县（市、区）人民政府（含黄石经济技术开发区管委会，下同）划定并公布实行城市化管理的其他区域内的养犬行为及其相关活动", .direct, "本条例", false⟩
theorem rule_10b47653f684_2 (e : Evidence) :
    review check_10b47653f684_2 e = expected check_10b47653f684_2 ↔ applies check_10b47653f684_2 e :=
  conclusion_iff check_10b47653f684_2 e
example : tests check_10b47653f684_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第五十一条（节选）　本市其他房屋的危险房屋治理、应急管理等参照本条例的有关规定执行。
独立分句的参照执行与事项核对
-/
def check_706422380809_51 : Rule :=
  ⟨none, "本市其他房屋的危险房屋治理、应急管理等", .byReference, "本条例的有关规定执行", true⟩
theorem rule_706422380809_51 (e : Evidence) :
    review check_706422380809_51 e = expected check_706422380809_51 ↔ applies check_706422380809_51 e :=
  conclusion_iff check_706422380809_51 e
example : tests check_706422380809_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

end LocalLaw.Supplement
