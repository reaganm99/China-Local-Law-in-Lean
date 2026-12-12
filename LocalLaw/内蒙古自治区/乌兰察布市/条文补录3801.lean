import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第二条（节选）　在本市行政区域内制定、实施、修改城乡规划，在规划区内进行各项建设，应当遵守本条例。
遵守执行核对
-/
def check_4e29d5ce8ad7_2 : Rule := ⟨"在本市行政区域内制定、实施、修改城乡规划，在规划区内进行各项建设，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4e29d5ce8ad7_2 (e : Evidence) :
    review check_4e29d5ce8ad7_2 e = .unmet ↔ gap check_4e29d5ce8ad7_2 e :=
  gap_iff check_4e29d5ce8ad7_2 e
example : tests check_4e29d5ce8ad7_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第三十一条（节选）　业主应当根据物业服务合同的约定交纳物业服务费用；
办理依据核对
-/
def check_2220f4bfd8f0_31 : Rule := ⟨"业主", none, .basedOn, "物业服务合同的约定",
    "物业服务合同的约定", [], some "交纳物业服务费用"⟩
theorem rule_2220f4bfd8f0_31 (e : Evidence) :
    review check_2220f4bfd8f0_31 e = .unmet ↔ gap check_2220f4bfd8f0_31 e :=
  gap_iff check_2220f4bfd8f0_31 e
example : tests check_2220f4bfd8f0_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
