import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第十八条（节选）　确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_7677cf8e5ebb_18 : Rule := ⟨"确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_7677cf8e5ebb_18 (e : Evidence) :
    review check_7677cf8e5ebb_18 e = .satisfied ↔ completed check_7677cf8e5ebb_18 e :=
  completed_iff check_7677cf8e5ebb_18 e
example : tests check_7677cf8e5ebb_18 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第九条（节选）　村庄规划在报送审批前应当经村民会议或者村民代表会议讨论同意。
必经手续要求
-/
def check_50564963874a_9 : Rule := ⟨"村庄规划在报送审批前", .duty, "村民会议或者村民代表会议讨论同意", .consent, ""⟩
theorem rule_50564963874a_9 (e : Evidence) :
    review check_50564963874a_9 e = .satisfied ↔ completed check_50564963874a_9 e :=
  completed_iff check_50564963874a_9 e
example : tests check_50564963874a_9 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第二十二条（节选）　修改涉及总体规划强制性内容的，应当先向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_50564963874a_22 : Rule := ⟨"修改涉及总体规划强制性内容的，应当先向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_50564963874a_22 (e : Evidence) :
    review check_50564963874a_22 e = .satisfied ↔ completed check_50564963874a_22 e :=
  completed_iff check_50564963874a_22 e
example : tests check_50564963874a_22 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
