import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第四十四条（节选）　地方性法规应当适时进行清理。
行动时效性核对
-/
def check_212ad163d4c3_44 : Rule := ⟨"地方性法规", .timing, "适时", "进行清理"⟩
theorem rule_212ad163d4c3_44 (e : Evidence) :
    review check_212ad163d4c3_44 e = .met ↔ fulfilled check_212ad163d4c3_44 e :=
  met_iff check_212ad163d4c3_44 e
example : tests check_212ad163d4c3_44 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第三十一条（节选）　水务、绿化行政主管部门应当合理配置生态绿化用水，
办理程度核对
-/
def check_8abb29f24d27_31 : Rule := ⟨"水务、绿化行政主管部门", .quality, "合理", "配置生态绿化用水"⟩
theorem rule_8abb29f24d27_31 (e : Evidence) :
    review check_8abb29f24d27_31 e = .met ↔ fulfilled check_8abb29f24d27_31 e :=
  met_iff check_8abb29f24d27_31 e
example : tests check_8abb29f24d27_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
