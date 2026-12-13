import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第二十六条（节选）　国家机关、事业单位、国有企业应当带头守信践诺，在政府采购、招标投标等市场交易领域，严格履行各项约定义务。
义务履行逐份记录核对
-/
def check_a219ed69cdee_26 : Rule :=
  ⟨"国家机关、事业单位、国有企业", .duty, "带头守信践诺，在政府采购、招标投标等市场交易领域，严格履行各项约定义务"⟩
theorem rule_a219ed69cdee_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_a219ed69cdee_26 s allSeen xs = positive check_a219ed69cdee_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a219ed69cdee_26 x) ∧
    (review check_a219ed69cdee_26 s allSeen xs = negative check_a219ed69cdee_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a219ed69cdee_26 xs = .no) :=
  ⟨positive_iff check_a219ed69cdee_26 s allSeen xs, negative_iff check_a219ed69cdee_26 s allSeen xs⟩
example : tests check_a219ed69cdee_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第十八条（节选）　建设单位、施工单位应当按照批准的绿化工程设计方案和施工规范组织施工，接受城市绿化行政主管部门的监督检查。
义务履行逐份记录核对
-/
def check_4dd4e4997210_18 : Rule :=
  ⟨"建设单位、施工单位", .duty, "按照批准的绿化工程设计方案和施工规范组织施工，接受城市绿化行政主管部门的监督检查"⟩
theorem rule_4dd4e4997210_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_4dd4e4997210_18 s allSeen xs = positive check_4dd4e4997210_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4dd4e4997210_18 x) ∧
    (review check_4dd4e4997210_18 s allSeen xs = negative check_4dd4e4997210_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4dd4e4997210_18 xs = .no) :=
  ⟨positive_iff check_4dd4e4997210_18 s allSeen xs, negative_iff check_4dd4e4997210_18 s allSeen xs⟩
example : tests check_4dd4e4997210_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位和其他组织应当广泛开展敬老、养老、助老宣传教育活动，树立尊重、关心、帮助老年人的社会风尚。
义务履行逐份记录核对
-/
def check_00a3dc253861_6 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织", .duty, "广泛开展敬老、养老、助老宣传教育活动，树立尊重、关心、帮助老年人的社会风尚"⟩
theorem rule_00a3dc253861_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_00a3dc253861_6 s allSeen xs = positive check_00a3dc253861_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_00a3dc253861_6 x) ∧
    (review check_00a3dc253861_6 s allSeen xs = negative check_00a3dc253861_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_00a3dc253861_6 xs = .no) :=
  ⟨positive_iff check_00a3dc253861_6 s allSeen xs, negative_iff check_00a3dc253861_6 s allSeen xs⟩
example : tests check_00a3dc253861_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第六条（节选）　国家机关应当在文明行为促进工作中发挥示范带头作用。
义务履行逐份记录核对
-/
def check_13f2540452ed_6 : Rule :=
  ⟨"国家机关", .duty, "在文明行为促进工作中发挥示范带头作用"⟩
theorem rule_13f2540452ed_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_13f2540452ed_6 s allSeen xs = positive check_13f2540452ed_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_13f2540452ed_6 x) ∧
    (review check_13f2540452ed_6 s allSeen xs = negative check_13f2540452ed_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_13f2540452ed_6 xs = .no) :=
  ⟨positive_iff check_13f2540452ed_6 s allSeen xs, negative_iff check_13f2540452ed_6 s allSeen xs⟩
example : tests check_13f2540452ed_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第八条（节选）　市、县（市、区）精神文明建设工作机构以及有关部门、单位应当大力倡导文明行为规范和礼仪，传播文明理念和先进事迹。
义务履行逐份记录核对
-/
def check_13f2540452ed_8 : Rule :=
  ⟨"市、县（市、区）精神文明建设工作机构以及有关部门、单位", .duty, "大力倡导文明行为规范和礼仪，传播文明理念和先进事迹"⟩
theorem rule_13f2540452ed_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_13f2540452ed_8 s allSeen xs = positive check_13f2540452ed_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_13f2540452ed_8 x) ∧
    (review check_13f2540452ed_8 s allSeen xs = negative check_13f2540452ed_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_13f2540452ed_8 xs = .no) :=
  ⟨positive_iff check_13f2540452ed_8 s allSeen xs, negative_iff check_13f2540452ed_8 s allSeen xs⟩
example : tests check_13f2540452ed_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
