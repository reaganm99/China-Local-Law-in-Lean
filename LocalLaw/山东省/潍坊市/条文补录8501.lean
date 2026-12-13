import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第四十条（节选）　其他部门、单位办理热线事项，参照本条例规定执行。
参照执行与事项核对
-/
def check_fd39b590c43e_40 : Rule :=
  ⟨none, "其他部门、单位办理热线事项", .byReference, "本条例规定执行", false⟩
theorem rule_fd39b590c43e_40 (e : Evidence) :
    review check_fd39b590c43e_40 e = expected check_fd39b590c43e_40 ↔ applies check_fd39b590c43e_40 e :=
  conclusion_iff check_fd39b590c43e_40 e
example : tests check_fd39b590c43e_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第三十九条（节选）　在本市行政区域内举办的赛事、演艺等活动参照本条例执行。
参照执行与事项核对
-/
def check_f2fc287c1390_39 : Rule :=
  ⟨some "在本市行政区域内", "举办的赛事、演艺等活动", .byReference, "本条例执行", false⟩
theorem rule_f2fc287c1390_39 (e : Evidence) :
    review check_f2fc287c1390_39 e = expected check_f2fc287c1390_39 ↔ applies check_f2fc287c1390_39 e :=
  conclusion_iff check_f2fc287c1390_39 e
example : tests check_f2fc287c1390_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第四十条（节选）　市属开发区管理委员会在规定的职责范围内参照本条例执行。
参照执行与事项核对
-/
def check_f2fc287c1390_40 : Rule :=
  ⟨none, "市属开发区管理委员会在规定的职责范围内", .byReference, "本条例执行", false⟩
theorem rule_f2fc287c1390_40 (e : Evidence) :
    review check_f2fc287c1390_40 e = expected check_f2fc287c1390_40 ↔ applies check_f2fc287c1390_40 e :=
  conclusion_iff check_f2fc287c1390_40 e
example : tests check_f2fc287c1390_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第三条（节选）　人工培育的以生产木材为主要目的的商品林不适用本规定。
排除适用与事项核对
-/
def check_a93356ec1a65_3 : Rule :=
  ⟨none, "人工培育的以生产木材为主要目的的商品林", .exclude, "本规定", false⟩
theorem rule_a93356ec1a65_3 (e : Evidence) :
    review check_a93356ec1a65_3 e = expected check_a93356ec1a65_3 ↔ applies check_a93356ec1a65_3 e :=
  conclusion_iff check_a93356ec1a65_3 e
example : tests check_a93356ec1a65_3 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第二条（节选）　本条例适用于本市管辖海域内海洋牧场的规划建设、开发利用、生态保护、监督管理等相关活动。
直接适用与事项核对
-/
def check_ffb29b320ede_2 : Rule :=
  ⟨none, "本市管辖海域内海洋牧场的规划建设、开发利用、生态保护、监督管理等相关活动", .direct, "本条例", false⟩
theorem rule_ffb29b320ede_2 (e : Evidence) :
    review check_ffb29b320ede_2 e = expected check_ffb29b320ede_2 ↔ applies check_ffb29b320ede_2 e :=
  conclusion_iff check_ffb29b320ede_2 e
example : tests check_ffb29b320ede_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文节选
第二条（节选）　本市行政区域内燃气的规划、工程建设、经营、使用、设施保护及相关管理等活动，适用本规定。
直接适用与事项核对
-/
def check_bfa8c2f07ff7_2 : Rule :=
  ⟨some "本市行政区域内", "燃气的规划、工程建设、经营、使用、设施保护及相关管理等活动", .direct, "本规定", false⟩
theorem rule_bfa8c2f07ff7_2 (e : Evidence) :
    review check_bfa8c2f07ff7_2 e = expected check_bfa8c2f07ff7_2 ↔ applies check_bfa8c2f07ff7_2 e :=
  conclusion_iff check_bfa8c2f07ff7_2 e
example : tests check_bfa8c2f07ff7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第二条（节选）　青州古城的规划、保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_b4d17d614b45_2 : Rule :=
  ⟨none, "青州古城的规划、保护、管理和利用", .direct, "本条例", false⟩
theorem rule_b4d17d614b45_2 (e : Evidence) :
    review check_b4d17d614b45_2 e = expected check_b4d17d614b45_2 ↔ applies check_b4d17d614b45_2 e :=
  conclusion_iff check_b4d17d614b45_2 e
example : tests check_b4d17d614b45_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
