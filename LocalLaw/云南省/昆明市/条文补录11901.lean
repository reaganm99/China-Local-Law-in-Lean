import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第十一条（节选）　市人民代表大会常务委员会应当在市人民代表大会会议举行的一个月前，将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的地方性法规草案发给代表。
义务中的两项关联记录
-/
def check_2a43a59234a9_11 : Rule :=
  ⟨"市人民代表大会常务委员会应当在市人民代表大会会议举行的一个月前，将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的地方性法规草案发给代表。", .duty, "在市人民代表大会会议举行的一个月前，将开会日期和建议会议讨论的主要事项通知代表", "将准备提请会议审议的地方性法规草案发给代表"⟩
theorem rule_2a43a59234a9_11 (e : Evidence)
    (hs : e.scope check_2a43a59234a9_11.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_2a43a59234a9_11 e = .both ↔
      e.recorded check_2a43a59234a9_11.first = .yes ∧ e.recorded check_2a43a59234a9_11.second = .yes :=
  complete_iff check_2a43a59234a9_11 e hs hm
example : tests check_2a43a59234a9_11 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
