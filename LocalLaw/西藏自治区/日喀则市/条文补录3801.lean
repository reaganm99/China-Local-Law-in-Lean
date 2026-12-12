import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第二条（节选）　在本市行政区域内制定、实施和修改城乡规划，在规划区内进行城乡建设活动，应当遵守本条例。
遵守执行核对
-/
def check_0ad143170747_2 : Rule := ⟨"在本市行政区域内制定、实施和修改城乡规划，在规划区内进行城乡建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0ad143170747_2 (e : Evidence) :
    review check_0ad143170747_2 e = .unmet ↔ gap check_0ad143170747_2 e :=
  gap_iff check_0ad143170747_2 e
example : tests check_0ad143170747_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第二条（节选）　在本市行政区域内从事河道采砂及其管理活动，应当遵守本条例。
遵守执行核对
-/
def check_014df20eb905_2 : Rule := ⟨"在本市行政区域内从事河道采砂及其管理活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_014df20eb905_2 (e : Evidence) :
    review check_014df20eb905_2 e = .unmet ↔ gap check_014df20eb905_2 e :=
  gap_iff check_014df20eb905_2 e
example : tests check_014df20eb905_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
