import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第三十二条（节选）　地下管线发生故障确需挖掘城市道路进行紧急抢修的，地下管线产权单位或者管理单位可以先行破路抢修，并同时报告市城市管理主管部门，在二十四小时内补办挖掘城市道路手续。
条件授权分支核对
-/
def check_95e8e9156565_32 : Rule := ⟨"地下管线发生故障确需挖掘城市道路进行紧急抢修的", .caseFact, "地下管线产权单位或者管理单位", .permission, "先行破路抢修，并同时报告市城市管理主管部门，在二十四小时内补办挖掘城市道路手续"⟩
theorem rule_95e8e9156565_32 (e : Evidence) :
    favorable (review check_95e8e9156565_32 e) ↔ supported check_95e8e9156565_32 e :=
  review_iff check_95e8e9156565_32 e
example : tests check_95e8e9156565_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
