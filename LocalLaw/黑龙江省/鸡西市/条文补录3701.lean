import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第三十五条（节选）　饲养犬只超出限养数量，在本条例施行之日起三十日内办理养犬登记的，可以继续饲养。
条件授权分支核对
-/
def check_703164445cdc_35 : Rule := ⟨"饲养犬只超出限养数量，在本条例施行之日起三十日内办理养犬登记的", .caseFact, "", .permission, "继续饲养"⟩
theorem rule_703164445cdc_35 (e : Evidence) :
    favorable (review check_703164445cdc_35 e) ↔ supported check_703164445cdc_35 e :=
  review_iff check_703164445cdc_35 e
example : tests check_703164445cdc_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第七条（节选）　城市新建、改建、扩建工程，城市公共供水管网正常压力不能满足用户用水需要的，应当配套设置二次供水设施。
条件履责分支核对
-/
def check_8bd34c755d81_7 : Rule := ⟨"城市新建、改建、扩建工程，城市公共供水管网正常压力不能满足用户用水需要的", .caseFact, "", .duty, "配套设置二次供水设施"⟩
theorem rule_8bd34c755d81_7 (e : Evidence) :
    favorable (review check_8bd34c755d81_7 e) ↔ supported check_8bd34c755d81_7 e :=
  review_iff check_8bd34c755d81_7 e
example : tests check_8bd34c755d81_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
