import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第五条（节选）　县（市、区）人民政府应当科学合理确定乡镇财政管理体制，明确县乡财政收入级次和支出责任；
义务履行逐份记录核对
-/
def check_a3165bd450e6_5 : Rule :=
  ⟨"县（市、区）人民政府", .duty, "科学合理确定乡镇财政管理体制，明确县乡财政收入级次和支出责任"⟩
theorem rule_a3165bd450e6_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_a3165bd450e6_5 s allSeen xs = positive check_a3165bd450e6_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a3165bd450e6_5 x) ∧
    (review check_a3165bd450e6_5 s allSeen xs = negative check_a3165bd450e6_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a3165bd450e6_5 xs = .no) :=
  ⟨positive_iff check_a3165bd450e6_5 s allSeen xs, negative_iff check_a3165bd450e6_5 s allSeen xs⟩
example : tests check_a3165bd450e6_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第三十一条（节选）　乡镇人民政府应当定期向县（市、区）人民政府报告预算执行情况。
义务履行逐份记录核对
-/
def check_a3165bd450e6_31 : Rule :=
  ⟨"乡镇人民政府", .duty, "定期向县（市、区）人民政府报告预算执行情况"⟩
theorem rule_a3165bd450e6_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_a3165bd450e6_31 s allSeen xs = positive check_a3165bd450e6_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a3165bd450e6_31 x) ∧
    (review check_a3165bd450e6_31 s allSeen xs = negative check_a3165bd450e6_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a3165bd450e6_31 xs = .no) :=
  ⟨positive_iff check_a3165bd450e6_31 s allSeen xs, negative_iff check_a3165bd450e6_31 s allSeen xs⟩
example : tests check_a3165bd450e6_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第五条（节选）　留守未成年学生的父母或者其他监护人应当加强与被监护人所在学校的沟通；
义务履行逐份记录核对
-/
def check_f33475c3527e_5 : Rule :=
  ⟨"留守未成年学生的父母或者其他监护人", .duty, "加强与被监护人所在学校的沟通"⟩
theorem rule_f33475c3527e_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_f33475c3527e_5 s allSeen xs = positive check_f33475c3527e_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f33475c3527e_5 x) ∧
    (review check_f33475c3527e_5 s allSeen xs = negative check_f33475c3527e_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f33475c3527e_5 xs = .no) :=
  ⟨positive_iff check_f33475c3527e_5 s allSeen xs, negative_iff check_f33475c3527e_5 s allSeen xs⟩
example : tests check_f33475c3527e_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
