import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第八条（节选）　制定立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_a006f5967c82_8 : Rule := ⟨"制定立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_a006f5967c82_8 (e : Evidence) :
    review check_a006f5967c82_8 e = .met ↔ fulfilled check_a006f5967c82_8 e :=
  met_iff check_a006f5967c82_8 e
example : tests check_a006f5967c82_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第七条（节选）　新闻出版、广播电视以及互联网信息服务提供者等应当积极宣传文明行为规范、文明礼仪，
办理程度核对
-/
def check_a13ccf2e9f5c_7 : Rule := ⟨"新闻出版、广播电视以及互联网信息服务提供者等", .quality, "积极", "宣传文明行为规范、文明礼仪"⟩
theorem rule_a13ccf2e9f5c_7 (e : Evidence) :
    review check_a13ccf2e9f5c_7 e = .met ↔ fulfilled check_a13ccf2e9f5c_7 e :=
  met_iff check_a13ccf2e9f5c_7 e
example : tests check_a13ccf2e9f5c_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第二十一条（节选）　受委托的电梯安全评估单位应当按照规定开展安全评估活动，
行动与明示依据核对
-/
def check_e68a25aa4d11_21 : Rule := ⟨"受委托的电梯安全评估单位", .reference, "按照规定", "开展安全评估活动"⟩
theorem rule_e68a25aa4d11_21 (e : Evidence) :
    review check_e68a25aa4d11_21 e = .met ↔ fulfilled check_e68a25aa4d11_21 e :=
  met_iff check_e68a25aa4d11_21 e
example : tests check_e68a25aa4d11_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
