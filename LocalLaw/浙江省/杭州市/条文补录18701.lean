import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第六条（节选）　文职辅警可以按照国家有关规定，从事下列公安机关非执法岗位的相关辅助工作：（一）协助开展文书助理、档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b9024af08017_6 : Rule :=
  ⟨"文职辅警可以按照国家有关规定，从事下列公安机关非执法岗位的相关辅助工作：", .includeItem, ["协助开展文书助理、档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作；"]⟩
theorem rule_b9024af08017_6 (e : Evidence) :
    review check_b9024af08017_6 1 e = positive check_b9024af08017_6.mode ↔
    e.scope check_b9024af08017_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b9024af08017_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b9024af08017_6 1 e
set_option maxRecDepth 4096 in
example : tests check_b9024af08017_6 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b9024af08017_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第四十九条（节选）　机动车与机动车、机动车与非机动车发生仅涉及财产损失事故的，在确保安全的前提下，当事人应当采取现场拍照等方式固定证据后立即撤离现场，共同前往交通事故快速处理保险理赔服务中心或者其远程服务点进行处理，但是有下列情形的除外：（一）驾驶人未持有有效机动车驾驶证的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_77762c64847f_49 : Rule :=
  ⟨"机动车与机动车、机动车与非机动车发生仅涉及财产损失事故的，在确保安全的前提下，当事人应当采取现场拍照等方式固定证据后立即撤离现场，共同前往交通事故快速处理保险理赔服务中心或者其远程服务点进行处理，但是有下列情形的除外：", .includeItem, ["驾驶人未持有有效机动车驾驶证的；"]⟩
theorem rule_77762c64847f_49 (e : Evidence) :
    review check_77762c64847f_49 1 e = positive check_77762c64847f_49.mode ↔
    e.scope check_77762c64847f_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_77762c64847f_49 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_77762c64847f_49 1 e
set_option maxRecDepth 4096 in
example : tests check_77762c64847f_49 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_77762c64847f_49 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
