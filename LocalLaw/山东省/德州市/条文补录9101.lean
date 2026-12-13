import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第二十八条（节选）　市、大运河沿线县（区）人民政府应当依托大运河沿线的德州市革命烈士陵园、戚夯戚峰烈士墓、李思孝故居等革命烈士纪念设施、革命旧址，保护好、运用好红色资源，系统开展革命传统和爱国主义教育。
义务履行逐份记录核对
-/
def check_c277aa3a10cc_28 : Rule :=
  ⟨"市、大运河沿线县（区）人民政府", .duty, "依托大运河沿线的德州市革命烈士陵园、戚夯戚峰烈士墓、李思孝故居等革命烈士纪念设施、革命旧址，保护好、运用好红色资源，系统开展革命传统和爱国主义教育"⟩
theorem rule_c277aa3a10cc_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_c277aa3a10cc_28 s allSeen xs = positive check_c277aa3a10cc_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c277aa3a10cc_28 x) ∧
    (review check_c277aa3a10cc_28 s allSeen xs = negative check_c277aa3a10cc_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c277aa3a10cc_28 xs = .no) :=
  ⟨positive_iff check_c277aa3a10cc_28 s allSeen xs, negative_iff check_c277aa3a10cc_28 s allSeen xs⟩
example : tests check_c277aa3a10cc_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文节选
第二十三条（节选）　引黄干渠沿线县（市、区）人民政府及其水行政主管部门可以根据本条例制定支、斗、农、毛渠系的具体保护办法，加强引黄灌区水网保护体系建设，推动黄河水资源保护与节约集约利用。
可选行为逐份记录核对
-/
def check_84f50167c1c4_23 : Rule :=
  ⟨"引黄干渠沿线县（市、区）人民政府及其水行政主管部门", .permission, "根据本条例制定支、斗、农、毛渠系的具体保护办法，加强引黄灌区水网保护体系建设，推动黄河水资源保护与节约集约利用"⟩
theorem rule_84f50167c1c4_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_84f50167c1c4_23 s allSeen xs = positive check_84f50167c1c4_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_84f50167c1c4_23 x) ∧
    (review check_84f50167c1c4_23 s allSeen xs = negative check_84f50167c1c4_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_84f50167c1c4_23 xs = .no) :=
  ⟨positive_iff check_84f50167c1c4_23 s allSeen xs, negative_iff check_84f50167c1c4_23 s allSeen xs⟩
example : tests check_84f50167c1c4_23 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第三十四条（节选）　市、县（市、区）人民政府及其有关部门、精神文明建设工作机构应当指导、支持居民委员会、村民委员会、业主大会等,依法制定居民公约、村规民约等自律自治规范,推动基层文明行为促进工作。
义务履行逐份记录核对
-/
def check_ca88c5c4a100_34 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门、精神文明建设工作机构", .duty, "指导、支持居民委员会、村民委员会、业主大会等,依法制定居民公约、村规民约等自律自治规范,推动基层文明行为促进工作"⟩
theorem rule_ca88c5c4a100_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_ca88c5c4a100_34 s allSeen xs = positive check_ca88c5c4a100_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ca88c5c4a100_34 x) ∧
    (review check_ca88c5c4a100_34 s allSeen xs = negative check_ca88c5c4a100_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ca88c5c4a100_34 xs = .no) :=
  ⟨positive_iff check_ca88c5c4a100_34 s allSeen xs, negative_iff check_ca88c5c4a100_34 s allSeen xs⟩
example : tests check_ca88c5c4a100_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
