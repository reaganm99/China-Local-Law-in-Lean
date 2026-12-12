import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第二十二条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_90a8829823c6_22 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_90a8829823c6_22 (e : Evidence) :
    review check_90a8829823c6_22 e = .met ↔ fulfilled check_90a8829823c6_22 e :=
  met_iff check_90a8829823c6_22 e
example : tests check_90a8829823c6_22 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第二十六条（节选）　暴雨灾害发生地的公众，应当主动开展防灾避险和自救互救，
办理程度核对
-/
def check_c983fd148268_26 : Rule := ⟨"暴雨灾害发生地的公众，", .quality, "主动", "开展防灾避险和自救互救"⟩
theorem rule_c983fd148268_26 (e : Evidence) :
    review check_c983fd148268_26 e = .met ↔ fulfilled check_c983fd148268_26 e :=
  met_iff check_c983fd148268_26 e
example : tests check_c983fd148268_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
