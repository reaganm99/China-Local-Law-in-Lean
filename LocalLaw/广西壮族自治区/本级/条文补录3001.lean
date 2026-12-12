import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第四十九条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_b0c84ee8f95e_49 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_b0c84ee8f95e_49 (e : Evidence) :
    review check_b0c84ee8f95e_49 e = .unmet ↔ deficient check_b0c84ee8f95e_49 e :=
  gap_iff check_b0c84ee8f95e_49 e
example : tests check_b0c84ee8f95e_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第五十三条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_b0c84ee8f95e_53 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_b0c84ee8f95e_53 (e : Evidence) :
    review check_b0c84ee8f95e_53 e = .unmet ↔ deficient check_b0c84ee8f95e_53 e :=
  gap_iff check_b0c84ee8f95e_53 e
example : tests check_b0c84ee8f95e_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第十条（节选）　生态文明建设规划和实施方案应当包括目标体系、重点任务、保障措施、责任考核等内容。
明确事项核对
-/
def check_d8d4949f1a9a_10 : Rule := ⟨"生态文明建设规划和实施方案", .specify, none, "包括", "目标体系、重点任务、保障措施、责任考核等内容", []⟩
theorem rule_d8d4949f1a9a_10 (e : Evidence) :
    review check_d8d4949f1a9a_10 e = .unmet ↔ deficient check_d8d4949f1a9a_10 e :=
  gap_iff check_d8d4949f1a9a_10 e
example : tests check_d8d4949f1a9a_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第五十二条（节选）　报请批准应当提出书面报告，
文书及材料核对
-/
def check_0c4bde179be1_52 : Rule := ⟨"报请批准", .submit, none, "提出", "书面报告", []⟩
theorem rule_0c4bde179be1_52 (e : Evidence) :
    review check_0c4bde179be1_52 e = .unmet ↔ deficient check_0c4bde179be1_52 e :=
  gap_iff check_0c4bde179be1_52 e
example : tests check_0c4bde179be1_52 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第五十四条（节选）　报请批准的地方性法规在列入会议议程后交付表决批准前，报请机关要求撤回的，应当说明理由，
说明与告知内容核对
-/
def check_0c4bde179be1_54 : Rule := ⟨"报请批准的地方性法规在列入会议议程后交付表决批准前，报请机关要求撤回的，", .explain, none, "说明", "理由", []⟩
theorem rule_0c4bde179be1_54 (e : Evidence) :
    review check_0c4bde179be1_54 e = .unmet ↔ deficient check_0c4bde179be1_54 e :=
  gap_iff check_0c4bde179be1_54 e
example : tests check_0c4bde179be1_54 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第六十二条（节选）　报请批准的自治条例、单行条例在列入会议议程后交付表决批准前，报请机关要求撤回的，应当说明理由，
说明与告知内容核对
-/
def check_0c4bde179be1_62 : Rule := ⟨"报请批准的自治条例、单行条例在列入会议议程后交付表决批准前，报请机关要求撤回的，", .explain, none, "说明", "理由", []⟩
theorem rule_0c4bde179be1_62 (e : Evidence) :
    review check_0c4bde179be1_62 e = .unmet ↔ deficient check_0c4bde179be1_62 e :=
  gap_iff check_0c4bde179be1_62 e
example : tests check_0c4bde179be1_62 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
