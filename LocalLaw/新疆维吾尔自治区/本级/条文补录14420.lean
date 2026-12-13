import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第九条（节选）　基层人民调解组织应当充分发挥职能优势，
办理程度核对
-/
def check_52977c5b15ff_9 : Rule := ⟨"基层人民调解组织", .quality, "充分", "发挥职能优势"⟩
theorem rule_52977c5b15ff_9 (e : Evidence) :
    review check_52977c5b15ff_9 e = .met ↔ fulfilled check_52977c5b15ff_9 e :=
  met_iff check_52977c5b15ff_9 e
example : tests check_52977c5b15ff_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第十三条（节选）　报刊、广播电视、网络通信、政务新媒体、公共广告宣传媒体等文化服务单位应当适时安排宣传版面和时段，
行动时效性核对
-/
def check_2931ddd6b3a4_13 : Rule := ⟨"报刊、广播电视、网络通信、政务新媒体、公共广告宣传媒体等文化服务单位", .timing, "适时", "安排宣传版面和时段"⟩
theorem rule_2931ddd6b3a4_13 (e : Evidence) :
    review check_2931ddd6b3a4_13 e = .met ↔ fulfilled check_2931ddd6b3a4_13 e :=
  met_iff check_2931ddd6b3a4_13 e
example : tests check_2931ddd6b3a4_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
