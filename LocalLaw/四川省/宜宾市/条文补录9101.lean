import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第三十五条（节选）　农村生活污水处理设施覆盖范围内的单位和个人，应当将日常生产生活产生的污水按照规定排入污水处理设施。
义务履行逐份记录核对
-/
def check_b4f1c5c264b9_35 : Rule :=
  ⟨"农村生活污水处理设施覆盖范围内的单位和个人", .duty, "将日常生产生活产生的污水按照规定排入污水处理设施"⟩
theorem rule_b4f1c5c264b9_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_b4f1c5c264b9_35 s allSeen xs = positive check_b4f1c5c264b9_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b4f1c5c264b9_35 x) ∧
    (review check_b4f1c5c264b9_35 s allSeen xs = negative check_b4f1c5c264b9_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b4f1c5c264b9_35 xs = .no) :=
  ⟨positive_iff check_b4f1c5c264b9_35 s allSeen xs, negative_iff check_b4f1c5c264b9_35 s allSeen xs⟩
example : tests check_b4f1c5c264b9_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第三十七条（节选）　市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_17c773133541_37 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_17c773133541_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_17c773133541_37 s allSeen xs = positive check_17c773133541_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_17c773133541_37 x) ∧
    (review check_17c773133541_37 s allSeen xs = negative check_17c773133541_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_17c773133541_37 xs = .no) :=
  ⟨positive_iff check_17c773133541_37 s allSeen xs, negative_iff check_17c773133541_37 s allSeen xs⟩
example : tests check_17c773133541_37 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第三十二条（节选）　市人民政府可以根据本条例制定实施办法。
可选行为逐份记录核对
-/
def check_dbf9364c4ded_32 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施办法"⟩
theorem rule_dbf9364c4ded_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_dbf9364c4ded_32 s allSeen xs = positive check_dbf9364c4ded_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dbf9364c4ded_32 x) ∧
    (review check_dbf9364c4ded_32 s allSeen xs = negative check_dbf9364c4ded_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dbf9364c4ded_32 xs = .no) :=
  ⟨positive_iff check_dbf9364c4ded_32 s allSeen xs, negative_iff check_dbf9364c4ded_32 s allSeen xs⟩
example : tests check_dbf9364c4ded_32 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
