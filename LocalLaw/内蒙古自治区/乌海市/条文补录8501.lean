import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第二条（节选）　在海勃湾生态涵养区内开展保护、建设和管理等活动，适用本条例。
直接适用与事项核对
-/
def check_c28a15f0abe8_2 : Rule :=
  ⟨none, "在海勃湾生态涵养区内开展保护、建设和管理等活动", .direct, "本条例", false⟩
theorem rule_c28a15f0abe8_2 (e : Evidence) :
    review check_c28a15f0abe8_2 e = expected check_c28a15f0abe8_2 ↔ applies check_c28a15f0abe8_2 e :=
  conclusion_iff check_c28a15f0abe8_2 e
example : tests check_c28a15f0abe8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第二条（节选）　本条例适用于乌海市行政区域范围内的矿山企业、矿区内的其他工业企业和矿区周边居民区。
直接适用与事项核对
-/
def check_57ba10c74ad3_2 : Rule :=
  ⟨none, "乌海市行政区域范围内的矿山企业、矿区内的其他工业企业和矿区周边居民区", .direct, "本条例", false⟩
theorem rule_57ba10c74ad3_2 (e : Evidence) :
    review check_57ba10c74ad3_2 e = expected check_57ba10c74ad3_2 ↔ applies check_57ba10c74ad3_2 e :=
  conclusion_iff check_57ba10c74ad3_2 e
example : tests check_57ba10c74ad3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第二条（节选）　乌海市行政区域内的黄河河道保护、管理及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_913cf19ad073_2 : Rule :=
  ⟨none, "乌海市行政区域内的黄河河道保护、管理及其相关活动", .direct, "本条例", false⟩
theorem rule_913cf19ad073_2 (e : Evidence) :
    review check_913cf19ad073_2 e = expected check_913cf19ad073_2 ↔ applies check_913cf19ad073_2 e :=
  conclusion_iff check_913cf19ad073_2 e
example : tests check_913cf19ad073_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
