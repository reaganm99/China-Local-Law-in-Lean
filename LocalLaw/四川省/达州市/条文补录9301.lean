import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第三十五条（节选）　下列区域、场所应当进行照明建设：（一）城市道路、隧道、城区主要出入口公路；（二）城市桥梁；（三）公园、广场；（四）城市开放式小区的公共通道等需要照明的区域。
按项核对办理要求
-/
def check_efa1d446a626_35 : Rule :=
  ⟨"下列区域、场所应当进行照明建设：", .duty, ["城市道路、隧道、城区主要出入口公路", "城市桥梁", "公园、广场", "城市开放式小区的公共通道等需要照明的区域"]⟩
theorem rule_efa1d446a626_35 (i : Nat) (e : Evidence) :
    review check_efa1d446a626_35 i e = positive check_efa1d446a626_35.mode ↔
    e.scope check_efa1d446a626_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efa1d446a626_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_efa1d446a626_35 i e
example : tests check_efa1d446a626_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第二十二条（节选）　市、县级人民政府应当建立下列文明行为促进的保障和激励机制：（一）鼓励、支持单位和个人积极参与公益活动，依法保护公益活动参与者的合法权益，并按照有关规定对表现突出的单位和个人给予表扬、奖励。（二）健全和完善见义勇为伤亡人员保护、优待、抚恤和补助等政策，尊重、保护、帮助和奖励见义勇为人员。
按项核对办理要求
-/
def check_18b744163704_22 : Rule :=
  ⟨"市、县级人民政府应当建立下列文明行为促进的保障和激励机制：", .duty, ["鼓励、支持单位和个人积极参与公益活动，依法保护公益活动参与者的合法权益，并按照有关规定对表现突出的单位和个人给予表扬、奖励", "健全和完善见义勇为伤亡人员保护、优待、抚恤和补助等政策，尊重、保护、帮助和奖励见义勇为人员"]⟩
theorem rule_18b744163704_22 (i : Nat) (e : Evidence) :
    review check_18b744163704_22 i e = positive check_18b744163704_22.mode ↔
    e.scope check_18b744163704_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_18b744163704_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_18b744163704_22 i e
example : tests check_18b744163704_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第二十条（节选）　保护管理责任人按照下列规定确定：（一）国有不可移动红色文化遗存，使用人为保护管理责任人;（二）国有可移动红色文化遗存，收藏单位为保护管理责任人;（三）非国有红色文化遗存，所有权人或者使用人为保护管理责任人;（四）所有权人不明确且暂无使用人的红色文化遗存，由县级人民政府指定保护管理责任人。
按项核对办理规定
-/
def check_79bd50ab3973_20 : Rule :=
  ⟨"保护管理责任人按照下列规定确定：", .standard, ["国有不可移动红色文化遗存，使用人为保护管理责任人", "国有可移动红色文化遗存，收藏单位为保护管理责任人", "非国有红色文化遗存，所有权人或者使用人为保护管理责任人", "所有权人不明确且暂无使用人的红色文化遗存，由县级人民政府指定保护管理责任人"]⟩
theorem rule_79bd50ab3973_20 (i : Nat) (e : Evidence) :
    review check_79bd50ab3973_20 i e = positive check_79bd50ab3973_20.mode ↔
    e.scope check_79bd50ab3973_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_79bd50ab3973_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_79bd50ab3973_20 i e
example : tests check_79bd50ab3973_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
