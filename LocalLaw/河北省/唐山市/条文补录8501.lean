import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第三十八条（节选）　实行独立核算的村民小组的集体资产管理参照本条例执行。
参照执行与事项核对
-/
def check_0ddfff664a6d_38 : Rule :=
  ⟨none, "实行独立核算的村民小组的集体资产管理", .byReference, "本条例执行", false⟩
theorem rule_0ddfff664a6d_38 (e : Evidence) :
    review check_0ddfff664a6d_38 e = expected check_0ddfff664a6d_38 ↔ applies check_0ddfff664a6d_38 e :=
  conclusion_iff check_0ddfff664a6d_38 e
example : tests check_0ddfff664a6d_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第二条（节选）　本条例适用于本市城市规划区和县城（县级市）规划区、建制镇规划区内绿化的规划与建设、管理与保护和监督与检查。
直接适用与事项核对
-/
def check_5a6112abb562_2 : Rule :=
  ⟨none, "本市城市规划区和县城（县级市）规划区、建制镇规划区内绿化的规划与建设、管理与保护和监督与检查", .direct, "本条例", false⟩
theorem rule_5a6112abb562_2 (e : Evidence) :
    review check_5a6112abb562_2 e = expected check_5a6112abb562_2 ↔ applies check_5a6112abb562_2 e :=
  conclusion_iff check_5a6112abb562_2 e
example : tests check_5a6112abb562_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第二条（节选）　截瘫疗养院的保护利用和监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_b49eaeb42fd1_2 : Rule :=
  ⟨none, "截瘫疗养院的保护利用和监督管理等活动", .direct, "本条例", false⟩
theorem rule_b49eaeb42fd1_2 (e : Evidence) :
    review check_b49eaeb42fd1_2 e = expected check_b49eaeb42fd1_2 ↔ applies check_b49eaeb42fd1_2 e :=
  conclusion_iff check_b49eaeb42fd1_2 e
example : tests check_b49eaeb42fd1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第二条（节选）　本市行政区域范围内房地产转让、房地产抵押、房屋租赁、房地产中介服务和相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_988c0010ec3c_2 : Rule :=
  ⟨some "本市行政区域范围内", "房地产转让、房地产抵押、房屋租赁、房地产中介服务和相关管理活动", .direct, "本条例", false⟩
theorem rule_988c0010ec3c_2 (e : Evidence) :
    review check_988c0010ec3c_2 e = expected check_988c0010ec3c_2 ↔ applies check_988c0010ec3c_2 e :=
  conclusion_iff check_988c0010ec3c_2 e
example : tests check_988c0010ec3c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第二条（节选）　本办法适用于本市管辖的河道、水库、灌渠、堤防、闸涵、分滞洪区、输水管道、排灌站、水电站、机井等水利工程及其附属设施的管理。
直接适用与事项核对
-/
def check_1e9999bb8be1_2 : Rule :=
  ⟨none, "本市管辖的河道、水库、灌渠、堤防、闸涵、分滞洪区、输水管道、排灌站、水电站、机井等水利工程及其附属设施的管理", .direct, "本办法", false⟩
theorem rule_1e9999bb8be1_2 (e : Evidence) :
    review check_1e9999bb8be1_2 e = expected check_1e9999bb8be1_2 ↔ applies check_1e9999bb8be1_2 e :=
  conclusion_iff check_1e9999bb8be1_2 e
example : tests check_1e9999bb8be1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第二条（节选）　本市港口的规划与建设、经营与服务、安全与监督管理及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_931d96bd138a_2 : Rule :=
  ⟨none, "本市港口的规划与建设、经营与服务、安全与监督管理及其相关活动", .direct, "本条例", false⟩
theorem rule_931d96bd138a_2 (e : Evidence) :
    review check_931d96bd138a_2 e = expected check_931d96bd138a_2 ↔ applies check_931d96bd138a_2 e :=
  conclusion_iff check_931d96bd138a_2 e
example : tests check_931d96bd138a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
