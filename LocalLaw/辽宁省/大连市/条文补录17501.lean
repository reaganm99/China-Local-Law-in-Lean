import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第二十条（节选）　生产经营单位从业人员有依法获得安全生产保障的权利，并履行下列安全生产职责：（一）接受安全生产教育和培训，掌握本职工作所需要的安全生产知识，具备安全生产技能以及事故预防和应急处理能力；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a35407d43299_20 : Rule :=
  ⟨"生产经营单位从业人员有依法获得安全生产保障的权利，并履行下列安全生产职责", .includeItem, ["接受安全生产教育和培训，掌握本职工作所需要的安全生产知识，具备安全生产技能以及事故预防和应急处理能力"]⟩
theorem rule_a35407d43299_20 (e : Evidence) :
    review check_a35407d43299_20 1 e = positive check_a35407d43299_20.mode ↔
    e.scope check_a35407d43299_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a35407d43299_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a35407d43299_20 1 e
set_option maxRecDepth 4096 in
example : tests check_a35407d43299_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a35407d43299_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第三十二条（节选）　气象灾害应急预案启动后，市及区（市）县人民政府应当组织有关部门采取下列应急处置措施：（一）划定气象灾害危险区域；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d349e684a890_32 : Rule :=
  ⟨"气象灾害应急预案启动后，市及区（市）县人民政府应当组织有关部门采取下列应急处置措施", .duty, ["划定气象灾害危险区域"]⟩
theorem rule_d349e684a890_32 (e : Evidence) :
    review check_d349e684a890_32 1 e = positive check_d349e684a890_32.mode ↔
    e.scope check_d349e684a890_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d349e684a890_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d349e684a890_32 1 e
set_option maxRecDepth 4096 in
example : tests check_d349e684a890_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d349e684a890_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第十三条（节选）　其他信息主要包括下列内容：（一）获得的荣誉表彰、奖励等信息；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d15e3820234d_13 : Rule :=
  ⟨"其他信息主要包括下列内容", .includeItem, ["获得的荣誉表彰、奖励等信息"]⟩
theorem rule_d15e3820234d_13 (e : Evidence) :
    review check_d15e3820234d_13 1 e = positive check_d15e3820234d_13.mode ↔
    e.scope check_d15e3820234d_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d15e3820234d_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d15e3820234d_13 1 e
set_option maxRecDepth 4096 in
example : tests check_d15e3820234d_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d15e3820234d_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第三十四条（节选）　在轨道交通设施范围内禁止下列行为：（一）在车站、车厢内吸烟，随地吐痰、便溺、吐口香糖，乱扔果皮核、纸屑等废弃物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_146540e08c10_34 : Rule :=
  ⟨"在轨道交通设施范围内禁止下列行为", .ban, ["在车站、车厢内吸烟，随地吐痰、便溺、吐口香糖，乱扔果皮核、纸屑等废弃物"]⟩
theorem rule_146540e08c10_34 (e : Evidence) :
    review check_146540e08c10_34 1 e = positive check_146540e08c10_34.mode ↔
    e.scope check_146540e08c10_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_146540e08c10_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_146540e08c10_34 1 e
set_option maxRecDepth 4096 in
example : tests check_146540e08c10_34 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_146540e08c10_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第八条（节选）　在风景名胜区内，禁止进行下列活动：（一）开山、采石、开矿、开荒、修坟立碑；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5dda7c4c56ac_8 : Rule :=
  ⟨"在风景名胜区内，禁止进行下列活动", .ban, ["开山、采石、开矿、开荒、修坟立碑"]⟩
theorem rule_5dda7c4c56ac_8 (e : Evidence) :
    review check_5dda7c4c56ac_8 1 e = positive check_5dda7c4c56ac_8.mode ↔
    e.scope check_5dda7c4c56ac_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5dda7c4c56ac_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5dda7c4c56ac_8 1 e
set_option maxRecDepth 4096 in
example : tests check_5dda7c4c56ac_8 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5dda7c4c56ac_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
