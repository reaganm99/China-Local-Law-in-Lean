import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第四条（节选）　文明行为促进活动应当坚持党委领导、政府主导、社会协同、公众参与的原则。
原则适用核对
-/
def check_2555d66fe92e_4 : Rule := ⟨"文明行为促进活动", none, .principle, "党委领导、政府主导、社会协同、公众参与的原则",
    "党委领导、政府主导、社会协同、公众参与的原则", [], none⟩
theorem rule_2555d66fe92e_4 (e : Evidence) :
    review check_2555d66fe92e_4 e = .unmet ↔ gap check_2555d66fe92e_4 e :=
  gap_iff check_2555d66fe92e_4 e
example : tests check_2555d66fe92e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第十七条（节选）　市、县（区）人民政府应当根据本条例和相关法律、法规，完善检查监督、投诉举报、教育指导、诚信激励、联合执法等文明行为促进工作机制。
办理依据核对
-/
def check_2555d66fe92e_17 : Rule := ⟨"市、县（区）人民政府", none, .basedOn, "本条例和相关法律、法规",
    "本条例和相关法律、法规", [], some "完善检查监督、投诉举报、教育指导、诚信激励、联合执法等文明行为促进工作机制"⟩
theorem rule_2555d66fe92e_17 (e : Evidence) :
    review check_2555d66fe92e_17 e = .unmet ↔ gap check_2555d66fe92e_17 e :=
  gap_iff check_2555d66fe92e_17 e
example : tests check_2555d66fe92e_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
