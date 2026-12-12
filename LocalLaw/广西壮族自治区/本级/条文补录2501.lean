import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第二十五条（节选）　自治区人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_b0c84ee8f95e_25 : Rule := ⟨"自治区人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_b0c84ee8f95e_25 (e : Evidence) :
    review check_b0c84ee8f95e_25 e = .met ↔ fulfilled check_b0c84ee8f95e_25 e :=
  met_iff check_b0c84ee8f95e_25 e
example : tests check_b0c84ee8f95e_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第四十五条（节选）　在有条件的城镇，应当逐步推进初期雨水收集与处理，
办理程度核对
-/
def check_3d2ad24e5d8b_45 : Rule := ⟨"在有条件的城镇，", .quality, "逐步", "推进初期雨水收集与处理"⟩
theorem rule_3d2ad24e5d8b_45 (e : Evidence) :
    review check_3d2ad24e5d8b_45 e = .met ↔ fulfilled check_3d2ad24e5d8b_45 e :=
  met_iff check_3d2ad24e5d8b_45 e
example : tests check_3d2ad24e5d8b_45 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第十七条（节选）　自治区、设区的市人民代表大会有关的专门委员会、常务委员会法制工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_0c4bde179be1_17 : Rule := ⟨"自治区、设区的市人民代表大会有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_0c4bde179be1_17 (e : Evidence) :
    review check_0c4bde179be1_17 e = .met ↔ fulfilled check_0c4bde179be1_17 e :=
  met_iff check_0c4bde179be1_17 e
example : tests check_0c4bde179be1_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
