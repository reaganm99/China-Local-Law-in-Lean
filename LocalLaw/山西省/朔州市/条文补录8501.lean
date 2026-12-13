import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第六十七条（节选）　业主自行管理或者委托物业服务人管理物业，或者非住宅物业业主实施物业管理的，参照本条例执行。
参照执行与事项核对
-/
def check_038f39fadb8d_67 : Rule :=
  ⟨none, "业主自行管理或者委托物业服务人管理物业，或者非住宅物业业主实施物业管理的", .byReference, "本条例执行", false⟩
theorem rule_038f39fadb8d_67 (e : Evidence) :
    review check_038f39fadb8d_67 e = expected check_038f39fadb8d_67 ↔ applies check_038f39fadb8d_67 e :=
  conclusion_iff check_038f39fadb8d_67 e
example : tests check_038f39fadb8d_67 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第二条（节选）　本市行政区域内，农村村民在城镇开发边界以外的农村集体建设用地上新建、改建、扩建和翻建低层房屋的建设活动以及相关的规划审批、监督管理,适用本条例。
直接适用与事项核对
-/
def check_32cec86be6e9_2 : Rule :=
  ⟨some "本市行政区域内", "，农村村民在城镇开发边界以外的农村集体建设用地上新建、改建、扩建和翻建低层房屋的建设活动以及相关的规划审批、监督管理,", .direct, "本条例", false⟩
theorem rule_32cec86be6e9_2 (e : Evidence) :
    review check_32cec86be6e9_2 e = expected check_32cec86be6e9_2 ↔ applies check_32cec86be6e9_2 e :=
  conclusion_iff check_32cec86be6e9_2 e
example : tests check_32cec86be6e9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第二条（节选）　本条例适用于本市固体废物污染环境的防治及其监督管理活动。
直接适用与事项核对
-/
def check_ed87aab0dcb2_2 : Rule :=
  ⟨none, "本市固体废物污染环境的防治及其监督管理活动", .direct, "本条例", false⟩
theorem rule_ed87aab0dcb2_2 (e : Evidence) :
    review check_ed87aab0dcb2_2 e = expected check_ed87aab0dcb2_2 ↔ applies check_ed87aab0dcb2_2 e :=
  conclusion_iff check_ed87aab0dcb2_2 e
example : tests check_ed87aab0dcb2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第二条（节选）　本市行政区域城市建成区内垃圾的产生、投放、收集、贮存、运输、利用、处置以及相关监督管理等活动适用本条例。
直接适用与事项核对
-/
def check_266a91480f88_2 : Rule :=
  ⟨none, "本市行政区域城市建成区内垃圾的产生、投放、收集、贮存、运输、利用、处置以及相关监督管理等活动", .direct, "本条例", false⟩
theorem rule_266a91480f88_2 (e : Evidence) :
    review check_266a91480f88_2 e = expected check_266a91480f88_2 ↔ applies check_266a91480f88_2 e :=
  conclusion_iff check_266a91480f88_2 e
example : tests check_266a91480f88_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第二条（节选）　本条例适用于全市行政区域内大气污染防治及其监督管理活动。
直接适用与事项核对
-/
def check_65fbfef5b1cd_2 : Rule :=
  ⟨some "全市行政区域内", "大气污染防治及其监督管理活动", .direct, "本条例", false⟩
theorem rule_65fbfef5b1cd_2 (e : Evidence) :
    review check_65fbfef5b1cd_2 e = expected check_65fbfef5b1cd_2 ↔ applies check_65fbfef5b1cd_2 e :=
  conclusion_iff check_65fbfef5b1cd_2 e
example : tests check_65fbfef5b1cd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第二条（节选）　本条例适用于对佛宫寺释迦塔的保护、利用、研究和管理活动。
直接适用与事项核对
-/
def check_f3dfb5f6dd55_2 : Rule :=
  ⟨none, "对佛宫寺释迦塔的保护、利用、研究和管理活动", .direct, "本条例", false⟩
theorem rule_f3dfb5f6dd55_2 (e : Evidence) :
    review check_f3dfb5f6dd55_2 e = expected check_f3dfb5f6dd55_2 ↔ applies check_f3dfb5f6dd55_2 e :=
  conclusion_iff check_f3dfb5f6dd55_2 e
example : tests check_f3dfb5f6dd55_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第二条（节选）　本条例适用于在本市行政区域内从事湿地公园的规划、建设、保护、利用和管理等相关活动。
直接适用与事项核对
-/
def check_e0fcf0415bfe_2 : Rule :=
  ⟨some "在本市行政区域内", "从事湿地公园的规划、建设、保护、利用和管理等相关活动", .direct, "本条例", false⟩
theorem rule_e0fcf0415bfe_2 (e : Evidence) :
    review check_e0fcf0415bfe_2 e = expected check_e0fcf0415bfe_2 ↔ applies check_e0fcf0415bfe_2 e :=
  conclusion_iff check_e0fcf0415bfe_2 e
example : tests check_e0fcf0415bfe_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第二条（节选）　本条例适用于在本市行政区域内从事保护、开发、利用和管理神头泉域水资源的活动。
直接适用与事项核对
-/
def check_06ea2ab4fc2d_2 : Rule :=
  ⟨some "在本市行政区域内", "从事保护、开发、利用和管理神头泉域水资源的活动", .direct, "本条例", false⟩
theorem rule_06ea2ab4fc2d_2 (e : Evidence) :
    review check_06ea2ab4fc2d_2 e = expected check_06ea2ab4fc2d_2 ↔ applies check_06ea2ab4fc2d_2 e :=
  conclusion_iff check_06ea2ab4fc2d_2 e
example : tests check_06ea2ab4fc2d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第三条（节选）　省人民政府批复同意的集中式饮用水水源地范围内的水资源、水环境保护及相关活动均适用本条例。
直接适用与事项核对
-/
def check_98f323d8612d_3 : Rule :=
  ⟨none, "省人民政府批复同意的集中式饮用水水源地范围内的水资源、水环境保护及相关活动", .direct, "本条例", false⟩
theorem rule_98f323d8612d_3 (e : Evidence) :
    review check_98f323d8612d_3 e = expected check_98f323d8612d_3 ↔ applies check_98f323d8612d_3 e :=
  conclusion_iff check_98f323d8612d_3 e
example : tests check_98f323d8612d_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第三十六条（节选）　未经省人民政府批复同意的饮用水水源地、水厂的保护，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_98f323d8612d_36 : Rule :=
  ⟨none, "未经省人民政府批复同意的饮用水水源地、水厂的保护", .byReference, "本条例有关规定执行", true⟩
theorem rule_98f323d8612d_36 (e : Evidence) :
    review check_98f323d8612d_36 e = expected check_98f323d8612d_36 ↔ applies check_98f323d8612d_36 e :=
  conclusion_iff check_98f323d8612d_36 e
example : tests check_98f323d8612d_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

end LocalLaw.Supplement
