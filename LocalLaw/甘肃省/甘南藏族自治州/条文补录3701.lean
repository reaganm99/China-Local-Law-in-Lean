import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第四十一条（节选）　自治州人民代表大会法制委员会审议法规案时，应当召开全体会议，并邀请有关专门委员会的成员、常务委员会工作机构、司法行政主管部门及有关部门负责人列席会议，发表意见。
当时履责分支核对
-/
def check_e170ceb835b4_41 : Rule := ⟨"自治州人民代表大会法制委员会审议法规案时", .atEvent, "", .duty, "召开全体会议，并邀请有关专门委员会的成员、常务委员会工作机构、司法行政主管部门及有关部门负责人列席会议，发表意见"⟩
theorem rule_e170ceb835b4_41 (e : Evidence) :
    favorable (review check_e170ceb835b4_41 e) ↔ supported check_e170ceb835b4_41 e :=
  review_iff check_e170ceb835b4_41 e
example : tests check_e170ceb835b4_41 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
