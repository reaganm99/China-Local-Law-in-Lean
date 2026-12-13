import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第十七条（节选）　市、县（区）教育主管部门应当会同发改、财政等部门，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入当年政府投资建设计划。
义务履行逐份记录核对
-/
def check_cd641ea89486_17 : Rule :=
  ⟨"市、县（区）教育主管部门", .duty, "会同发改、财政等部门，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入当年政府投资建设计划"⟩
theorem rule_cd641ea89486_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_cd641ea89486_17 s allSeen xs = positive check_cd641ea89486_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cd641ea89486_17 x) ∧
    (review check_cd641ea89486_17 s allSeen xs = negative check_cd641ea89486_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cd641ea89486_17 xs = .no) :=
  ⟨positive_iff check_cd641ea89486_17 s allSeen xs, negative_iff check_cd641ea89486_17 s allSeen xs⟩
example : tests check_cd641ea89486_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第五条（节选）　国家机关、企业事业单位、社会团体、村（居）民委员会应当利用各种媒体加强城乡环境卫生的宣传教育和舆论引导，增强公民自觉维护城乡环境卫生的意识，树立良好的社会道德风尚。
义务履行逐份记录核对
-/
def check_eed03bb2e2ef_5 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、村（居）民委员会", .duty, "利用各种媒体加强城乡环境卫生的宣传教育和舆论引导，增强公民自觉维护城乡环境卫生的意识，树立良好的社会道德风尚"⟩
theorem rule_eed03bb2e2ef_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_eed03bb2e2ef_5 s allSeen xs = positive check_eed03bb2e2ef_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eed03bb2e2ef_5 x) ∧
    (review check_eed03bb2e2ef_5 s allSeen xs = negative check_eed03bb2e2ef_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eed03bb2e2ef_5 xs = .no) :=
  ⟨positive_iff check_eed03bb2e2ef_5 s allSeen xs, negative_iff check_eed03bb2e2ef_5 s allSeen xs⟩
example : tests check_eed03bb2e2ef_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第三十二条（节选）　国家机关、企业事业单位、社会团体和其他组织应当将文明行为规范纳入本行业、本单位职业规范要求，将文明行为规范培训纳入任职培训、岗位培训内容。
义务履行逐份记录核对
-/
def check_cbbd90c03a4a_32 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和其他组织", .duty, "将文明行为规范纳入本行业、本单位职业规范要求，将文明行为规范培训纳入任职培训、岗位培训内容"⟩
theorem rule_cbbd90c03a4a_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_cbbd90c03a4a_32 s allSeen xs = positive check_cbbd90c03a4a_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cbbd90c03a4a_32 x) ∧
    (review check_cbbd90c03a4a_32 s allSeen xs = negative check_cbbd90c03a4a_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cbbd90c03a4a_32 xs = .no) :=
  ⟨positive_iff check_cbbd90c03a4a_32 s allSeen xs, negative_iff check_cbbd90c03a4a_32 s allSeen xs⟩
example : tests check_cbbd90c03a4a_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
