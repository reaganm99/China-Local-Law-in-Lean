import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第二条（节选）　在本市行政区域内城镇开发边界范围以外的宅基地上，农村村民新建、改建、扩建、翻建房屋和利用自建房开展营利性经营以及管理服务等活动，适用本条例。
直接适用与事项核对
-/
def check_f22978287496_2 : Rule :=
  ⟨some "在本市行政区域内", "城镇开发边界范围以外的宅基地上，农村村民新建、改建、扩建、翻建房屋和利用自建房开展营利性经营以及管理服务等活动", .direct, "本条例", false⟩
theorem rule_f22978287496_2 (e : Evidence) :
    review check_f22978287496_2 e = expected check_f22978287496_2 ↔ applies check_f22978287496_2 e :=
  conclusion_iff check_f22978287496_2 e
example : tests check_f22978287496_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第五十三条（节选）　自建设施对外供水和非居民二次供水，参照本条例执行。
参照执行与事项核对
-/
def check_5800c291cb21_53 : Rule :=
  ⟨none, "自建设施对外供水和非居民二次供水", .byReference, "本条例执行", false⟩
theorem rule_5800c291cb21_53 (e : Evidence) :
    review check_5800c291cb21_53 e = expected check_5800c291cb21_53 ↔ applies check_5800c291cb21_53 e :=
  conclusion_iff check_5800c291cb21_53 e
example : tests check_5800c291cb21_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第二条（节选）　本条例适用于本市、县（市、区）城市规划区内绿化的规划、建设、保护和管理等活动。
直接适用与事项核对
-/
def check_2d6f0502d85c_2 : Rule :=
  ⟨none, "本市、县（市、区）城市规划区内绿化的规划、建设、保护和管理等活动", .direct, "本条例", false⟩
theorem rule_2d6f0502d85c_2 (e : Evidence) :
    review check_2d6f0502d85c_2 e = expected check_2d6f0502d85c_2 ↔ applies check_2d6f0502d85c_2 e :=
  conclusion_iff check_2d6f0502d85c_2 e
example : tests check_2d6f0502d85c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第四十二条（节选）　乡（镇、街道、矿区）规划区的绿化工作参照本条例执行。
参照执行与事项核对
-/
def check_2d6f0502d85c_42 : Rule :=
  ⟨none, "乡（镇、街道、矿区）规划区的绿化工作", .byReference, "本条例执行", false⟩
theorem rule_2d6f0502d85c_42 (e : Evidence) :
    review check_2d6f0502d85c_42 e = expected check_2d6f0502d85c_42 ↔ applies check_2d6f0502d85c_42 e :=
  conclusion_iff check_2d6f0502d85c_42 e
example : tests check_2d6f0502d85c_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第二条（节选）　在本市延河泉域和三姑泉域保护范围内从事保护、管理、利用泉域水资源的活动，适用本条例。
直接适用与事项核对
-/
def check_9391715c42a3_2 : Rule :=
  ⟨none, "在本市延河泉域和三姑泉域保护范围内从事保护、管理、利用泉域水资源的活动", .direct, "本条例", false⟩
theorem rule_9391715c42a3_2 (e : Evidence) :
    review check_9391715c42a3_2 e = expected check_9391715c42a3_2 ↔ applies check_9391715c42a3_2 e :=
  conclusion_iff check_9391715c42a3_2 e
example : tests check_9391715c42a3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第二条（节选）　本条例适用于本市行政区域内生活垃圾的源头减量，分类投放、收集、运输、处理，资源化利用以及监督管理等活动。
直接适用与事项核对
-/
def check_f9da8cd4ec11_2 : Rule :=
  ⟨some "本市行政区域内", "生活垃圾的源头减量，分类投放、收集、运输、处理，资源化利用以及监督管理等活动", .direct, "本条例", false⟩
theorem rule_f9da8cd4ec11_2 (e : Evidence) :
    review check_f9da8cd4ec11_2 e = expected check_f9da8cd4ec11_2 ↔ applies check_f9da8cd4ec11_2 e :=
  conclusion_iff check_f9da8cd4ec11_2 e
example : tests check_f9da8cd4ec11_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
