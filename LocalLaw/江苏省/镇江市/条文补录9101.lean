import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第三十三条（节选）　市、县级市（区）人民政府应当利用信息管理系统，向社会发布保护对象合理利用的有关信息和指引，为企业事业单位、社会团体和个人开展或者参与合理利用提供对接平台。
义务履行逐份记录核对
-/
def check_cb9e1d1b3a21_33 : Rule :=
  ⟨"市、县级市（区）人民政府", .duty, "利用信息管理系统，向社会发布保护对象合理利用的有关信息和指引，为企业事业单位、社会团体和个人开展或者参与合理利用提供对接平台"⟩
theorem rule_cb9e1d1b3a21_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_cb9e1d1b3a21_33 s allSeen xs = positive check_cb9e1d1b3a21_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cb9e1d1b3a21_33 x) ∧
    (review check_cb9e1d1b3a21_33 s allSeen xs = negative check_cb9e1d1b3a21_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cb9e1d1b3a21_33 xs = .no) :=
  ⟨positive_iff check_cb9e1d1b3a21_33 s allSeen xs, negative_iff check_cb9e1d1b3a21_33 s allSeen xs⟩
example : tests check_cb9e1d1b3a21_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第二十条（节选）　市、县级市（区）人民政府应当坚持集约利用长江岸线资源，引导产业向陆域纵深发展，减少对临水岸线的占用。
义务履行逐份记录核对
-/
def check_6e25e1714a0c_20 : Rule :=
  ⟨"市、县级市（区）人民政府", .duty, "坚持集约利用长江岸线资源，引导产业向陆域纵深发展，减少对临水岸线的占用"⟩
theorem rule_6e25e1714a0c_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_6e25e1714a0c_20 s allSeen xs = positive check_6e25e1714a0c_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6e25e1714a0c_20 x) ∧
    (review check_6e25e1714a0c_20 s allSeen xs = negative check_6e25e1714a0c_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6e25e1714a0c_20 xs = .no) :=
  ⟨positive_iff check_6e25e1714a0c_20 s allSeen xs, negative_iff check_6e25e1714a0c_20 s allSeen xs⟩
example : tests check_6e25e1714a0c_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
