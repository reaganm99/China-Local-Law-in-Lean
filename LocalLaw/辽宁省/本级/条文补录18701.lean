import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第四条（节选）　下列重大事项，应当经省人民代表大会常务委员会讨论，并作出决定、决议：\（一）保证宪法、法律、行政法规和全国人民代表大会及其常务委员会、省人民代表大会及其常务委员会的决定、决议遵守和执行的重大措施；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0912efa70dc0_4 : Rule :=
  ⟨"下列重大事项，应当经省人民代表大会常务委员会讨论，并作出决定、决议：", .includeItem, ["保证宪法、法律、行政法规和全国人民代表大会及其常务委员会、省人民代表大会及其常务委员会的决定、决议遵守和执行的重大措施；"]⟩
theorem rule_0912efa70dc0_4 (e : Evidence) :
    review check_0912efa70dc0_4 1 e = positive check_0912efa70dc0_4.mode ↔
    e.scope check_0912efa70dc0_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0912efa70dc0_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0912efa70dc0_4 1 e
set_option maxRecDepth 4096 in
example : tests check_0912efa70dc0_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0912efa70dc0_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第六条（节选）　下列重大事项，应当征求省人民代表大会常务委员会意见后，按照审批权限报请批准，并抄报省人民代表大会常务委员会：\（一）省人民政府机构改革方案；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0912efa70dc0_6 : Rule :=
  ⟨"下列重大事项，应当征求省人民代表大会常务委员会意见后，按照审批权限报请批准，并抄报省人民代表大会常务委员会：", .includeItem, ["省人民政府机构改革方案；"]⟩
theorem rule_0912efa70dc0_6 (e : Evidence) :
    review check_0912efa70dc0_6 1 e = positive check_0912efa70dc0_6.mode ↔
    e.scope check_0912efa70dc0_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0912efa70dc0_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0912efa70dc0_6 1 e
set_option maxRecDepth 4096 in
example : tests check_0912efa70dc0_6 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0912efa70dc0_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第三十二条（节选）　对作业场所中有毒有害物质、有害物理因素和井下空气含氧量，矿山企业必须按照国家标准或者行业标准和下列规定定期检测：（一）粉尘作业地点，每月至少检测2次；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8b7aaf407bf8_32 : Rule :=
  ⟨"对作业场所中有毒有害物质、有害物理因素和井下空气含氧量，矿山企业必须按照国家标准或者行业标准和下列规定定期检测：", .duty, ["粉尘作业地点，每月至少检测2次；"]⟩
theorem rule_8b7aaf407bf8_32 (e : Evidence) :
    review check_8b7aaf407bf8_32 1 e = positive check_8b7aaf407bf8_32.mode ↔
    e.scope check_8b7aaf407bf8_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8b7aaf407bf8_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8b7aaf407bf8_32 1 e
set_option maxRecDepth 4096 in
example : tests check_8b7aaf407bf8_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8b7aaf407bf8_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第九条（节选）　有下列情况之一的渔船，不准购置、出卖：\（一）所有权、使用权有争议的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4b4d8eff6f11_9 : Rule :=
  ⟨"有下列情况之一的渔船，不准购置、出卖：", .includeItem, ["所有权、使用权有争议的；"]⟩
theorem rule_4b4d8eff6f11_9 (e : Evidence) :
    review check_4b4d8eff6f11_9 1 e = positive check_4b4d8eff6f11_9.mode ↔
    e.scope check_4b4d8eff6f11_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b4d8eff6f11_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4b4d8eff6f11_9 1 e
set_option maxRecDepth 4096 in
example : tests check_4b4d8eff6f11_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4b4d8eff6f11_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第十条（节选）　更新、改造渔船应遵守下列规定：\（一）更新渔船必须淘汰旧船，经检验报废的渔船必须拆除；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4b4d8eff6f11_10 : Rule :=
  ⟨"更新、改造渔船应遵守下列规定：", .duty, ["更新渔船必须淘汰旧船，经检验报废的渔船必须拆除；"]⟩
theorem rule_4b4d8eff6f11_10 (e : Evidence) :
    review check_4b4d8eff6f11_10 1 e = positive check_4b4d8eff6f11_10.mode ↔
    e.scope check_4b4d8eff6f11_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b4d8eff6f11_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4b4d8eff6f11_10 1 e
set_option maxRecDepth 4096 in
example : tests check_4b4d8eff6f11_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4b4d8eff6f11_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第十七条（节选）　变更渔船下列项目之一的，应由渔船所有人提出申请，附送有关证明文件和证书，到原登记机关办理变更登记：\（一）船名、船号；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4b4d8eff6f11_17 : Rule :=
  ⟨"变更渔船下列项目之一的，应由渔船所有人提出申请，附送有关证明文件和证书，到原登记机关办理变更登记：", .includeItem, ["船名、船号；"]⟩
theorem rule_4b4d8eff6f11_17 (e : Evidence) :
    review check_4b4d8eff6f11_17 1 e = positive check_4b4d8eff6f11_17.mode ↔
    e.scope check_4b4d8eff6f11_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b4d8eff6f11_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4b4d8eff6f11_17 1 e
set_option maxRecDepth 4096 in
example : tests check_4b4d8eff6f11_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4b4d8eff6f11_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第十八条（节选）　渔船有下列情况之一应办理注销登记的，须由渔船所有人提出申请，持乡、县人民政府核实或有关主管部门鉴定证明，连同有关证件递交原登记机关注销：\（一）所有权转移；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4b4d8eff6f11_18 : Rule :=
  ⟨"渔船有下列情况之一应办理注销登记的，须由渔船所有人提出申请，持乡、县人民政府核实或有关主管部门鉴定证明，连同有关证件递交原登记机关注销：", .includeItem, ["所有权转移；"]⟩
theorem rule_4b4d8eff6f11_18 (e : Evidence) :
    review check_4b4d8eff6f11_18 1 e = positive check_4b4d8eff6f11_18.mode ↔
    e.scope check_4b4d8eff6f11_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b4d8eff6f11_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4b4d8eff6f11_18 1 e
set_option maxRecDepth 4096 in
example : tests check_4b4d8eff6f11_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4b4d8eff6f11_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第二十八条（节选）　有下列情况之一的渔船，渔港监督机构可禁止其离港，或令其停航、改航、停止作业：\（一）违反国家有关法律、法规和规章的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4b4d8eff6f11_28 : Rule :=
  ⟨"有下列情况之一的渔船，渔港监督机构可禁止其离港，或令其停航、改航、停止作业：", .includeItem, ["违反国家有关法律、法规和规章的；"]⟩
theorem rule_4b4d8eff6f11_28 (e : Evidence) :
    review check_4b4d8eff6f11_28 1 e = positive check_4b4d8eff6f11_28.mode ↔
    e.scope check_4b4d8eff6f11_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b4d8eff6f11_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4b4d8eff6f11_28 1 e
set_option maxRecDepth 4096 in
example : tests check_4b4d8eff6f11_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4b4d8eff6f11_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
