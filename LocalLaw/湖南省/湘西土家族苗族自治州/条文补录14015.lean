import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第二十五条（节选）　鼓励、引导单位和个人通过以下方式展示利用非物质文化遗产：（一）兴办传统手工作坊；（二）开发民间工艺及旅游产品；（三）举办民俗节庆活动；（四）开办博物馆、展览馆、美术馆、纪念馆等；（五）经营民俗客栈、茶馆等。
按项核对政策支持
-/
def check_e88c8f675ce4_25 : Rule :=
  ⟨"鼓励、引导单位和个人通过以下方式展示利用非物质文化遗产：", .support, ["兴办传统手工作坊", "开发民间工艺及旅游产品", "举办民俗节庆活动", "开办博物馆、展览馆、美术馆、纪念馆等", "经营民俗客栈、茶馆等"]⟩
theorem rule_e88c8f675ce4_25 (i : Nat) (e : Evidence) :
    review check_e88c8f675ce4_25 i e = positive check_e88c8f675ce4_25.mode ↔
    e.scope check_e88c8f675ce4_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e88c8f675ce4_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e88c8f675ce4_25 i e
example : tests check_e88c8f675ce4_25 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第二十六条（节选）　鼓励、引导单位和个人通过以下方式展示利用非物质文化遗产：（一）兴办传统手工作坊；（二）开发民间工艺及旅游产品；（三）举办民俗节庆活动；（四）开办博物馆、展览馆、美术馆、纪念馆等；（五）经营民俗客栈、茶馆等；（六）组建民间演艺团体。
按项核对政策支持
-/
def check_175780ba3bc3_26 : Rule :=
  ⟨"鼓励、引导单位和个人通过以下方式展示利用非物质文化遗产：", .support, ["兴办传统手工作坊", "开发民间工艺及旅游产品", "举办民俗节庆活动", "开办博物馆、展览馆、美术馆、纪念馆等", "经营民俗客栈、茶馆等", "组建民间演艺团体"]⟩
theorem rule_175780ba3bc3_26 (i : Nat) (e : Evidence) :
    review check_175780ba3bc3_26 i e = positive check_175780ba3bc3_26.mode ↔
    e.scope check_175780ba3bc3_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_175780ba3bc3_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_175780ba3bc3_26 i e
example : tests check_175780ba3bc3_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
