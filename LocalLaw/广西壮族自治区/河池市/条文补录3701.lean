import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第二十条（节选）　单位或者个人为制作出版物、音像制品，拍摄电影电视、拓片以及开展文化艺术交流等活动使用列入保护名录的民间传世铜鼓的，应当出具采取保护措施的书面承诺，并在使用前五个工作日内报县（区）人民政府文化行政部门备案。
条件履责分支核对
-/
def check_f16056c8603f_20 : Rule := ⟨"单位或者个人为制作出版物、音像制品，拍摄电影电视、拓片以及开展文化艺术交流等活动使用列入保护名录的民间传世铜鼓的", .caseFact, "", .duty, "出具采取保护措施的书面承诺，并在使用前五个工作日内报县（区）人民政府文化行政部门备案"⟩
theorem rule_f16056c8603f_20 (e : Evidence) :
    favorable (review check_f16056c8603f_20 e) ↔ supported check_f16056c8603f_20 e :=
  review_iff check_f16056c8603f_20 e
example : tests check_f16056c8603f_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第四十条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_905f717b5231_40 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_905f717b5231_40 (e : Evidence) :
    favorable (review check_905f717b5231_40 e) ↔ supported check_905f717b5231_40 e :=
  review_iff check_905f717b5231_40 e
example : tests check_905f717b5231_40 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
