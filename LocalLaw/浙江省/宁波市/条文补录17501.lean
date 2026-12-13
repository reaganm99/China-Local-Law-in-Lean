import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第二十条（节选）　度假区内的组织和个人，应当遵守有关法律、法规关于环境、资源保护的规定，不得从事下列行为：（一）擅自采伐、采挖林木；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_12f93dcd5b03_20 : Rule :=
  ⟨"度假区内的组织和个人，应当遵守有关法律、法规关于环境、资源保护的规定，不得从事下列行为", .includeItem, ["擅自采伐、采挖林木"]⟩
theorem rule_12f93dcd5b03_20 (e : Evidence) :
    review check_12f93dcd5b03_20 1 e = positive check_12f93dcd5b03_20.mode ↔
    e.scope check_12f93dcd5b03_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12f93dcd5b03_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_12f93dcd5b03_20 1 e
set_option maxRecDepth 4096 in
example : tests check_12f93dcd5b03_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_12f93dcd5b03_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第四十五条（节选）　物业服务企业承接前期物业时，建设单位应当向物业服务企业移交下列档案资料：（一）物业管理区域划分确定的相关文件；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b4d71d310d83_45 : Rule :=
  ⟨"物业服务企业承接前期物业时，建设单位应当向物业服务企业移交下列档案资料", .duty, ["物业管理区域划分确定的相关文件"]⟩
theorem rule_b4d71d310d83_45 (e : Evidence) :
    review check_b4d71d310d83_45 1 e = positive check_b4d71d310d83_45.mode ↔
    e.scope check_b4d71d310d83_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4d71d310d83_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b4d71d310d83_45 1 e
set_option maxRecDepth 4096 in
example : tests check_b4d71d310d83_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b4d71d310d83_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第二十六条（节选）　驾驶员、乘务员从事运营服务时，应当遵守下列规定:（一）佩戴服务标志，遵守服务规范，衣着整洁，语言文明；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0c395085d9ab_26 : Rule :=
  ⟨"驾驶员、乘务员从事运营服务时，应当遵守下列规定", .duty, ["佩戴服务标志，遵守服务规范，衣着整洁，语言文明"]⟩
theorem rule_0c395085d9ab_26 (e : Evidence) :
    review check_0c395085d9ab_26 1 e = positive check_0c395085d9ab_26.mode ↔
    e.scope check_0c395085d9ab_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c395085d9ab_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0c395085d9ab_26 1 e
set_option maxRecDepth 4096 in
example : tests check_0c395085d9ab_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0c395085d9ab_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第十条（节选）　禁止出租人、承租人实施下列不符合消防安全要求的行为：（一）违反消防安全要求分割房屋；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_51ede8742c23_10 : Rule :=
  ⟨"禁止出租人、承租人实施下列不符合消防安全要求的行为", .includeItem, ["违反消防安全要求分割房屋"]⟩
theorem rule_51ede8742c23_10 (e : Evidence) :
    review check_51ede8742c23_10 1 e = positive check_51ede8742c23_10.mode ↔
    e.scope check_51ede8742c23_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51ede8742c23_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_51ede8742c23_10 1 e
set_option maxRecDepth 4096 in
example : tests check_51ede8742c23_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_51ede8742c23_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第十五条（节选）　生产经营出租房的承租人除遵守本条例第十条、第十一条规定外，还应当履行下列消防安全管理职责：（一）落实消防安全责任制，确定消防安全管理人员；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_51ede8742c23_15 : Rule :=
  ⟨"生产经营出租房的承租人除遵守本条例第十条、第十一条规定外，还应当履行下列消防安全管理职责", .duty, ["落实消防安全责任制，确定消防安全管理人员"]⟩
theorem rule_51ede8742c23_15 (e : Evidence) :
    review check_51ede8742c23_15 1 e = positive check_51ede8742c23_15.mode ↔
    e.scope check_51ede8742c23_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51ede8742c23_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_51ede8742c23_15 1 e
set_option maxRecDepth 4096 in
example : tests check_51ede8742c23_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_51ede8742c23_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第三十一条（节选）　因下列情形之一造成安全事故的，由学校依法承担相应的责任：（一）学校的校舍、场地、其他公共设施，学校提供给教职员工和学生使用的教学用具，教育教学和生活设施、设备不符合国家、省和本市安全标准的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d0bbd11e06a9_31 : Rule :=
  ⟨"因下列情形之一造成安全事故的，由学校依法承担相应的责任", .includeItem, ["学校的校舍、场地、其他公共设施，学校提供给教职员工和学生使用的教学用具，教育教学和生活设施、设备不符合国家、省和本市安全标准的"]⟩
theorem rule_d0bbd11e06a9_31 (e : Evidence) :
    review check_d0bbd11e06a9_31 1 e = positive check_d0bbd11e06a9_31.mode ↔
    e.scope check_d0bbd11e06a9_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0bbd11e06a9_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d0bbd11e06a9_31 1 e
set_option maxRecDepth 4096 in
example : tests check_d0bbd11e06a9_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d0bbd11e06a9_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第十五条（节选）　市容环境卫生责任区域责任人的责任要求如下：（一）保持市容整洁，无违反规定实施停车、设摊、搭建、张贴、涂写、刻画、吊挂、堆放物品等行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_df9634484fae_15 : Rule :=
  ⟨"市容环境卫生责任区域责任人的责任要求如下", .includeItem, ["保持市容整洁，无违反规定实施停车、设摊、搭建、张贴、涂写、刻画、吊挂、堆放物品等行为"]⟩
theorem rule_df9634484fae_15 (e : Evidence) :
    review check_df9634484fae_15 1 e = positive check_df9634484fae_15.mode ↔
    e.scope check_df9634484fae_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df9634484fae_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_df9634484fae_15 1 e
set_option maxRecDepth 4096 in
example : tests check_df9634484fae_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_df9634484fae_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第六条（节选）　生产经营单位应当具备的安全生产条件所必需的资金投入，主要用于下列事项：（一）从业人员安全生产教育和培训；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5502998de470_6 : Rule :=
  ⟨"生产经营单位应当具备的安全生产条件所必需的资金投入，主要用于下列事项", .duty, ["从业人员安全生产教育和培训"]⟩
theorem rule_5502998de470_6 (e : Evidence) :
    review check_5502998de470_6 1 e = positive check_5502998de470_6.mode ↔
    e.scope check_5502998de470_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5502998de470_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5502998de470_6 1 e
set_option maxRecDepth 4096 in
example : tests check_5502998de470_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5502998de470_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第十七条（节选）　举办者应当履行下列服务管理义务：（一）与场内经营者签订商位租赁协议，就经营、管理等事项作出约定，明确双方权利义务；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e4bc445c2a98_17 : Rule :=
  ⟨"举办者应当履行下列服务管理义务", .duty, ["与场内经营者签订商位租赁协议，就经营、管理等事项作出约定，明确双方权利义务"]⟩
theorem rule_e4bc445c2a98_17 (e : Evidence) :
    review check_e4bc445c2a98_17 1 e = positive check_e4bc445c2a98_17.mode ↔
    e.scope check_e4bc445c2a98_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4bc445c2a98_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e4bc445c2a98_17 1 e
set_option maxRecDepth 4096 in
example : tests check_e4bc445c2a98_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e4bc445c2a98_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第十九条（节选）　举办者应当在菜市场出入口醒目位置设立相应标识，对下列特定管理规范予以明确：（一）禁止在菜市场内吸烟；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e4bc445c2a98_19 : Rule :=
  ⟨"举办者应当在菜市场出入口醒目位置设立相应标识，对下列特定管理规范予以明确", .includeItem, ["禁止在菜市场内吸烟"]⟩
theorem rule_e4bc445c2a98_19 (e : Evidence) :
    review check_e4bc445c2a98_19 1 e = positive check_e4bc445c2a98_19.mode ↔
    e.scope check_e4bc445c2a98_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4bc445c2a98_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e4bc445c2a98_19 1 e
set_option maxRecDepth 4096 in
example : tests check_e4bc445c2a98_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e4bc445c2a98_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第三十五条（节选）　急救车辆执行院前医疗急救服务任务时，享有下列权利：（一）依法使用警报器、标志灯具；
首项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_459dbc8a5f25_35 : Rule :=
  ⟨"急救车辆执行院前医疗急救服务任务时，享有下列权利", .right, ["依法使用警报器、标志灯具"]⟩
theorem rule_459dbc8a5f25_35 (e : Evidence) :
    review check_459dbc8a5f25_35 1 e = positive check_459dbc8a5f25_35.mode ↔
    e.scope check_459dbc8a5f25_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_459dbc8a5f25_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_459dbc8a5f25_35 1 e
set_option maxRecDepth 4096 in
example : tests check_459dbc8a5f25_35 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_459dbc8a5f25_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
