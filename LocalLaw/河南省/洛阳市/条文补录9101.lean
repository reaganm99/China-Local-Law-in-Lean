import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第四条（节选）　各级人民政府应切实加强对文物保护管理工作的领导。
义务履行逐份记录核对
-/
def check_12c9344db151_4 : Rule :=
  ⟨"各级人民政府", .duty, "切实加强对文物保护管理工作的领导"⟩
theorem rule_12c9344db151_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_12c9344db151_4 s allSeen xs = positive check_12c9344db151_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_12c9344db151_4 x) ∧
    (review check_12c9344db151_4 s allSeen xs = negative check_12c9344db151_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_12c9344db151_4 xs = .no) :=
  ⟨positive_iff check_12c9344db151_4 s allSeen xs, negative_iff check_12c9344db151_4 s allSeen xs⟩
example : tests check_12c9344db151_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第六条（节选）　市、县（市、区）、乡（镇）人民政府应宣传贯彻有关公路法律、法规，教育群众树立爱路护路意识。
义务履行逐份记录核对
-/
def check_488d2070ba75_6 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府", .duty, "宣传贯彻有关公路法律、法规，教育群众树立爱路护路意识"⟩
theorem rule_488d2070ba75_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_488d2070ba75_6 s allSeen xs = positive check_488d2070ba75_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_488d2070ba75_6 x) ∧
    (review check_488d2070ba75_6 s allSeen xs = negative check_488d2070ba75_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_488d2070ba75_6 xs = .no) :=
  ⟨positive_iff check_488d2070ba75_6 s allSeen xs, negative_iff check_488d2070ba75_6 s allSeen xs⟩
example : tests check_488d2070ba75_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第二十四条（节选）　城乡排水设施覆盖范围内的排水单位和个人，应当按照国家和省、市有关规定将污水排入城乡排水设施。
义务履行逐份记录核对
-/
def check_cb13cb02385b_24 : Rule :=
  ⟨"城乡排水设施覆盖范围内的排水单位和个人", .duty, "按照国家和省、市有关规定将污水排入城乡排水设施"⟩
theorem rule_cb13cb02385b_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_cb13cb02385b_24 s allSeen xs = positive check_cb13cb02385b_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cb13cb02385b_24 x) ∧
    (review check_cb13cb02385b_24 s allSeen xs = negative check_cb13cb02385b_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cb13cb02385b_24 xs = .no) :=
  ⟨positive_iff check_cb13cb02385b_24 s allSeen xs, negative_iff check_cb13cb02385b_24 s allSeen xs⟩
example : tests check_cb13cb02385b_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第十一条（节选）　种子生产者应与种子生产基地内生产种子的农户或经济组织签订种子生产合同。
义务履行逐份记录核对
-/
def check_0fd3b75f2297_11 : Rule :=
  ⟨"种子生产者", .duty, "与种子生产基地内生产种子的农户或经济组织签订种子生产合同"⟩
theorem rule_0fd3b75f2297_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_0fd3b75f2297_11 s allSeen xs = positive check_0fd3b75f2297_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0fd3b75f2297_11 x) ∧
    (review check_0fd3b75f2297_11 s allSeen xs = negative check_0fd3b75f2297_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0fd3b75f2297_11 xs = .no) :=
  ⟨positive_iff check_0fd3b75f2297_11 s allSeen xs, negative_iff check_0fd3b75f2297_11 s allSeen xs⟩
example : tests check_0fd3b75f2297_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
