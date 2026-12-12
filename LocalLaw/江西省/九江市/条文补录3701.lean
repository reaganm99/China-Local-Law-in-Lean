import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第十条（节选）　因不可抗力导致历史建筑灭失、损毁，或者因法定事由确需调整或者撤销的，应当按照原批准程序报送。
条件履责分支核对
-/
def check_7f35c026810a_10 : Rule := ⟨"因不可抗力导致历史建筑灭失、损毁，或者因法定事由确需调整或者撤销的", .caseFact, "", .duty, "按照原批准程序报送"⟩
theorem rule_7f35c026810a_10 (e : Evidence) :
    favorable (review check_7f35c026810a_10 e) ↔ supported check_7f35c026810a_10 e :=
  review_iff check_7f35c026810a_10 e
example : tests check_7f35c026810a_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第二十七条（节选）　对违反本条例行为的举报与投诉，属于职责范围内的，应当依法及时处理；
条件履责分支核对
-/
def check_dc5044daa8a9_27 : Rule := ⟨"对违反本条例行为的举报与投诉，属于职责范围内的", .caseFact, "", .duty, "依法及时处理"⟩
theorem rule_dc5044daa8a9_27 (e : Evidence) :
    favorable (review check_dc5044daa8a9_27 e) ↔ supported check_dc5044daa8a9_27 e :=
  review_iff check_dc5044daa8a9_27 e
example : tests check_dc5044daa8a9_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第十三条（节选）　水利工程竣工验收合格后，建设单位将水利工程移交给管理单位时，应当移交该工程土地使用权证书、水利工程建设项目档案等完整资料。
当时履责分支核对
-/
def check_100dfc0d8cc8_13 : Rule := ⟨"水利工程竣工验收合格后，建设单位将水利工程移交给管理单位时", .atEvent, "", .duty, "移交该工程土地使用权证书、水利工程建设项目档案等完整资料"⟩
theorem rule_100dfc0d8cc8_13 (e : Evidence) :
    favorable (review check_100dfc0d8cc8_13 e) ↔ supported check_100dfc0d8cc8_13 e :=
  review_iff check_100dfc0d8cc8_13 e
example : tests check_100dfc0d8cc8_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
