import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第七条（节选）　市、县（市）人民政府组织编制国土空间总体规划时，应当提出海绵城市建设要求，保护和利用城市自然山体、河湖湿地、耕地、林地、草地等生态空间。
当时履责分支核对
-/
def check_cf90b48eede3_7 : Rule := ⟨"市、县（市）人民政府组织编制国土空间总体规划时", .atEvent, "", .duty, "提出海绵城市建设要求，保护和利用城市自然山体、河湖湿地、耕地、林地、草地等生态空间"⟩
theorem rule_cf90b48eede3_7 (e : Evidence) :
    favorable (review check_cf90b48eede3_7 e) ↔ supported check_cf90b48eede3_7 e :=
  review_iff check_cf90b48eede3_7 e
example : tests check_cf90b48eede3_7 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第二十八条（节选）　饮用水水源未达标并已影响饮用水安全的，县级以上人民政府应当组织力量改用其他水源或者改变供水方式，满足饮用水安全需要。
条件履责分支核对
-/
def check_b01c60b5529a_28 : Rule := ⟨"饮用水水源未达标并已影响饮用水安全的", .caseFact, "县级以上人民政府", .duty, "组织力量改用其他水源或者改变供水方式，满足饮用水安全需要"⟩
theorem rule_b01c60b5529a_28 (e : Evidence) :
    favorable (review check_b01c60b5529a_28 e) ↔ supported check_b01c60b5529a_28 e :=
  review_iff check_b01c60b5529a_28 e
example : tests check_b01c60b5529a_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
