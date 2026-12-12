import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第十九条（节选）　在天山天池风景名胜区内从事经营活动的经营者，应当依法缴纳风景名胜资源有偿使用费，
行动合法性核对
-/
def check_0ca042374963_19 : Rule := ⟨"在天山天池风景名胜区内从事经营活动的经营者，", .lawful, "依法", "缴纳风景名胜资源有偿使用费"⟩
theorem rule_0ca042374963_19 (e : Evidence) :
    review check_0ca042374963_19 e = .met ↔ fulfilled check_0ca042374963_19 e :=
  met_iff check_0ca042374963_19 e
example : tests check_0ca042374963_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
