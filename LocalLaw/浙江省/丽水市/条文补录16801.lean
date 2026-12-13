import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e412f7978218_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_e412f7978218_2 (e : Evidence) :
    review check_e412f7978218_2 e = expected check_e412f7978218_2 ↔ applies check_e412f7978218_2 e :=
  conclusion_iff check_e412f7978218_2 e
example : tests check_e412f7978218_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第二条（节选）　本市行政区域内城市建成区、县人民政府所在地中心城区和省级以上开发区（园区）实行城市化管理的区域，以及市、县（市、区）人民政府划定并公布的实行城市化管理的其他区域的养犬行为及其管理活动，适用本规定。
独立分句的直接适用与事项核对
-/
def check_839a5fcdf7d8_2 : Rule :=
  ⟨some "本市行政区域内", "城市建成区、县人民政府所在地中心城区和省级以上开发区（园区）实行城市化管理的区域，以及市、县（市、区）人民政府划定并公布的实行城市化管理的其他区域的养犬行为及其管理活动", .direct, "本规定", false⟩
theorem rule_839a5fcdf7d8_2 (e : Evidence) :
    review check_839a5fcdf7d8_2 e = expected check_839a5fcdf7d8_2 ↔ applies check_839a5fcdf7d8_2 e :=
  conclusion_iff check_839a5fcdf7d8_2 e
example : tests check_839a5fcdf7d8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第五十九条（节选）　办公楼、商场、工业厂房、医院、学校等非住宅的物业管理可参照本条例执行。
独立分句的可选参照与事项核对
-/
def check_515ba591fc22_59 : Rule :=
  ⟨none, "办公楼、商场、工业厂房、医院、学校等非住宅的物业管理", .optional, "本条例执行", false⟩
theorem rule_515ba591fc22_59 (e : Evidence) :
    review check_515ba591fc22_59 e = expected check_515ba591fc22_59 ↔ applies check_515ba591fc22_59 e :=
  conclusion_iff check_515ba591fc22_59 e
example : tests check_515ba591fc22_59 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
