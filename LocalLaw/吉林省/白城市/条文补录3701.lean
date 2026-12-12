import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第八条（节选）　有关部门在编制和调整相关规划时，应当考虑乡村旅游发展需求，在土地合理利用、基础设施及公共服务设施建设等方面，兼顾乡村旅游要素发展。
当时履责分支核对
-/
def check_35e5170346a1_8 : Rule := ⟨"有关部门在编制和调整相关规划时", .atEvent, "", .duty, "考虑乡村旅游发展需求，在土地合理利用、基础设施及公共服务设施建设等方面，兼顾乡村旅游要素发展"⟩
theorem rule_35e5170346a1_8 (e : Evidence) :
    favorable (review check_35e5170346a1_8 e) ↔ supported check_35e5170346a1_8 e :=
  review_iff check_35e5170346a1_8 e
example : tests check_35e5170346a1_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第十九条（节选）　拖拉机、联合收割机在上道路行驶前，驾驶人应当检查制动、转向、照明等情况，确保安全技术状况良好，安全设施完整有效。
事前履责分支核对
-/
def check_909a72c6ec99_19 : Rule := ⟨"拖拉机、联合收割机在上道路行驶前", .before, "驾驶人", .duty, "检查制动、转向、照明等情况，确保安全技术状况良好，安全设施完整有效"⟩
theorem rule_909a72c6ec99_19 (e : Evidence) :
    favorable (review check_909a72c6ec99_19 e) ↔ supported check_909a72c6ec99_19 e :=
  review_iff check_909a72c6ec99_19 e
example : tests check_909a72c6ec99_19 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第三十一条（节选）　对违反有关规定悬挂、张贴、涂写、刻画宣传品的，经城市管理行政执法部门取证后，可以通过宣传品中的通信号码对当事人实施适当语音提示，告知当事人在三日内接受处理。
事后授权分支核对
-/
def check_3bc1c66bd82d_31 : Rule := ⟨"对违反有关规定悬挂、张贴、涂写、刻画宣传品的，经城市管理行政执法部门取证后", .after, "", .permission, "通过宣传品中的通信号码对当事人实施适当语音提示，告知当事人在三日内接受处理"⟩
theorem rule_3bc1c66bd82d_31 (e : Evidence) :
    favorable (review check_3bc1c66bd82d_31 e) ↔ supported check_3bc1c66bd82d_31 e :=
  review_iff check_3bc1c66bd82d_31 e
example : tests check_3bc1c66bd82d_31 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第四十条（节选）　城市管理部门及其执法人员违法行使职权，对公民、法人或者其他组织的合法权益造成损害的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_3bc1c66bd82d_40 : Rule := ⟨"城市管理部门及其执法人员违法行使职权，对公民、法人或者其他组织的合法权益造成损害的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_3bc1c66bd82d_40 (e : Evidence) :
    favorable (review check_3bc1c66bd82d_40 e) ↔ supported check_3bc1c66bd82d_40 e :=
  review_iff check_3bc1c66bd82d_40 e
example : tests check_3bc1c66bd82d_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
