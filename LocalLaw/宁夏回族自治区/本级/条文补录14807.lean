import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第二条（节选）　自治区按行政建制设立的市和镇的城市规划区范围内的市容环境卫生监督管理工作，适用本条例。
直接适用与事项核对
-/
def check_788d88d6087e_2 : Rule :=
  ⟨none, "自治区按行政建制设立的市和镇的城市规划区范围内的市容环境卫生监督管理工作", .direct, "本条例", false⟩
theorem rule_788d88d6087e_2 (e : Evidence) :
    review check_788d88d6087e_2 e = expected check_788d88d6087e_2 ↔ applies check_788d88d6087e_2 e :=
  conclusion_iff check_788d88d6087e_2 e
example : tests check_788d88d6087e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第二条（节选）　本自治区境内的技术开发、技术转让、技术咨询、技术服务和与之相关的其他技术交易活动，均适用本条例。
直接适用与事项核对
-/
def check_3a00ab540ea8_2 : Rule :=
  ⟨none, "本自治区境内的技术开发、技术转让、技术咨询、技术服务和与之相关的其他技术交易活动", .direct, "本条例", false⟩
theorem rule_3a00ab540ea8_2 (e : Evidence) :
    review check_3a00ab540ea8_2 e = expected check_3a00ab540ea8_2 ↔ applies check_3a00ab540ea8_2 e :=
  conclusion_iff check_3a00ab540ea8_2 e
example : tests check_3a00ab540ea8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
