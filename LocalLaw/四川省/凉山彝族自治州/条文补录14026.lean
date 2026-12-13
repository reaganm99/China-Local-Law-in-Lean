import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第四十四条（节选）　安宁河流域县级以上地方人民政府应当编制并组织实施养殖水域滩涂规划，合理划定禁养区、限养区、养殖区，科学确定养殖规模和养殖密度；
义务履行逐份记录核对
-/
def check_25d18bb74d44_44 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", .duty, "编制并组织实施养殖水域滩涂规划，合理划定禁养区、限养区、养殖区，科学确定养殖规模和养殖密度"⟩
theorem rule_25d18bb74d44_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_25d18bb74d44_44 s allSeen xs = positive check_25d18bb74d44_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_25d18bb74d44_44 x) ∧
    (review check_25d18bb74d44_44 s allSeen xs = negative check_25d18bb74d44_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_25d18bb74d44_44 xs = .no) :=
  ⟨positive_iff check_25d18bb74d44_44 s allSeen xs, negative_iff check_25d18bb74d44_44 s allSeen xs⟩
example : tests check_25d18bb74d44_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第十一条（节选）　互联网租赁电动自行车经营者应当保证投放的车辆质量合格、符合相关技术标准，依法登记上牌；
义务履行逐份记录核对
-/
def check_023a6a3a325c_11 : Rule :=
  ⟨"互联网租赁电动自行车经营者", .duty, "保证投放的车辆质量合格、符合相关技术标准，依法登记上牌"⟩
theorem rule_023a6a3a325c_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_023a6a3a325c_11 s allSeen xs = positive check_023a6a3a325c_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_023a6a3a325c_11 x) ∧
    (review check_023a6a3a325c_11 s allSeen xs = negative check_023a6a3a325c_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_023a6a3a325c_11 xs = .no) :=
  ⟨positive_iff check_023a6a3a325c_11 s allSeen xs, negative_iff check_023a6a3a325c_11 s allSeen xs⟩
example : tests check_023a6a3a325c_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
