import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第十三条（节选）　单位或者个人认为红色革命遗址遗迹未列入保护名录的，可以向当地文物主管部门提出建议，并提供相关依据。
条件授权分支核对
-/
def check_51abef99a56e_13 : Rule := ⟨"单位或者个人认为红色革命遗址遗迹未列入保护名录的", .caseFact, "", .permission, "向当地文物主管部门提出建议，并提供相关依据"⟩
theorem rule_51abef99a56e_13 (e : Evidence) :
    favorable (review check_51abef99a56e_13 e) ↔ supported check_51abef99a56e_13 e :=
  review_iff check_51abef99a56e_13 e
example : tests check_51abef99a56e_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第二十条（节选）　非国有不可移动红色革命遗址遗迹有损毁危险的，责任人不具备修缮能力的，县区人民政府应当给予帮助，或者通过产权置换、购买等方式进行保护。
条件履责分支核对
-/
def check_51abef99a56e_20 : Rule := ⟨"非国有不可移动红色革命遗址遗迹有损毁危险的，责任人不具备修缮能力的", .caseFact, "县区人民政府", .duty, "给予帮助，或者通过产权置换、购买等方式进行保护"⟩
theorem rule_51abef99a56e_20 (e : Evidence) :
    favorable (review check_51abef99a56e_20 e) ↔ supported check_51abef99a56e_20 e :=
  review_iff check_51abef99a56e_20 e
example : tests check_51abef99a56e_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第十七条（节选）　因划定或者调整饮用水水源保护区，对保护区内的公民、法人或者其他组织的合法权益造成损失的，应当依法予以补偿。
条件履责分支核对
-/
def check_8c227f46cd81_17 : Rule := ⟨"因划定或者调整饮用水水源保护区，对保护区内的公民、法人或者其他组织的合法权益造成损失的", .caseFact, "", .duty, "依法予以补偿"⟩
theorem rule_8c227f46cd81_17 (e : Evidence) :
    favorable (review check_8c227f46cd81_17 e) ↔ supported check_8c227f46cd81_17 e :=
  review_iff check_8c227f46cd81_17 e
example : tests check_8c227f46cd81_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
