import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第十七条（节选）　在维护网络文明方面，应当遵守下列行为规范：（一）依法建设、运营、维护和使用网络，传播健康文明信息，不编造、散布虚假信息，不发布、传播违背社会主义核心价值观要求的图文、视频，严禁利用网络直播等方式发布地域歧视、民族歧视，以及利用弱势群体博取流量，进行假慈善活动等信息；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_73fb3fb68f61_17 : Rule :=
  ⟨"在维护网络文明方面，应当遵守下列行为规范", .duty, ["依法建设、运营、维护和使用网络，传播健康文明信息，不编造、散布虚假信息，不发布、传播违背社会主义核心价值观要求的图文、视频，严禁利用网络直播等方式发布地域歧视、民族歧视，以及利用弱势群体博取流量，进行假慈善活动等信息"]⟩
theorem rule_73fb3fb68f61_17 (e : Evidence) :
    review check_73fb3fb68f61_17 1 e = positive check_73fb3fb68f61_17.mode ↔
    e.scope check_73fb3fb68f61_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_73fb3fb68f61_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_73fb3fb68f61_17 1 e
set_option maxRecDepth 4096 in
example : tests check_73fb3fb68f61_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_73fb3fb68f61_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第二十四条（节选）　电动自行车停放与充（换）电，应当符合有关规定，确保消防安全，不得有下列行为：（一）在建筑物的公共门厅、疏散通道、安全出口、楼梯间、消防车通道等区域，以及人员密集场所的室内停放或者充电；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_023a6a3a325c_24 : Rule :=
  ⟨"电动自行车停放与充（换）电，应当符合有关规定，确保消防安全，不得有下列行为", .includeItem, ["在建筑物的公共门厅、疏散通道、安全出口、楼梯间、消防车通道等区域，以及人员密集场所的室内停放或者充电"]⟩
theorem rule_023a6a3a325c_24 (e : Evidence) :
    review check_023a6a3a325c_24 1 e = positive check_023a6a3a325c_24.mode ↔
    e.scope check_023a6a3a325c_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_023a6a3a325c_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_023a6a3a325c_24 1 e
set_option maxRecDepth 4096 in
example : tests check_023a6a3a325c_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_023a6a3a325c_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
