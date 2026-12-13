import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第十八条（节选）　学校组织学生参加集会、公益劳动、文化娱乐、社会实践、参观游览以及其他集体活动，应当指定专人带队，并采取必要的安全措施。
义务中的两项关联记录
-/
def check_4ad3348aae31_18 : Rule :=
  ⟨"学校组织学生参加集会、公益劳动、文化娱乐、社会实践、参观游览以及其他集体活动，应当指定专人带队，并采取必要的安全措施。", .duty, "指定专人带队", "采取必要的安全措施"⟩
theorem rule_4ad3348aae31_18 (e : Evidence)
    (hs : e.scope check_4ad3348aae31_18.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_4ad3348aae31_18 e = .both ↔
      e.recorded check_4ad3348aae31_18.first = .yes ∧ e.recorded check_4ad3348aae31_18.second = .yes :=
  complete_iff check_4ad3348aae31_18 e hs hm
example : tests check_4ad3348aae31_18 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第三十七条（节选）　有关机关、组织在研究办理代表建议、批评和意见时，应当与代表联系沟通，充分听取意见，并自交办之日起三个月内书面答复。
义务中的两项关联记录
-/
def check_b2b4f1052571_37 : Rule :=
  ⟨"有关机关、组织在研究办理代表建议、批评和意见时，应当与代表联系沟通，充分听取意见，并自交办之日起三个月内书面答复。", .duty, "与代表联系沟通，充分听取意见", "自交办之日起三个月内书面答复"⟩
theorem rule_b2b4f1052571_37 (e : Evidence)
    (hs : e.scope check_b2b4f1052571_37.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_b2b4f1052571_37 e = .both ↔
      e.recorded check_b2b4f1052571_37.first = .yes ∧ e.recorded check_b2b4f1052571_37.second = .yes :=
  complete_iff check_b2b4f1052571_37 e hs hm
example : tests check_b2b4f1052571_37 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
