import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第十九条（节选）　排岩应当优先采取外围排岩、及时绿化的作业方式，
行动优先性核对
-/
def check_0657ce3964f6_19 : Rule := ⟨"排岩", .priority, "优先", "采取外围排岩、及时绿化的作业方式"⟩
theorem rule_0657ce3964f6_19 (e : Evidence) :
    review check_0657ce3964f6_19 e = .met ↔ fulfilled check_0657ce3964f6_19 e :=
  met_iff check_0657ce3964f6_19 e
example : tests check_0657ce3964f6_19 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第九条（节选）　对在红色资源保护、传承、利用方面做出突出贡献的单位和个人，县级以上人民政府应当依法给予表彰、奖励。
行动合法性核对
-/
def check_07b05795941d_9 : Rule := ⟨"对在红色资源保护、传承、利用方面做出突出贡献的单位和个人，县级以上人民政府", .lawful, "依法", "给予表彰、奖励"⟩
theorem rule_07b05795941d_9 (e : Evidence) :
    review check_07b05795941d_9 e = .met ↔ fulfilled check_07b05795941d_9 e :=
  met_iff check_07b05795941d_9 e
example : tests check_07b05795941d_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第二十八条（节选）　重点流域内港口、码头、装卸站及船舶修造厂，应当按照规定配备船舶垃圾、残油、含油污水等船舶污染物和废弃物接收设施。
行动与明示依据核对
-/
def check_ff3fc6fe5f77_28 : Rule := ⟨"重点流域内港口、码头、装卸站及船舶修造厂，", .reference, "按照规定", "配备船舶垃圾、残油、含油污水等船舶污染物和废弃物接收设施"⟩
theorem rule_ff3fc6fe5f77_28 (e : Evidence) :
    review check_ff3fc6fe5f77_28 e = .met ↔ fulfilled check_ff3fc6fe5f77_28 e :=
  met_iff check_ff3fc6fe5f77_28 e
example : tests check_ff3fc6fe5f77_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
