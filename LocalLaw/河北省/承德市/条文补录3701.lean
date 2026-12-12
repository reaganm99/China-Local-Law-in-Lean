import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第十一条（节选）　新建居住区时，应当按照居家养老服务规划，以每百户不低于三十平方米的标准，配套建设居家养老服务设施。
当时履责分支核对
-/
def check_20d0fb88607a_11 : Rule := ⟨"新建居住区时", .atEvent, "", .duty, "按照居家养老服务规划，以每百户不低于三十平方米的标准，配套建设居家养老服务设施"⟩
theorem rule_20d0fb88607a_11 (e : Evidence) :
    favorable (review check_20d0fb88607a_11 e) ↔ supported check_20d0fb88607a_11 e :=
  review_iff check_20d0fb88607a_11 e
example : tests check_20d0fb88607a_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第十四条（节选）　通过网络交易平台经营旅行社业务的，应当依法取得旅行社业务经营许可，在其网站主页标明业务经营许可证信息，公示全国旅游投诉渠道。
条件履责分支核对
-/
def check_6c421be4ed2c_14 : Rule := ⟨"通过网络交易平台经营旅行社业务的", .caseFact, "", .duty, "依法取得旅行社业务经营许可，在其网站主页标明业务经营许可证信息，公示全国旅游投诉渠道"⟩
theorem rule_6c421be4ed2c_14 (e : Evidence) :
    favorable (review check_6c421be4ed2c_14 e) ↔ supported check_6c421be4ed2c_14 e :=
  review_iff check_6c421be4ed2c_14 e
example : tests check_6c421be4ed2c_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
