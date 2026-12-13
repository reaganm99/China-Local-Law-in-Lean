import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第十七条（节选）　有关部门应当通过电子证照共享服务系统、电子印章系统，实现电子证照、电子印章的互认互通。
义务履行逐份记录核对
-/
def check_48e94eece620_17 : Rule :=
  ⟨"有关部门", .duty, "通过电子证照共享服务系统、电子印章系统，实现电子证照、电子印章的互认互通"⟩
theorem rule_48e94eece620_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_48e94eece620_17 s allSeen xs = positive check_48e94eece620_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_48e94eece620_17 x) ∧
    (review check_48e94eece620_17 s allSeen xs = negative check_48e94eece620_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_48e94eece620_17 xs = .no) :=
  ⟨positive_iff check_48e94eece620_17 s allSeen xs, negative_iff check_48e94eece620_17 s allSeen xs⟩
example : tests check_48e94eece620_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第九条（节选）　居（村）民委员会应当协助、配合有关部门以及街道办事处、乡镇人民政府做好物业管理相关工作；
义务履行逐份记录核对
-/
def check_f884e4c798b8_9 : Rule :=
  ⟨"居（村）民委员会", .duty, "协助、配合有关部门以及街道办事处、乡镇人民政府做好物业管理相关工作"⟩
theorem rule_f884e4c798b8_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_f884e4c798b8_9 s allSeen xs = positive check_f884e4c798b8_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f884e4c798b8_9 x) ∧
    (review check_f884e4c798b8_9 s allSeen xs = negative check_f884e4c798b8_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f884e4c798b8_9 xs = .no) :=
  ⟨positive_iff check_f884e4c798b8_9 s allSeen xs, negative_iff check_f884e4c798b8_9 s allSeen xs⟩
example : tests check_f884e4c798b8_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第十一条（节选）　市城市管理部门应当根据经济社会发展水平、生活垃圾特性以及处理利用方式等，制定本市生活垃圾分类指导目录，并向社会公布。
义务履行逐份记录核对
-/
def check_fd6373e643ed_11 : Rule :=
  ⟨"市城市管理部门", .duty, "根据经济社会发展水平、生活垃圾特性以及处理利用方式等，制定本市生活垃圾分类指导目录，并向社会公布"⟩
theorem rule_fd6373e643ed_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_fd6373e643ed_11 s allSeen xs = positive check_fd6373e643ed_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fd6373e643ed_11 x) ∧
    (review check_fd6373e643ed_11 s allSeen xs = negative check_fd6373e643ed_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fd6373e643ed_11 xs = .no) :=
  ⟨positive_iff check_fd6373e643ed_11 s allSeen xs, negative_iff check_fd6373e643ed_11 s allSeen xs⟩
example : tests check_fd6373e643ed_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
