import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第十九条（节选）　本市选出的省人民代表大会代表，可以列席市人民代表大会会议；
可选行为逐份记录核对
-/
def check_04048ecbfdd0_19 : Rule :=
  ⟨"本市选出的省人民代表大会代表", .permission, "列席市人民代表大会会议"⟩
theorem rule_04048ecbfdd0_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_04048ecbfdd0_19 s allSeen xs = positive check_04048ecbfdd0_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_04048ecbfdd0_19 x) ∧
    (review check_04048ecbfdd0_19 s allSeen xs = negative check_04048ecbfdd0_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_04048ecbfdd0_19 xs = .no) :=
  ⟨positive_iff check_04048ecbfdd0_19 s allSeen xs, negative_iff check_04048ecbfdd0_19 s allSeen xs⟩
example : tests check_04048ecbfdd0_19 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第四十八条（节选）　人民法院、人民检察院应当依法实行审判公开、检务公开；
义务履行逐份记录核对
-/
def check_f9422a839238_48 : Rule :=
  ⟨"人民法院、人民检察院", .duty, "依法实行审判公开、检务公开"⟩
theorem rule_f9422a839238_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9422a839238_48 s allSeen xs = positive check_f9422a839238_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9422a839238_48 x) ∧
    (review check_f9422a839238_48 s allSeen xs = negative check_f9422a839238_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9422a839238_48 xs = .no) :=
  ⟨positive_iff check_f9422a839238_48 s allSeen xs, negative_iff check_f9422a839238_48 s allSeen xs⟩
example : tests check_f9422a839238_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第五十七条（节选）　市中级人民法院、市人民检察院应当依法加强对下级人民法院、人民检察院实施本条例情况的监督；
义务履行逐份记录核对
-/
def check_f9422a839238_57 : Rule :=
  ⟨"市中级人民法院、市人民检察院", .duty, "依法加强对下级人民法院、人民检察院实施本条例情况的监督"⟩
theorem rule_f9422a839238_57 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9422a839238_57 s allSeen xs = positive check_f9422a839238_57.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9422a839238_57 x) ∧
    (review check_f9422a839238_57 s allSeen xs = negative check_f9422a839238_57.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9422a839238_57 xs = .no) :=
  ⟨positive_iff check_f9422a839238_57 s allSeen xs, negative_iff check_f9422a839238_57 s allSeen xs⟩
example : tests check_f9422a839238_57 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第五十四条（节选）　水主管部门应当加强对防洪工程设施的管理，及时处理发现的问题；
义务履行逐份记录核对
-/
def check_0baf3510cd0c_54 : Rule :=
  ⟨"水主管部门", .duty, "加强对防洪工程设施的管理，及时处理发现的问题"⟩
theorem rule_0baf3510cd0c_54 (s allSeen : Fact) (xs : List Entry) :
    (review check_0baf3510cd0c_54 s allSeen xs = positive check_0baf3510cd0c_54.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0baf3510cd0c_54 x) ∧
    (review check_0baf3510cd0c_54 s allSeen xs = negative check_0baf3510cd0c_54.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0baf3510cd0c_54 xs = .no) :=
  ⟨positive_iff check_0baf3510cd0c_54 s allSeen xs, negative_iff check_0baf3510cd0c_54 s allSeen xs⟩
example : tests check_0baf3510cd0c_54 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
