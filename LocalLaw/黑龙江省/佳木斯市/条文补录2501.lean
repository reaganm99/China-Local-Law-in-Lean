import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第二十九条（节选）　产生生活垃圾的单位和个人应当按规定缴纳生活垃圾处理费，
行动与明示依据核对
-/
def check_a084b2183d8e_29 : Rule := ⟨"产生生活垃圾的单位和个人", .reference, "按规定", "缴纳生活垃圾处理费"⟩
theorem rule_a084b2183d8e_29 (e : Evidence) :
    review check_a084b2183d8e_29 e = .met ↔ fulfilled check_a084b2183d8e_29 e :=
  met_iff check_a084b2183d8e_29 e
example : tests check_a084b2183d8e_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第二十三条（节选）　机动车停车服务收费应当按照路内高于路外、重点区域高于一般区域、交通拥堵时段高于空闲时段的原则确定收费标准。
行动与明示依据核对
-/
def check_8f469c6285a3_23 : Rule := ⟨"机动车停车服务收费", .reference, "按照路内高于路外、重点区域高于一般区域、交通拥堵时段高于空闲时段的原则", "确定收费标准"⟩
theorem rule_8f469c6285a3_23 (e : Evidence) :
    review check_8f469c6285a3_23 e = .met ↔ fulfilled check_8f469c6285a3_23 e :=
  met_iff check_8f469c6285a3_23 e
example : tests check_8f469c6285a3_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
