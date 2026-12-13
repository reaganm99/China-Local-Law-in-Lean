import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第三条（节选）　本条例下列用语的含义是：（一）本条例所称居家养老服务，是指以家庭为基础，在政府主导下，以村（社区）为依托，以社会保障制度为支撑，由政府提供基本公共服务，企业、社会组织提供社会化、专业化服务，基层群众性自治组织和志愿者提供公益互助服务，满足居家老年人在生活照料、应急救援、医疗护理、精神慰藉、心理咨询等方面需求的养老服务模式；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_794d13e6434f_3 : Rule :=
  ⟨"本条例下列用语的含义是", .includeItem, ["本条例所称居家养老服务，是指以家庭为基础，在政府主导下，以村（社区）为依托，以社会保障制度为支撑，由政府提供基本公共服务，企业、社会组织提供社会化、专业化服务，基层群众性自治组织和志愿者提供公益互助服务，满足居家老年人在生活照料、应急救援、医疗护理、精神慰藉、心理咨询等方面需求的养老服务模式"]⟩
theorem rule_794d13e6434f_3 (e : Evidence) :
    review check_794d13e6434f_3 1 e = positive check_794d13e6434f_3.mode ↔
    e.scope check_794d13e6434f_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_794d13e6434f_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_794d13e6434f_3 1 e
set_option maxRecDepth 4096 in
example : tests check_794d13e6434f_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_794d13e6434f_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第五条（节选）　居家养老服务主要包括以下内容：（一）日间照料、助餐、助浴、助行、助洁、助购、助医等生活照料服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_794d13e6434f_5 : Rule :=
  ⟨"居家养老服务主要包括以下内容", .includeItem, ["日间照料、助餐、助浴、助行、助洁、助购、助医等生活照料服务"]⟩
theorem rule_794d13e6434f_5 (e : Evidence) :
    review check_794d13e6434f_5 1 e = positive check_794d13e6434f_5.mode ↔
    e.scope check_794d13e6434f_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_794d13e6434f_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_794d13e6434f_5 1 e
set_option maxRecDepth 4096 in
example : tests check_794d13e6434f_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_794d13e6434f_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
