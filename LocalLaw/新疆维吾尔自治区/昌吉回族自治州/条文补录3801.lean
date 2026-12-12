import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第二十八条（节选）　城乡规划编制单位和建筑设计单位，应当按照规划条件编制符合城乡规划标准和技术规范的修建性详细规划或者建设工程设计方案和施工图。
依规办理核对
-/
def check_da8b8b846083_28 : Rule := ⟨"城乡规划编制单位和建筑设计单位，", none, .applyRule, "规划条件",
    "规划条件", [], some "编制符合城乡规划标准和技术规范的修建性详细规划或者建设工程设计方案和施工图"⟩
theorem rule_da8b8b846083_28 (e : Evidence) :
    review check_da8b8b846083_28 e = .unmet ↔ gap check_da8b8b846083_28 e :=
  gap_iff check_da8b8b846083_28 e
example : tests check_da8b8b846083_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
