import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第二条（节选）　本条例适用于本市市区和怀远县、五河县、固镇县实施城市化管理区域内的城市管理活动。
直接适用与事项核对
-/
def check_06a49b6dc57f_2 : Rule :=
  ⟨none, "本市市区和怀远县、五河县、固镇县实施城市化管理区域内的城市管理活动", .direct, "本条例", false⟩
theorem rule_06a49b6dc57f_2 (e : Evidence) :
    review check_06a49b6dc57f_2 e = expected check_06a49b6dc57f_2 ↔ applies check_06a49b6dc57f_2 e :=
  conclusion_iff check_06a49b6dc57f_2 e
example : tests check_06a49b6dc57f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第二条（节选）　本条例适用于本市城市规划区和县人民政府所在地的镇规划区的绿化规划、建设、保护和管理。
直接适用与事项核对
-/
def check_28538618fb8a_2 : Rule :=
  ⟨none, "本市城市规划区和县人民政府所在地的镇规划区的绿化规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_28538618fb8a_2 (e : Evidence) :
    review check_28538618fb8a_2 e = expected check_28538618fb8a_2 ↔ applies check_28538618fb8a_2 e :=
  conclusion_iff check_28538618fb8a_2 e
example : tests check_28538618fb8a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第十八条（节选）　在本市行政区域外取得临时通行标识且在有效期的电动自行车，在本市道路上行驶适用本规定。
直接适用与事项核对
-/
def check_e43c8de0c809_18 : Rule :=
  ⟨none, "在本市行政区域外取得临时通行标识且在有效期的电动自行车，在本市道路上行驶", .direct, "本规定", false⟩
theorem rule_e43c8de0c809_18 (e : Evidence) :
    review check_e43c8de0c809_18 e = expected check_e43c8de0c809_18 ↔ applies check_e43c8de0c809_18 e :=
  conclusion_iff check_e43c8de0c809_18 e
example : tests check_e43c8de0c809_18 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第二条（节选）　本条例适用于龙子湖景区的规划、建设、保护、利用和管理。
直接适用与事项核对
-/
def check_71a5902281b4_2 : Rule :=
  ⟨none, "龙子湖景区的规划、建设、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_71a5902281b4_2 (e : Evidence) :
    review check_71a5902281b4_2 e = expected check_71a5902281b4_2 ↔ applies check_71a5902281b4_2 e :=
  conclusion_iff check_71a5902281b4_2 e
example : tests check_71a5902281b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯不适用本条例。
排除适用与事项核对
-/
def check_ec22b26bd359_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本条例", false⟩
theorem rule_ec22b26bd359_2 (e : Evidence) :
    review check_ec22b26bd359_2 e = expected check_ec22b26bd359_2 ↔ applies check_ec22b26bd359_2 e :=
  conclusion_iff check_ec22b26bd359_2 e
example : tests check_ec22b26bd359_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
