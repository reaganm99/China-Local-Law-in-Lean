import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第十三条（节选）　维护公共环境卫生，遵守下列行为规范：（一）爱护市容环境，不随地吐痰、便溺，不乱倒污水，不乱涂乱画、乱贴小广告，不擅自向他人交通工具上投放广告印刷品；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ca1911cce052_13 : Rule :=
  ⟨"维护公共环境卫生，遵守下列行为规范", .standard, ["爱护市容环境，不随地吐痰、便溺，不乱倒污水，不乱涂乱画、乱贴小广告，不擅自向他人交通工具上投放广告印刷品"]⟩
theorem rule_ca1911cce052_13 (e : Evidence) :
    review check_ca1911cce052_13 1 e = positive check_ca1911cce052_13.mode ↔
    e.scope check_ca1911cce052_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca1911cce052_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ca1911cce052_13 1 e
set_option maxRecDepth 4096 in
example : tests check_ca1911cce052_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ca1911cce052_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第二十三条（节选）　建设文明家庭，遵守下列行为规范：（一）树立、传承优良家风，弘扬家庭美德；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ca1911cce052_23 : Rule :=
  ⟨"建设文明家庭，遵守下列行为规范", .standard, ["树立、传承优良家风，弘扬家庭美德"]⟩
theorem rule_ca1911cce052_23 (e : Evidence) :
    review check_ca1911cce052_23 1 e = positive check_ca1911cce052_23.mode ↔
    e.scope check_ca1911cce052_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca1911cce052_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ca1911cce052_23 1 e
set_option maxRecDepth 4096 in
example : tests check_ca1911cce052_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ca1911cce052_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
