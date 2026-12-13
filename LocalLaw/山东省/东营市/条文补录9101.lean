import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第二十八条（节选）　城镇容貌和环境卫生主管部门或者街道办事处、镇人民政府应当在街巷、居住区选择适当地点或者利用信息平台设置公共信息栏，供有关单位和居民发布便民信息，并负责维护管理。
义务履行逐份记录核对
-/
def check_3d281de1720f_28 : Rule :=
  ⟨"城镇容貌和环境卫生主管部门或者街道办事处、镇人民政府", .duty, "在街巷、居住区选择适当地点或者利用信息平台设置公共信息栏，供有关单位和居民发布便民信息，并负责维护管理"⟩
theorem rule_3d281de1720f_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_3d281de1720f_28 s allSeen xs = positive check_3d281de1720f_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3d281de1720f_28 x) ∧
    (review check_3d281de1720f_28 s allSeen xs = negative check_3d281de1720f_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3d281de1720f_28 xs = .no) :=
  ⟨positive_iff check_3d281de1720f_28 s allSeen xs, negative_iff check_3d281de1720f_28 s allSeen xs⟩
example : tests check_3d281de1720f_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第二十七条（节选）　机关、事业单位、国有企业应当带头做好生活垃圾源头减量与分类投放，发挥示范作用。
义务履行逐份记录核对
-/
def check_6c99f1471f73_27 : Rule :=
  ⟨"机关、事业单位、国有企业", .duty, "带头做好生活垃圾源头减量与分类投放，发挥示范作用"⟩
theorem rule_6c99f1471f73_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_6c99f1471f73_27 s allSeen xs = positive check_6c99f1471f73_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6c99f1471f73_27 x) ∧
    (review check_6c99f1471f73_27 s allSeen xs = negative check_6c99f1471f73_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6c99f1471f73_27 xs = .no) :=
  ⟨positive_iff check_6c99f1471f73_27 s allSeen xs, negative_iff check_6c99f1471f73_27 s allSeen xs⟩
example : tests check_6c99f1471f73_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
