import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第十六条（节选）　常务委员会法制工作机构应当向市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构和市人民政府法制工作机构等单位征集立法项目建议；
义务履行逐份记录核对
-/
def check_d1e809aaf680_16 : Rule :=
  ⟨"常务委员会法制工作机构", .duty, "向市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构和市人民政府法制工作机构等单位征集立法项目建议"⟩
theorem rule_d1e809aaf680_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_d1e809aaf680_16 s allSeen xs = positive check_d1e809aaf680_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d1e809aaf680_16 x) ∧
    (review check_d1e809aaf680_16 s allSeen xs = negative check_d1e809aaf680_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d1e809aaf680_16 xs = .no) :=
  ⟨positive_iff check_d1e809aaf680_16 s allSeen xs, negative_iff check_d1e809aaf680_16 s allSeen xs⟩
example : tests check_d1e809aaf680_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第四十八条（节选）　常务委员会组成人员应当在会前深入了解议题相关情况，听取有关方面意见，做好发言准备。
义务履行逐份记录核对
-/
def check_b1cd00625b3f_48 : Rule :=
  ⟨"常务委员会组成人员", .duty, "在会前深入了解议题相关情况，听取有关方面意见，做好发言准备"⟩
theorem rule_b1cd00625b3f_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_b1cd00625b3f_48 s allSeen xs = positive check_b1cd00625b3f_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b1cd00625b3f_48 x) ∧
    (review check_b1cd00625b3f_48 s allSeen xs = negative check_b1cd00625b3f_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b1cd00625b3f_48 xs = .no) :=
  ⟨positive_iff check_b1cd00625b3f_48 s allSeen xs, negative_iff check_b1cd00625b3f_48 s allSeen xs⟩
example : tests check_b1cd00625b3f_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第七条（节选）　国家机关、企事业单位、社会团体、其他组织和个人应当支持和积极参与文明行为促进工作。
义务履行逐份记录核对
-/
def check_b6d9d8eb846f_7 : Rule :=
  ⟨"国家机关、企事业单位、社会团体、其他组织和个人", .duty, "支持和积极参与文明行为促进工作"⟩
theorem rule_b6d9d8eb846f_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_b6d9d8eb846f_7 s allSeen xs = positive check_b6d9d8eb846f_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b6d9d8eb846f_7 x) ∧
    (review check_b6d9d8eb846f_7 s allSeen xs = negative check_b6d9d8eb846f_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b6d9d8eb846f_7 xs = .no) :=
  ⟨positive_iff check_b6d9d8eb846f_7 s allSeen xs, negative_iff check_b6d9d8eb846f_7 s allSeen xs⟩
example : tests check_b6d9d8eb846f_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第二十五条（节选）　公民应当控制吸烟行为，不在室内公共场所、公共交通工具内和其他设有禁烟标识的场所（区域）吸烟；
义务履行逐份记录核对
-/
def check_b6d9d8eb846f_25 : Rule :=
  ⟨"公民", .duty, "控制吸烟行为，不在室内公共场所、公共交通工具内和其他设有禁烟标识的场所（区域）吸烟"⟩
theorem rule_b6d9d8eb846f_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_b6d9d8eb846f_25 s allSeen xs = positive check_b6d9d8eb846f_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b6d9d8eb846f_25 x) ∧
    (review check_b6d9d8eb846f_25 s allSeen xs = negative check_b6d9d8eb846f_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b6d9d8eb846f_25 xs = .no) :=
  ⟨positive_iff check_b6d9d8eb846f_25 s allSeen xs, negative_iff check_b6d9d8eb846f_25 s allSeen xs⟩
example : tests check_b6d9d8eb846f_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
