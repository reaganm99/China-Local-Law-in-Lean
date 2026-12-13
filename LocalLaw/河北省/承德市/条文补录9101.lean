import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第六条（节选）　社区居民(村民)委员会应当协助和配合街道办事处、乡镇人民政府做好物业管理相关工作。
义务履行逐份记录核对
-/
def check_cde8c0d8a177_6 : Rule :=
  ⟨"社区居民(村民)委员会", .duty, "协助和配合街道办事处、乡镇人民政府做好物业管理相关工作"⟩
theorem rule_cde8c0d8a177_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_cde8c0d8a177_6 s allSeen xs = positive check_cde8c0d8a177_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cde8c0d8a177_6 x) ∧
    (review check_cde8c0d8a177_6 s allSeen xs = negative check_cde8c0d8a177_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cde8c0d8a177_6 xs = .no) :=
  ⟨positive_iff check_cde8c0d8a177_6 s allSeen xs, negative_iff check_cde8c0d8a177_6 s allSeen xs⟩
example : tests check_cde8c0d8a177_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第二十五条（节选）　业主应当依照法律、法规规定和物业服务合同约定履行交费义务。
义务履行逐份记录核对
-/
def check_cde8c0d8a177_25 : Rule :=
  ⟨"业主", .duty, "依照法律、法规规定和物业服务合同约定履行交费义务"⟩
theorem rule_cde8c0d8a177_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_cde8c0d8a177_25 s allSeen xs = positive check_cde8c0d8a177_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cde8c0d8a177_25 x) ∧
    (review check_cde8c0d8a177_25 s allSeen xs = negative check_cde8c0d8a177_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cde8c0d8a177_25 xs = .no) :=
  ⟨positive_iff check_cde8c0d8a177_25 s allSeen xs, negative_iff check_cde8c0d8a177_25 s allSeen xs⟩
example : tests check_cde8c0d8a177_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第四十条（节选）　市人民政府可以根据本条例制定实施办法或者配套规定。
可选行为逐份记录核对
-/
def check_29d50d881d55_40 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施办法或者配套规定"⟩
theorem rule_29d50d881d55_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_29d50d881d55_40 s allSeen xs = positive check_29d50d881d55_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_29d50d881d55_40 x) ∧
    (review check_29d50d881d55_40 s allSeen xs = negative check_29d50d881d55_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_29d50d881d55_40 xs = .no) :=
  ⟨positive_iff check_29d50d881d55_40 s allSeen xs, negative_iff check_29d50d881d55_40 s allSeen xs⟩
example : tests check_29d50d881d55_40 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
