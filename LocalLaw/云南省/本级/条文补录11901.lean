import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第十二条（节选）　省人民代表大会常务委员会应当在省人民代表大会会议举行的一个月前，将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的法规草案发给代表。
义务中的两项关联记录
-/
def check_b8a7c30951b7_12 : Rule :=
  ⟨"省人民代表大会常务委员会应当在省人民代表大会会议举行的一个月前，将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的法规草案发给代表。", .duty, "在省人民代表大会会议举行的一个月前，将开会日期和建议会议讨论的主要事项通知代表", "将准备提请会议审议的法规草案发给代表"⟩
theorem rule_b8a7c30951b7_12 (e : Evidence)
    (hs : e.scope check_b8a7c30951b7_12.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_b8a7c30951b7_12 e = .both ↔
      e.recorded check_b8a7c30951b7_12.first = .yes ∧ e.recorded check_b8a7c30951b7_12.second = .yes :=
  complete_iff check_b8a7c30951b7_12 e hs hm
example : tests check_b8a7c30951b7_12 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第七条（节选）　代表提出建议、批评和意见应当一事一议，使用统一印制的专用纸，并亲笔签名。
义务中的两项关联记录
-/
def check_e934690c6559_7 : Rule :=
  ⟨"代表提出建议、批评和意见应当一事一议，使用统一印制的专用纸，并亲笔签名。", .duty, "一事一议，使用统一印制的专用纸", "亲笔签名"⟩
theorem rule_e934690c6559_7 (e : Evidence)
    (hs : e.scope check_e934690c6559_7.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_e934690c6559_7 e = .both ↔
      e.recorded check_e934690c6559_7.first = .yes ∧ e.recorded check_e934690c6559_7.second = .yes :=
  complete_iff check_e934690c6559_7 e hs hm
example : tests check_e934690c6559_7 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
