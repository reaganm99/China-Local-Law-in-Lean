import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第二十五条（节选）　酒店、餐馆、农家乐等餐饮经营者在其经营场所以外承办聚餐活动的，参照本条例规定执行。
参照执行与事项核对
-/
def check_0cfe4cb3aca7_25 : Rule :=
  ⟨none, "酒店、餐馆、农家乐等餐饮经营者在其经营场所以外承办聚餐活动的", .byReference, "本条例规定执行", false⟩
theorem rule_0cfe4cb3aca7_25 (e : Evidence) :
    review check_0cfe4cb3aca7_25 e = expected check_0cfe4cb3aca7_25 ↔ applies check_0cfe4cb3aca7_25 e :=
  conclusion_iff check_0cfe4cb3aca7_25 e
example : tests check_0cfe4cb3aca7_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第二条（节选）　本条例适用于本行政区域内市、县（市、区）人民政府所在地的城市建成区和开发区、科技园区、工矿区及其他实行城市化管理的地区。
直接适用与事项核对
-/
def check_acb4bdf41d93_2 : Rule :=
  ⟨none, "本行政区域内市、县（市、区）人民政府所在地的城市建成区和开发区、科技园区、工矿区及其他实行城市化管理的地区", .direct, "本条例", false⟩
theorem rule_acb4bdf41d93_2 (e : Evidence) :
    review check_acb4bdf41d93_2 e = expected check_acb4bdf41d93_2 ↔ applies check_acb4bdf41d93_2 e :=
  conclusion_iff check_acb4bdf41d93_2 e
example : tests check_acb4bdf41d93_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第七十八条（节选）　城市建制镇的市容市貌管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_acb4bdf41d93_78 : Rule :=
  ⟨none, "城市建制镇的市容市貌管理", .optional, "本条例执行", false⟩
theorem rule_acb4bdf41d93_78 (e : Evidence) :
    review check_acb4bdf41d93_78 e = expected check_acb4bdf41d93_78 ↔ applies check_acb4bdf41d93_78 e :=
  conclusion_iff check_acb4bdf41d93_78 e
example : tests check_acb4bdf41d93_78 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第二条（节选）　宝塔山的保护、管理和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_f598022aefb8_2 : Rule :=
  ⟨none, "宝塔山的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_f598022aefb8_2 (e : Evidence) :
    review check_f598022aefb8_2 e = expected check_f598022aefb8_2 ↔ applies check_f598022aefb8_2 e :=
  conclusion_iff check_f598022aefb8_2 e
example : tests check_f598022aefb8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第二条（节选）　本市革命旧址的保护、管理和利用等活动，适用本办法。
直接适用与事项核对
-/
def check_424ec1f04578_2 : Rule :=
  ⟨none, "本市革命旧址的保护、管理和利用等活动", .direct, "本办法", false⟩
theorem rule_424ec1f04578_2 (e : Evidence) :
    review check_424ec1f04578_2 e = expected check_424ec1f04578_2 ↔ applies check_424ec1f04578_2 e :=
  conclusion_iff check_424ec1f04578_2 e
example : tests check_424ec1f04578_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第二条（节选）　本条例适用于本市行政区域延河流域的河流、渠道、水库等地表水体以及地下水体的污染防治。
直接适用与事项核对
-/
def check_58458c5574c3_2 : Rule :=
  ⟨none, "本市行政区域延河流域的河流、渠道、水库等地表水体以及地下水体的污染防治", .direct, "本条例", false⟩
theorem rule_58458c5574c3_2 (e : Evidence) :
    review check_58458c5574c3_2 e = expected check_58458c5574c3_2 ↔ applies check_58458c5574c3_2 e :=
  conclusion_iff check_58458c5574c3_2 e
example : tests check_58458c5574c3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第四十一条（节选）　本市行政区域其他河流流域水污染防治参照本条例规定执行。
参照执行与事项核对
-/
def check_58458c5574c3_41 : Rule :=
  ⟨none, "本市行政区域其他河流流域水污染防治", .byReference, "本条例规定执行", false⟩
theorem rule_58458c5574c3_41 (e : Evidence) :
    review check_58458c5574c3_41 e = expected check_58458c5574c3_41 ↔ applies check_58458c5574c3_41 e :=
  conclusion_iff check_58458c5574c3_41 e
example : tests check_58458c5574c3_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第二十三条（节选）　本市行政区域内的秦长城、明长城保护参照本条例执行。
参照执行与事项核对
-/
def check_e7cd2e14b1ae_23 : Rule :=
  ⟨some "本市行政区域内", "的秦长城、明长城保护", .byReference, "本条例执行", false⟩
theorem rule_e7cd2e14b1ae_23 (e : Evidence) :
    review check_e7cd2e14b1ae_23 e = expected check_e7cd2e14b1ae_23 ↔ applies check_e7cd2e14b1ae_23 e :=
  conclusion_iff check_e7cd2e14b1ae_23 e
example : tests check_e7cd2e14b1ae_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
