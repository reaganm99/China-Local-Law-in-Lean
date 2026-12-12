import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第三条（节选）　文明行为促进工作应当遵循党委领导、政府推进、社会共建、全民参与、倡导为主、奖惩并举的原则。
原则适用核对
-/
def check_23b6aaa64ac6_3 : Rule := ⟨"文明行为促进工作", none, .principle, "党委领导、政府推进、社会共建、全民参与、倡导为主、奖惩并举的原则",
    "党委领导、政府推进、社会共建、全民参与、倡导为主、奖惩并举的原则", [], none⟩
theorem rule_23b6aaa64ac6_3 (e : Evidence) :
    review check_23b6aaa64ac6_3 e = .unmet ↔ gap check_23b6aaa64ac6_3 e :=
  gap_iff check_23b6aaa64ac6_3 e
example : tests check_23b6aaa64ac6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第三条（节选）　殡葬活动及其管理，应当坚持实行火化、文明节俭、保护环境、节约资源、便民惠民的原则。
原则适用核对
-/
def check_2973d5493536_3 : Rule := ⟨"殡葬活动及其管理，", none, .principle, "实行火化、文明节俭、保护环境、节约资源、便民惠民的原则",
    "实行火化", ["文明节俭", "保护环境", "节约资源", "便民惠民"], none⟩
theorem rule_2973d5493536_3 (e : Evidence) :
    review check_2973d5493536_3 e = .unmet ↔ gap check_2973d5493536_3 e :=
  gap_iff check_2973d5493536_3 e
example : tests check_2973d5493536_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
