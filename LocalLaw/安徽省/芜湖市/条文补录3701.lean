import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第六条（节选）　由政府法制工作机构或者政府有关部门起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_abaac634bcf3_6 : Rule := ⟨"由政府法制工作机构或者政府有关部门起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作机构", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_abaac634bcf3_6 (e : Evidence) :
    favorable (review check_abaac634bcf3_6 e) ↔ supported check_abaac634bcf3_6 e :=
  review_iff check_abaac634bcf3_6 e
example : tests check_abaac634bcf3_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第十八条（节选）　查处机关查处违法建设，需要向其他行政机关和单位查询资料、复印档案的，其他行政机关和单位应当提供协助。
条件履责分支核对
-/
def check_f4b7ae0af577_18 : Rule := ⟨"查处机关查处违法建设，需要向其他行政机关和单位查询资料、复印档案的", .caseFact, "其他行政机关和单位", .duty, "提供协助"⟩
theorem rule_f4b7ae0af577_18 (e : Evidence) :
    favorable (review check_f4b7ae0af577_18 e) ↔ supported check_f4b7ae0af577_18 e :=
  review_iff check_f4b7ae0af577_18 e
example : tests check_f4b7ae0af577_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
