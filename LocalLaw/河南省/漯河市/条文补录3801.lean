import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第二十六条（节选）　城市新区开发、旧城区改造以及其他住宅项目建设，开发建设单位应当按照规划要求配套建设幼儿园。
依规办理核对
-/
def check_582952536ed1_26 : Rule := ⟨"城市新区开发、旧城区改造以及其他住宅项目建设，开发建设单位", none, .applyRule, "规划要求",
    "规划要求", [], some "配套建设幼儿园"⟩
theorem rule_582952536ed1_26 (e : Evidence) :
    review check_582952536ed1_26 e = .unmet ↔ gap check_582952536ed1_26 e :=
  gap_iff check_582952536ed1_26 e
example : tests check_582952536ed1_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
