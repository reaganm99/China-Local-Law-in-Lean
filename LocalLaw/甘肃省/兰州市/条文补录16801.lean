import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第四十二条（节选）　无公害瓜果、百合、马铃薯、食用菌等农产品的生产、经营和管理，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_903d833d992e_42 : Rule :=
  ⟨none, "无公害瓜果、百合、马铃薯、食用菌等农产品的生产、经营和管理", .byReference, "本条例执行", false⟩
theorem rule_903d833d992e_42 (e : Evidence) :
    review check_903d833d992e_42 e = expected check_903d833d992e_42 ↔ applies check_903d833d992e_42 e :=
  conclusion_iff check_903d833d992e_42 e
example : tests check_903d833d992e_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文节选
第十三条（节选）　机关、部队、厂矿、医院、学校等单位的内部食堂、饭店、招待所的清真餐厅参照本办法执行。
独立分句的参照执行与事项核对
-/
def check_b7995debe37b_13 : Rule :=
  ⟨none, "机关、部队、厂矿、医院、学校等单位的内部食堂、饭店、招待所的清真餐厅", .byReference, "本办法执行", false⟩
theorem rule_b7995debe37b_13 (e : Evidence) :
    review check_b7995debe37b_13 e = expected check_b7995debe37b_13 ↔ applies check_b7995debe37b_13 e :=
  conclusion_iff check_b7995debe37b_13 e
example : tests check_b7995debe37b_13 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
