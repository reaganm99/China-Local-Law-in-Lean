import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第五十五条（节选）　非住宅小区物业管理，参照本条例执行。
参照执行与事项核对
-/
def check_e2d60c21cc54_55 : Rule :=
  ⟨none, "非住宅小区物业管理", .byReference, "本条例执行", false⟩
theorem rule_e2d60c21cc54_55 (e : Evidence) :
    review check_e2d60c21cc54_55 e = expected check_e2d60c21cc54_55 ↔ applies check_e2d60c21cc54_55 e :=
  conclusion_iff check_e2d60c21cc54_55 e
example : tests check_e2d60c21cc54_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第二条（节选）　本市城区范围内建筑物外立面的维护、改造、利用及其管理，适用本条例。
直接适用与事项核对
-/
def check_7972b8d2b3c5_2 : Rule :=
  ⟨some "本市城区范围内", "建筑物外立面的维护、改造、利用及其管理", .direct, "本条例", false⟩
theorem rule_7972b8d2b3c5_2 (e : Evidence) :
    review check_7972b8d2b3c5_2 e = expected check_7972b8d2b3c5_2 ↔ applies check_7972b8d2b3c5_2 e :=
  conclusion_iff check_7972b8d2b3c5_2 e
example : tests check_7972b8d2b3c5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第十九条（节选）　本市所辖各市、县、自治县城区建筑物外立面的监督管理工作，可以参照本条例执行。
可选参照与事项核对
-/
def check_7972b8d2b3c5_19 : Rule :=
  ⟨none, "本市所辖各市、县、自治县城区建筑物外立面的监督管理工作", .optional, "本条例执行", false⟩
theorem rule_7972b8d2b3c5_19 (e : Evidence) :
    review check_7972b8d2b3c5_19 e = expected check_7972b8d2b3c5_19 ↔ applies check_7972b8d2b3c5_19 e :=
  conclusion_iff check_7972b8d2b3c5_19 e
example : tests check_7972b8d2b3c5_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第三条（节选）　本市城区滨江区域内风貌的规划、建设、保护以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_6fdaed2cfb66_3 : Rule :=
  ⟨none, "本市城区滨江区域内风貌的规划、建设、保护以及相关管理活动", .direct, "本条例", false⟩
theorem rule_6fdaed2cfb66_3 (e : Evidence) :
    review check_6fdaed2cfb66_3 e = expected check_6fdaed2cfb66_3 ↔ applies check_6fdaed2cfb66_3 e :=
  conclusion_iff check_6fdaed2cfb66_3 e
example : tests check_6fdaed2cfb66_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第二条（节选）　本市城区范围内重点绿地保护，适用本条例。
直接适用与事项核对
-/
def check_b0a44e93ee50_2 : Rule :=
  ⟨some "本市城区范围内", "重点绿地保护", .direct, "本条例", false⟩
theorem rule_b0a44e93ee50_2 (e : Evidence) :
    review check_b0a44e93ee50_2 e = expected check_b0a44e93ee50_2 ↔ applies check_b0a44e93ee50_2 e :=
  conclusion_iff check_b0a44e93ee50_2 e
example : tests check_b0a44e93ee50_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第二条（节选）　黄柏河流域的规划、保护、利用以及污染防治，适用本条例。
直接适用与事项核对
-/
def check_97c124674c42_2 : Rule :=
  ⟨none, "黄柏河流域的规划、保护、利用以及污染防治", .direct, "本条例", false⟩
theorem rule_97c124674c42_2 (e : Evidence) :
    review check_97c124674c42_2 e = expected check_97c124674c42_2 ↔ applies check_97c124674c42_2 e :=
  conclusion_iff check_97c124674c42_2 e
example : tests check_97c124674c42_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
