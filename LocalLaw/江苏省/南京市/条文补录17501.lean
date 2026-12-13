import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第十五条（节选）　公民应当爱护公共环境卫生，维护清洁、优美的城市环境，自觉遵守下列文明行为规范：（一）不随地吐痰、便溺，不乱泼污水，不乱扔瓜果皮核、纸屑、烟头等废弃物；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_df0d94c62513_15 : Rule :=
  ⟨"公民应当爱护公共环境卫生，维护清洁、优美的城市环境，自觉遵守下列文明行为规范", .duty, ["不随地吐痰、便溺，不乱泼污水，不乱扔瓜果皮核、纸屑、烟头等废弃物"]⟩
theorem rule_df0d94c62513_15 (e : Evidence) :
    review check_df0d94c62513_15 1 e = positive check_df0d94c62513_15.mode ↔
    e.scope check_df0d94c62513_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df0d94c62513_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_df0d94c62513_15 1 e
set_option maxRecDepth 4096 in
example : tests check_df0d94c62513_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_df0d94c62513_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第二十一条（节选）　公民应当文明上网，维护安全、健康、清朗的网络环境，自觉遵守下列文明行为规范：（一）保守国家秘密、商业秘密，尊重他人隐私，未经授权不公开他人肖像、身份、家庭住址等个人信息；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_df0d94c62513_21 : Rule :=
  ⟨"公民应当文明上网，维护安全、健康、清朗的网络环境，自觉遵守下列文明行为规范", .duty, ["保守国家秘密、商业秘密，尊重他人隐私，未经授权不公开他人肖像、身份、家庭住址等个人信息"]⟩
theorem rule_df0d94c62513_21 (e : Evidence) :
    review check_df0d94c62513_21 1 e = positive check_df0d94c62513_21.mode ↔
    e.scope check_df0d94c62513_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df0d94c62513_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_df0d94c62513_21 1 e
set_option maxRecDepth 4096 in
example : tests check_df0d94c62513_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_df0d94c62513_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第十条（节选）　林区单位应当履行下列森林消防义务：（一）建立相应的森林消防组织，定期进行消防演练；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_70f6535ed6b5_10 : Rule :=
  ⟨"林区单位应当履行下列森林消防义务", .duty, ["建立相应的森林消防组织，定期进行消防演练"]⟩
theorem rule_70f6535ed6b5_10 (e : Evidence) :
    review check_70f6535ed6b5_10 1 e = positive check_70f6535ed6b5_10.mode ↔
    e.scope check_70f6535ed6b5_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70f6535ed6b5_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_70f6535ed6b5_10 1 e
set_option maxRecDepth 4096 in
example : tests check_70f6535ed6b5_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_70f6535ed6b5_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第八条（节选）　镇人民政府、街道办事处应当履行下列消防工作职责：（一）加强消防安全组织建设，强化消防安全工作职责，建立健全消防安全工作制度，监督、检查本地区消防安全状况，督促监管范围内的各类单位落实消防安全主体责任；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_46663b52e1c9_8 : Rule :=
  ⟨"镇人民政府、街道办事处应当履行下列消防工作职责", .duty, ["加强消防安全组织建设，强化消防安全工作职责，建立健全消防安全工作制度，监督、检查本地区消防安全状况，督促监管范围内的各类单位落实消防安全主体责任"]⟩
theorem rule_46663b52e1c9_8 (e : Evidence) :
    review check_46663b52e1c9_8 1 e = positive check_46663b52e1c9_8.mode ↔
    e.scope check_46663b52e1c9_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_46663b52e1c9_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_46663b52e1c9_8 1 e
set_option maxRecDepth 4096 in
example : tests check_46663b52e1c9_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_46663b52e1c9_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第二十二条（节选）　电梯安全管理人员应当履行下列电梯安全义务：（一）开展电梯运行日常检查，并记录日常使用状况；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f55a0c3ff2b0_22 : Rule :=
  ⟨"电梯安全管理人员应当履行下列电梯安全义务", .duty, ["开展电梯运行日常检查，并记录日常使用状况"]⟩
theorem rule_f55a0c3ff2b0_22 (e : Evidence) :
    review check_f55a0c3ff2b0_22 1 e = positive check_f55a0c3ff2b0_22.mode ↔
    e.scope check_f55a0c3ff2b0_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f55a0c3ff2b0_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f55a0c3ff2b0_22 1 e
set_option maxRecDepth 4096 in
example : tests check_f55a0c3ff2b0_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f55a0c3ff2b0_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第三十七条（节选）　下列船舶提供相关证明并经船闸管理单位确认后，可以优先过闸：（一）抢险、救援、防汛、抗旱急运物资运输船舶；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_24d951f38b16_37 : Rule :=
  ⟨"下列船舶提供相关证明并经船闸管理单位确认后，可以优先过闸", .includeItem, ["抢险、救援、防汛、抗旱急运物资运输船舶"]⟩
theorem rule_24d951f38b16_37 (e : Evidence) :
    review check_24d951f38b16_37 1 e = positive check_24d951f38b16_37.mode ↔
    e.scope check_24d951f38b16_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24d951f38b16_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_24d951f38b16_37 1 e
set_option maxRecDepth 4096 in
example : tests check_24d951f38b16_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_24d951f38b16_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第十五条（节选）　长江岸线保留区内禁止下列行为：（一）在饮用水水源二级保护区内新建、改建、扩建排放污染物的项目。
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_44474dc3f795_15 : Rule :=
  ⟨"长江岸线保留区内禁止下列行为", .ban, ["在饮用水水源二级保护区内新建、改建、扩建排放污染物的项目"]⟩
theorem rule_44474dc3f795_15 (e : Evidence) :
    review check_44474dc3f795_15 1 e = positive check_44474dc3f795_15.mode ↔
    e.scope check_44474dc3f795_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_44474dc3f795_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_44474dc3f795_15 1 e
set_option maxRecDepth 4096 in
example : tests check_44474dc3f795_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_44474dc3f795_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第三十八条（节选）　实施下列活动应当开展安全技术评估，经市交通运输行政主管部门同意，采取保护措施后方可施工：（一）因修建铁路、机场、通信、供电、水利、市政配套设施等建设工程需要，在长江桥梁隧道安全保护区内从事地面堆载、基坑开挖、桩基施工、结构物顶进、灌浆等占用、挖掘活动；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0bd80b8b2bd0_38 : Rule :=
  ⟨"实施下列活动应当开展安全技术评估，经市交通运输行政主管部门同意，采取保护措施后方可施工", .duty, ["因修建铁路、机场、通信、供电、水利、市政配套设施等建设工程需要，在长江桥梁隧道安全保护区内从事地面堆载、基坑开挖、桩基施工、结构物顶进、灌浆等占用、挖掘活动"]⟩
theorem rule_0bd80b8b2bd0_38 (e : Evidence) :
    review check_0bd80b8b2bd0_38 1 e = positive check_0bd80b8b2bd0_38.mode ↔
    e.scope check_0bd80b8b2bd0_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0bd80b8b2bd0_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0bd80b8b2bd0_38 1 e
set_option maxRecDepth 4096 in
example : tests check_0bd80b8b2bd0_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0bd80b8b2bd0_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第十五条（节选）　卫生健康行政主管部门履行院前医疗急救的下列职责：（一）组织编制实施医疗卫生设施布局规划，确定急救网络医院；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fffddb5d76b9_15 : Rule :=
  ⟨"卫生健康行政主管部门履行院前医疗急救的下列职责", .includeItem, ["组织编制实施医疗卫生设施布局规划，确定急救网络医院"]⟩
theorem rule_fffddb5d76b9_15 (e : Evidence) :
    review check_fffddb5d76b9_15 1 e = positive check_fffddb5d76b9_15.mode ↔
    e.scope check_fffddb5d76b9_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fffddb5d76b9_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fffddb5d76b9_15 1 e
set_option maxRecDepth 4096 in
example : tests check_fffddb5d76b9_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fffddb5d76b9_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第十六条（节选）　市急救中心履行院前医疗急救的下列职责：（一）承担院前医疗急救任务，负责全市院前医疗急救的日常组织和指挥调度；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fffddb5d76b9_16 : Rule :=
  ⟨"市急救中心履行院前医疗急救的下列职责", .includeItem, ["承担院前医疗急救任务，负责全市院前医疗急救的日常组织和指挥调度"]⟩
theorem rule_fffddb5d76b9_16 (e : Evidence) :
    review check_fffddb5d76b9_16 1 e = positive check_fffddb5d76b9_16.mode ↔
    e.scope check_fffddb5d76b9_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fffddb5d76b9_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fffddb5d76b9_16 1 e
set_option maxRecDepth 4096 in
example : tests check_fffddb5d76b9_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fffddb5d76b9_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第十七条（节选）　急救网络医院履行院前医疗急救的下列职责：（一）服从市急救中心的指挥、调度，承担指定的院前医疗急救任务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fffddb5d76b9_17 : Rule :=
  ⟨"急救网络医院履行院前医疗急救的下列职责", .includeItem, ["服从市急救中心的指挥、调度，承担指定的院前医疗急救任务"]⟩
theorem rule_fffddb5d76b9_17 (e : Evidence) :
    review check_fffddb5d76b9_17 1 e = positive check_fffddb5d76b9_17.mode ↔
    e.scope check_fffddb5d76b9_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fffddb5d76b9_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fffddb5d76b9_17 1 e
set_option maxRecDepth 4096 in
example : tests check_fffddb5d76b9_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fffddb5d76b9_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第十九条（节选）　下列重点单位、公共场所应当组建适应急救基本需求的专业性或者群众性救护志愿者队伍，配备必要的急救器械、设备和药品，在突发事件中协助市急救中心、急救网络医院进行紧急现场救护：（一）机场、长途汽车客运站、火车站、轨道交通站点等交通枢纽；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fffddb5d76b9_19 : Rule :=
  ⟨"下列重点单位、公共场所应当组建适应急救基本需求的专业性或者群众性救护志愿者队伍，配备必要的急救器械、设备和药品，在突发事件中协助市急救中心、急救网络医院进行紧急现场救护", .duty, ["机场、长途汽车客运站、火车站、轨道交通站点等交通枢纽"]⟩
theorem rule_fffddb5d76b9_19 (e : Evidence) :
    review check_fffddb5d76b9_19 1 e = positive check_fffddb5d76b9_19.mode ↔
    e.scope check_fffddb5d76b9_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fffddb5d76b9_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fffddb5d76b9_19 1 e
set_option maxRecDepth 4096 in
example : tests check_fffddb5d76b9_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fffddb5d76b9_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第三十三条（节选）　院前医疗急救专项经费应当足额用于下列事项：（一）急救中心、急救站（点）建设和运行；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fffddb5d76b9_33 : Rule :=
  ⟨"院前医疗急救专项经费应当足额用于下列事项", .duty, ["急救中心、急救站（点）建设和运行"]⟩
theorem rule_fffddb5d76b9_33 (e : Evidence) :
    review check_fffddb5d76b9_33 1 e = positive check_fffddb5d76b9_33.mode ↔
    e.scope check_fffddb5d76b9_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fffddb5d76b9_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fffddb5d76b9_33 1 e
set_option maxRecDepth 4096 in
example : tests check_fffddb5d76b9_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fffddb5d76b9_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第三十六条（节选）　救护车执行院前医疗急救任务时，享有下列权利：（一）使用警报器、标志灯具；
首项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fffddb5d76b9_36 : Rule :=
  ⟨"救护车执行院前医疗急救任务时，享有下列权利", .right, ["使用警报器、标志灯具"]⟩
theorem rule_fffddb5d76b9_36 (e : Evidence) :
    review check_fffddb5d76b9_36 1 e = positive check_fffddb5d76b9_36.mode ↔
    e.scope check_fffddb5d76b9_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fffddb5d76b9_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fffddb5d76b9_36 1 e
set_option maxRecDepth 4096 in
example : tests check_fffddb5d76b9_36 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fffddb5d76b9_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第四十七条（节选）　单位和个人有下列情形之一的，由公安机关依法给予行政处罚；构成犯罪的，依法追究刑事责任：（一）对“120”呼救电话谎报呼救信息、恶意呼叫、骚扰的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fffddb5d76b9_47 : Rule :=
  ⟨"单位和个人有下列情形之一的，由公安机关依法给予行政处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["对“120”呼救电话谎报呼救信息、恶意呼叫、骚扰的"]⟩
theorem rule_fffddb5d76b9_47 (e : Evidence) :
    review check_fffddb5d76b9_47 1 e = positive check_fffddb5d76b9_47.mode ↔
    e.scope check_fffddb5d76b9_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fffddb5d76b9_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fffddb5d76b9_47 1 e
set_option maxRecDepth 4096 in
example : tests check_fffddb5d76b9_47 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fffddb5d76b9_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
