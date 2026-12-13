import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第二十条（节选）　市、县（区）文化、旅游、茶业等部门，应当挖掘、整理、传播茶文化，开发茶文化旅游，开展茶文化展示、宣传、推介和对外交流活动。
义务履行逐份记录核对
-/
def check_c20b556d0919_20 : Rule :=
  ⟨"市、县（区）文化、旅游、茶业等部门", .duty, "挖掘、整理、传播茶文化，开发茶文化旅游，开展茶文化展示、宣传、推介和对外交流活动"⟩
theorem rule_c20b556d0919_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_c20b556d0919_20 s allSeen xs = positive check_c20b556d0919_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c20b556d0919_20 x) ∧
    (review check_c20b556d0919_20 s allSeen xs = negative check_c20b556d0919_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c20b556d0919_20 xs = .no) :=
  ⟨positive_iff check_c20b556d0919_20 s allSeen xs, negative_iff check_c20b556d0919_20 s allSeen xs⟩
example : tests check_c20b556d0919_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第三十二条（节选）　国家机关、企事业单位、社会组织应当对其工作或者营业场所、服务区域内的不文明行为进行劝阻。
义务履行逐份记录核对
-/
def check_0e8aec98c0c4_32 : Rule :=
  ⟨"国家机关、企事业单位、社会组织", .duty, "对其工作或者营业场所、服务区域内的不文明行为进行劝阻"⟩
theorem rule_0e8aec98c0c4_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_0e8aec98c0c4_32 s allSeen xs = positive check_0e8aec98c0c4_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0e8aec98c0c4_32 x) ∧
    (review check_0e8aec98c0c4_32 s allSeen xs = negative check_0e8aec98c0c4_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0e8aec98c0c4_32 xs = .no) :=
  ⟨positive_iff check_0e8aec98c0c4_32 s allSeen xs, negative_iff check_0e8aec98c0c4_32 s allSeen xs⟩
example : tests check_0e8aec98c0c4_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第三十四条（节选）　县（区）人民政府有关行政主管部门、乡（镇）人民政府、街道办事处、村（居）民委员会应当依托网格化服务管理平台、投诉热线电话等，畅通物业管理矛盾纠纷举报投诉渠道。
义务履行逐份记录核对
-/
def check_445492ab2ce7_34 : Rule :=
  ⟨"县（区）人民政府有关行政主管部门、乡（镇）人民政府、街道办事处、村（居）民委员会", .duty, "依托网格化服务管理平台、投诉热线电话等，畅通物业管理矛盾纠纷举报投诉渠道"⟩
theorem rule_445492ab2ce7_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_445492ab2ce7_34 s allSeen xs = positive check_445492ab2ce7_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_445492ab2ce7_34 x) ∧
    (review check_445492ab2ce7_34 s allSeen xs = negative check_445492ab2ce7_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_445492ab2ce7_34 xs = .no) :=
  ⟨positive_iff check_445492ab2ce7_34 s allSeen xs, negative_iff check_445492ab2ce7_34 s allSeen xs⟩
example : tests check_445492ab2ce7_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
