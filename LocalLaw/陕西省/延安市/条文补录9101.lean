import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第七十七条（节选）　市人民代表大会常务委员会应当在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构以及省人民代表大会常务委员会。
义务履行逐份记录核对
-/
def check_eda75d09a9c1_77 : Rule :=
  ⟨"市人民代表大会常务委员会", .duty, "在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构以及省人民代表大会常务委员会"⟩
theorem rule_eda75d09a9c1_77 (s allSeen : Fact) (xs : List Entry) :
    (review check_eda75d09a9c1_77 s allSeen xs = positive check_eda75d09a9c1_77.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eda75d09a9c1_77 x) ∧
    (review check_eda75d09a9c1_77 s allSeen xs = negative check_eda75d09a9c1_77.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eda75d09a9c1_77 xs = .no) :=
  ⟨positive_iff check_eda75d09a9c1_77 s allSeen xs, negative_iff check_eda75d09a9c1_77 s allSeen xs⟩
example : tests check_eda75d09a9c1_77 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第十七条（节选）　延安市、安塞区人民政府应当将安塞腰鼓保护传承发展融入乡村振兴、文化旅游、新型城镇化和社区建设中，建立健全符合发展实际的产业化、市场化运行机制，推动安塞腰鼓与文旅产业融合发展。
义务履行逐份记录核对
-/
def check_dc808ef86621_17 : Rule :=
  ⟨"延安市、安塞区人民政府", .duty, "将安塞腰鼓保护传承发展融入乡村振兴、文化旅游、新型城镇化和社区建设中，建立健全符合发展实际的产业化、市场化运行机制，推动安塞腰鼓与文旅产业融合发展"⟩
theorem rule_dc808ef86621_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_dc808ef86621_17 s allSeen xs = positive check_dc808ef86621_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dc808ef86621_17 x) ∧
    (review check_dc808ef86621_17 s allSeen xs = negative check_dc808ef86621_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dc808ef86621_17 xs = .no) :=
  ⟨positive_iff check_dc808ef86621_17 s allSeen xs, negative_iff check_dc808ef86621_17 s allSeen xs⟩
example : tests check_dc808ef86621_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第八条（节选）　受理机关和部门应当按照有关规定及时予以处理。
义务履行逐份记录核对
-/
def check_58458c5574c3_8 : Rule :=
  ⟨"受理机关和部门", .duty, "按照有关规定及时予以处理"⟩
theorem rule_58458c5574c3_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_58458c5574c3_8 s allSeen xs = positive check_58458c5574c3_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_58458c5574c3_8 x) ∧
    (review check_58458c5574c3_8 s allSeen xs = negative check_58458c5574c3_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_58458c5574c3_8 xs = .no) :=
  ⟨positive_iff check_58458c5574c3_8 s allSeen xs, negative_iff check_58458c5574c3_8 s allSeen xs⟩
example : tests check_58458c5574c3_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第十四条（节选）　受理部门应当依法调查处理，将处理情况回复投诉人、举报人。
义务履行逐份记录核对
-/
def check_46148f3ee559_14 : Rule :=
  ⟨"受理部门", .duty, "依法调查处理，将处理情况回复投诉人、举报人"⟩
theorem rule_46148f3ee559_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_46148f3ee559_14 s allSeen xs = positive check_46148f3ee559_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_46148f3ee559_14 x) ∧
    (review check_46148f3ee559_14 s allSeen xs = negative check_46148f3ee559_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_46148f3ee559_14 xs = .no) :=
  ⟨positive_iff check_46148f3ee559_14 s allSeen xs, negative_iff check_46148f3ee559_14 s allSeen xs⟩
example : tests check_46148f3ee559_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第八条（节选）　市、魏长城所在地的县人民政府及其文物主管部门，应当加强与毗邻的市、县在魏长城保护、利用等事项的协作、协商和交流，促进魏长城整体性、系统性保护。
义务履行逐份记录核对
-/
def check_e7cd2e14b1ae_8 : Rule :=
  ⟨"市、魏长城所在地的县人民政府及其文物主管部门", .duty, "加强与毗邻的市、县在魏长城保护、利用等事项的协作、协商和交流，促进魏长城整体性、系统性保护"⟩
theorem rule_e7cd2e14b1ae_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_e7cd2e14b1ae_8 s allSeen xs = positive check_e7cd2e14b1ae_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e7cd2e14b1ae_8 x) ∧
    (review check_e7cd2e14b1ae_8 s allSeen xs = negative check_e7cd2e14b1ae_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e7cd2e14b1ae_8 xs = .no) :=
  ⟨positive_iff check_e7cd2e14b1ae_8 s allSeen xs, negative_iff check_e7cd2e14b1ae_8 s allSeen xs⟩
example : tests check_e7cd2e14b1ae_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
