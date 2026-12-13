import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第三十六条（节选）　市、县（市）区环境卫生主管部门或者有关部门应当畅通生活垃圾分类投诉举报渠道，向社会公布投诉举报的方式、处理流程和时限及反馈机制。
义务履行逐份记录核对
-/
def check_6b4fdfd03549_36 : Rule :=
  ⟨"市、县（市）区环境卫生主管部门或者有关部门", .duty, "畅通生活垃圾分类投诉举报渠道，向社会公布投诉举报的方式、处理流程和时限及反馈机制"⟩
theorem rule_6b4fdfd03549_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_6b4fdfd03549_36 s allSeen xs = positive check_6b4fdfd03549_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6b4fdfd03549_36 x) ∧
    (review check_6b4fdfd03549_36 s allSeen xs = negative check_6b4fdfd03549_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6b4fdfd03549_36 xs = .no) :=
  ⟨positive_iff check_6b4fdfd03549_36 s allSeen xs, negative_iff check_6b4fdfd03549_36 s allSeen xs⟩
example : tests check_6b4fdfd03549_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第四十一条（节选）　科学技术研究开发机构、高等学校、企业事业组织应当重视科学技术人员的继续教育，支持科学技术人员接受在职教育。
义务履行逐份记录核对
-/
def check_fa3276c16b72_41 : Rule :=
  ⟨"科学技术研究开发机构、高等学校、企业事业组织", .duty, "重视科学技术人员的继续教育，支持科学技术人员接受在职教育"⟩
theorem rule_fa3276c16b72_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_fa3276c16b72_41 s allSeen xs = positive check_fa3276c16b72_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fa3276c16b72_41 x) ∧
    (review check_fa3276c16b72_41 s allSeen xs = negative check_fa3276c16b72_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fa3276c16b72_41 xs = .no) :=
  ⟨positive_iff check_fa3276c16b72_41 s allSeen xs, negative_iff check_fa3276c16b72_41 s allSeen xs⟩
example : tests check_fa3276c16b72_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第九条（节选）　用能单位能源管理人员和用能设备操作人员，必须经培训合格后上岗。
义务履行逐份记录核对
-/
def check_8849bf7d82dd_9 : Rule :=
  ⟨"用能单位能源管理人员和用能设备操作人员", .duty, "经培训合格后上岗"⟩
theorem rule_8849bf7d82dd_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_8849bf7d82dd_9 s allSeen xs = positive check_8849bf7d82dd_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8849bf7d82dd_9 x) ∧
    (review check_8849bf7d82dd_9 s allSeen xs = negative check_8849bf7d82dd_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8849bf7d82dd_9 xs = .no) :=
  ⟨positive_iff check_8849bf7d82dd_9 s allSeen xs, negative_iff check_8849bf7d82dd_9 s allSeen xs⟩
example : tests check_8849bf7d82dd_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第十四条（节选）　生产、销售用能产品和使用用能设备的单位和个人，必须在国家规定的期限内，停止生产、销售国家明令淘汰的用能产品，停止使用国家明令淘汰的用能设备。
义务履行逐份记录核对
-/
def check_8849bf7d82dd_14 : Rule :=
  ⟨"生产、销售用能产品和使用用能设备的单位和个人", .duty, "在国家规定的期限内，停止生产、销售国家明令淘汰的用能产品，停止使用国家明令淘汰的用能设备"⟩
theorem rule_8849bf7d82dd_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_8849bf7d82dd_14 s allSeen xs = positive check_8849bf7d82dd_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8849bf7d82dd_14 x) ∧
    (review check_8849bf7d82dd_14 s allSeen xs = negative check_8849bf7d82dd_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8849bf7d82dd_14 xs = .no) :=
  ⟨positive_iff check_8849bf7d82dd_14 s allSeen xs, negative_iff check_8849bf7d82dd_14 s allSeen xs⟩
example : tests check_8849bf7d82dd_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
