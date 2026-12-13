import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第二条（节选）　本条例适用于淮安国家历史文化名城的保护及其相关活动。
直接适用与事项核对
-/
def check_97295f9ae7d5_2 : Rule :=
  ⟨none, "淮安国家历史文化名城的保护及其相关活动", .direct, "本条例", false⟩
theorem rule_97295f9ae7d5_2 (e : Evidence) :
    review check_97295f9ae7d5_2 e = expected check_97295f9ae7d5_2 ↔ applies check_97295f9ae7d5_2 e :=
  conclusion_iff check_97295f9ae7d5_2 e
example : tests check_97295f9ae7d5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第二条（节选）　个人或者家庭自用住宅电梯的安全管理不适用本条例。
排除适用与事项核对
-/
def check_ff2e9311b668_2 : Rule :=
  ⟨none, "个人或者家庭自用住宅电梯的安全管理", .exclude, "本条例", false⟩
theorem rule_ff2e9311b668_2 (e : Evidence) :
    review check_ff2e9311b668_2 e = expected check_ff2e9311b668_2 ↔ applies check_ff2e9311b668_2 e :=
  conclusion_iff check_ff2e9311b668_2 e
example : tests check_ff2e9311b668_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第二条（节选）　本市市区、县城以及实施城市化管理的其他区域停车场的规划、建设、使用和管理活动，适用本条例。
直接适用与事项核对
-/
def check_abb0fd635a27_2 : Rule :=
  ⟨none, "本市市区、县城以及实施城市化管理的其他区域停车场的规划、建设、使用和管理活动", .direct, "本条例", false⟩
theorem rule_abb0fd635a27_2 (e : Evidence) :
    review check_abb0fd635a27_2 e = expected check_abb0fd635a27_2 ↔ applies check_abb0fd635a27_2 e :=
  conclusion_iff check_abb0fd635a27_2 e
example : tests check_abb0fd635a27_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第二十六条（节选）　本市行政区域内经营食用农产品的生鲜超市、社区菜店的管理，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_be9b66173cfc_26 : Rule :=
  ⟨some "本市行政区域内", "经营食用农产品的生鲜超市、社区菜店的管理", .byReference, "本条例有关规定执行", true⟩
theorem rule_be9b66173cfc_26 (e : Evidence) :
    review check_be9b66173cfc_26 e = expected check_be9b66173cfc_26 ↔ applies check_be9b66173cfc_26 e :=
  conclusion_iff check_be9b66173cfc_26 e
example : tests check_be9b66173cfc_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第二条（节选）　本市古淮河的规划、建设、保护、开发利用和管理，适用本条例。
直接适用与事项核对
-/
def check_886a0c835495_2 : Rule :=
  ⟨none, "本市古淮河的规划、建设、保护、开发利用和管理", .direct, "本条例", false⟩
theorem rule_886a0c835495_2 (e : Evidence) :
    review check_886a0c835495_2 e = expected check_886a0c835495_2 ↔ applies check_886a0c835495_2 e :=
  conclusion_iff check_886a0c835495_2 e
example : tests check_886a0c835495_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第二条（节选）　本行政区域内周恩来纪念地（简称纪念地）和纪念设施的保护，适用本条例。
直接适用与事项核对
-/
def check_82a6b1e7246f_2 : Rule :=
  ⟨none, "本行政区域内周恩来纪念地（简称纪念地）和纪念设施的保护", .direct, "本条例", false⟩
theorem rule_82a6b1e7246f_2 (e : Evidence) :
    review check_82a6b1e7246f_2 e = expected check_82a6b1e7246f_2 ↔ applies check_82a6b1e7246f_2 e :=
  conclusion_iff check_82a6b1e7246f_2 e
example : tests check_82a6b1e7246f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第二条（节选）　本市城市、镇规划区内地下管线的规划、建设、维护、信息等管理活动，适用本条例。
直接适用与事项核对
-/
def check_519bd1f33e7f_2 : Rule :=
  ⟨none, "本市城市、镇规划区内地下管线的规划、建设、维护、信息等管理活动", .direct, "本条例", false⟩
theorem rule_519bd1f33e7f_2 (e : Evidence) :
    review check_519bd1f33e7f_2 e = expected check_519bd1f33e7f_2 ↔ applies check_519bd1f33e7f_2 e :=
  conclusion_iff check_519bd1f33e7f_2 e
example : tests check_519bd1f33e7f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第四十七条（节选）　本市城市、镇规划区以外的地下管线管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_519bd1f33e7f_47 : Rule :=
  ⟨none, "本市城市、镇规划区以外的地下管线管理", .optional, "本条例执行", false⟩
theorem rule_519bd1f33e7f_47 (e : Evidence) :
    review check_519bd1f33e7f_47 e = expected check_519bd1f33e7f_47 ↔ applies check_519bd1f33e7f_47 e :=
  conclusion_iff check_519bd1f33e7f_47 e
example : tests check_519bd1f33e7f_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文节选
第二条（节选）　本市市区、县城的建成区以及实施城市化管理的其他区域的市容管理活动适用本条例。
直接适用与事项核对
-/
def check_3abed9de5f4e_2 : Rule :=
  ⟨none, "本市市区、县城的建成区以及实施城市化管理的其他区域的市容管理活动", .direct, "本条例", false⟩
theorem rule_3abed9de5f4e_2 (e : Evidence) :
    review check_3abed9de5f4e_2 e = expected check_3abed9de5f4e_2 ↔ applies check_3abed9de5f4e_2 e :=
  conclusion_iff check_3abed9de5f4e_2 e
example : tests check_3abed9de5f4e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
