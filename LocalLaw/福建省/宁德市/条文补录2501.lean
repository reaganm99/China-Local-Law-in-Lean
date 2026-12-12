import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第二十条（节选）　确需在海上采挖海砂的，应当依法办理相关手续，
行动合法性核对
-/
def check_a22f20a4fa58_20 : Rule := ⟨"确需在海上采挖海砂的，", .lawful, "依法", "办理相关手续"⟩
theorem rule_a22f20a4fa58_20 (e : Evidence) :
    review check_a22f20a4fa58_20 e = .met ↔ fulfilled check_a22f20a4fa58_20 e :=
  met_iff check_a22f20a4fa58_20 e
example : tests check_a22f20a4fa58_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第八条（节选）　编制立法规划、年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_be098a8d2e5b_8 : Rule := ⟨"编制立法规划、年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_be098a8d2e5b_8 (e : Evidence) :
    review check_be098a8d2e5b_8 e = .met ↔ fulfilled check_be098a8d2e5b_8 e :=
  met_iff check_be098a8d2e5b_8 e
example : tests check_be098a8d2e5b_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第十二条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_be098a8d2e5b_12 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_be098a8d2e5b_12 (e : Evidence) :
    review check_be098a8d2e5b_12 e = .met ↔ fulfilled check_be098a8d2e5b_12 e :=
  met_iff check_be098a8d2e5b_12 e
example : tests check_be098a8d2e5b_12 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第十五条（节选）　大型户外广告应当按照许可的位置、形式、规格等要求进行设置，
行动与明示依据核对
-/
def check_8469af3207e6_15 : Rule := ⟨"大型户外广告", .reference, "按照许可的位置、形式、规格等要求", "进行设置"⟩
theorem rule_8469af3207e6_15 (e : Evidence) :
    review check_8469af3207e6_15 e = .met ↔ fulfilled check_8469af3207e6_15 e :=
  met_iff check_8469af3207e6_15 e
example : tests check_8469af3207e6_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
