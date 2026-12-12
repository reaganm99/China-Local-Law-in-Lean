import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第三条（节选）　学校安全工作应当遵循预防为主、属地管理、各负其责、社会协同、综合治理的原则。
原则适用核对
-/
def check_f3cca04da104_3 : Rule := ⟨"学校安全工作", none, .principle, "预防为主、属地管理、各负其责、社会协同、综合治理的原则",
    "预防为主、属地管理、各负其责、社会协同、综合治理的原则", [], none⟩
theorem rule_f3cca04da104_3 (e : Evidence) :
    review check_f3cca04da104_3 e = .unmet ↔ gap check_f3cca04da104_3 e :=
  gap_iff check_f3cca04da104_3 e
example : tests check_f3cca04da104_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第三条（节选）　怀药保护和发展应当遵循政府引导、市场运作、品牌保护、绿色发展、行业自律、公众参与的原则。
原则适用核对
-/
def check_5e700f32e097_3 : Rule := ⟨"怀药保护和发展", none, .principle, "政府引导、市场运作、品牌保护、绿色发展、行业自律、公众参与的原则",
    "政府引导、市场运作、品牌保护、绿色发展、行业自律、公众参与的原则", [], none⟩
theorem rule_5e700f32e097_3 (e : Evidence) :
    review check_5e700f32e097_3 e = .unmet ↔ gap check_5e700f32e097_3 e :=
  gap_iff check_5e700f32e097_3 e
example : tests check_5e700f32e097_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
