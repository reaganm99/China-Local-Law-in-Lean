import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第十八条（节选）　违反本条例第十六条第二款第一项规定，承包经营高标准农田的单位或者个人连续二年弃耕抛荒的，原发包单位应当终止承包合同，收回发包的高标准农田。
条件与规范方向核对
-/
def check_0245da39adc3_18 : Rule :=
  ⟨"违反本条例第十六条第二款第一项规定，承包经营高标准农田的单位或者个人连续二年弃耕抛荒", .condition, "原发包单位", .duty, "终止承包合同，收回发包的高标准农田"⟩
theorem rule_0245da39adc3_18 (e : Evidence) :
    (review check_0245da39adc3_18 e = .missing ∨ review check_0245da39adc3_18 e = .prohibited) ↔
    conflict check_0245da39adc3_18 e := conflict_iff check_0245da39adc3_18 e
example : tests check_0245da39adc3_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
