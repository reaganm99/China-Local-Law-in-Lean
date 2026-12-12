import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第十条（节选）　对于调整事项较为单一或者仅作部分修改，各方面意见比较一致的，可以只经一次常务委员会会议审议后提请自治州人民代表大会审议；
条件授权分支核对
-/
def check_0e5a96aecc88_10 : Rule := ⟨"对于调整事项较为单一或者仅作部分修改，各方面意见比较一致的", .caseFact, "", .permission, "只经一次常务委员会会议审议后提请自治州人民代表大会审议"⟩
theorem rule_0e5a96aecc88_10 (e : Evidence) :
    favorable (review check_0e5a96aecc88_10 e) ↔ supported check_0e5a96aecc88_10 e :=
  review_iff check_0e5a96aecc88_10 e
example : tests check_0e5a96aecc88_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
